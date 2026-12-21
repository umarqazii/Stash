begin;

create table public.stash_finance_records (
  user_id uuid not null references auth.users(id) on delete cascade,
  record_key text not null,
  month integer not null check (month between 101 and 999912 and month % 100 between 1 and 12),
  amount bigint check (amount between 0 and 999999999999),
  bucket text,
  description text,
  primary key (user_id, record_key),
  constraint stash_finance_record_shape check (
    (
      record_key = 'income:' || month::text
      and amount is not null and bucket is null and description is null
    )
    or (
      record_key ~ '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$'
      and (
        (amount is null and bucket is null and description is null)
        or (
          amount is not null and amount > 0
          and bucket is not null
          and bucket in ('donation', 'saving', 'invest', 'debit', 'family', 'personal', 'others')
          and description is not null and length(btrim(description)) > 0
        )
      )
    )
  )
);

-- A receipt stores only an ID. Retrying a request after a lost response must
-- not reapply an old edit over a newer edit from another device.
create table public.stash_finance_receipts (
  user_id uuid not null references auth.users(id) on delete cascade,
  mutation_id uuid not null,
  primary key (user_id, mutation_id)
);

alter table public.stash_finance_records enable row level security;
alter table public.stash_finance_receipts enable row level security;

revoke all on public.stash_finance_records, public.stash_finance_receipts
  from public, anon, authenticated;
grant select, insert, update on public.stash_finance_records to authenticated;
grant select, insert on public.stash_finance_receipts to authenticated;

create policy stash_finance_read on public.stash_finance_records
  for select to authenticated using ((select auth.uid()) = user_id);
create policy stash_finance_insert on public.stash_finance_records
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy stash_finance_update on public.stash_finance_records
  for update to authenticated using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
create policy stash_finance_receipt_read on public.stash_finance_receipts
  for select to authenticated using ((select auth.uid()) = user_id);
create policy stash_finance_receipt_insert on public.stash_finance_receipts
  for insert to authenticated with check ((select auth.uid()) = user_id);

create function public.stash_apply_finance_changes(p_user_id uuid, p_changes jsonb)
returns integer
language plpgsql
security invoker
set search_path = ''
as $$
declare
  caller uuid := auth.uid();
  change jsonb;
  applied integer := 0;
begin
  if caller is null or caller is distinct from p_user_id then
    raise insufficient_privilege using message = 'Finance account changed';
  end if;
  if p_changes is null or jsonb_typeof(p_changes) <> 'array' then
    raise invalid_parameter_value using message = 'Expected a Finance change array';
  end if;
  if jsonb_array_length(p_changes) > 100 then
    raise invalid_parameter_value using message = 'Finance batch exceeds 100 changes';
  end if;

  -- Serialize a user's batches before taking any record locks.
  perform pg_advisory_xact_lock(hashtextextended('stash-finance:' || caller::text, 0));

  for change in select value from jsonb_array_elements(p_changes) loop
    insert into public.stash_finance_receipts (user_id, mutation_id)
    values (caller, (change ->> 'mutation_id')::uuid)
    on conflict do nothing;

    if found then
      insert into public.stash_finance_records
        (user_id, record_key, month, amount, bucket, description)
      values (
        caller, change ->> 'record_key', (change ->> 'month')::integer,
        (change ->> 'amount')::bigint, change ->> 'bucket', change ->> 'description'
      )
      on conflict (user_id, record_key) do update
        set month = excluded.month, amount = excluded.amount,
            bucket = excluded.bucket, description = excluded.description;
      applied := applied + 1;
    end if;
  end loop;

  return applied;
end;
$$;

revoke all on function public.stash_apply_finance_changes(uuid, jsonb)
  from public, anon, authenticated;
grant execute on function public.stash_apply_finance_changes(uuid, jsonb)
  to authenticated;

commit;
