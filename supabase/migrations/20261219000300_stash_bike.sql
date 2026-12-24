begin;

create table public.stash_bike (
  user_id uuid primary key references auth.users(id) on delete cascade,
  document jsonb not null check (jsonb_typeof(document) = 'object')
);

create table public.stash_bike_receipts (
  user_id uuid not null references auth.users(id) on delete cascade,
  mutation_id uuid not null,
  primary key (user_id, mutation_id)
);

alter table public.stash_bike enable row level security;
alter table public.stash_bike_receipts enable row level security;

revoke all on public.stash_bike, public.stash_bike_receipts
  from public, anon, authenticated;
grant select, insert, update on public.stash_bike to authenticated;
grant select, insert on public.stash_bike_receipts to authenticated;

create policy stash_bike_owner on public.stash_bike
  for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
create policy stash_bike_receipt_owner on public.stash_bike_receipts
  for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

create function public.stash_sync_bike(p_user_id uuid, p_initial jsonb, p_mutations jsonb)
returns jsonb
language plpgsql
security invoker
set search_path = ''
as $$
declare
  caller uuid := auth.uid();
  entry jsonb;
  current_document jsonb;
  changed boolean := false;
begin
  if caller is null or caller is distinct from p_user_id then
    raise insufficient_privilege using message = 'Bike account changed';
  end if;
  if jsonb_typeof(p_initial) is distinct from 'object'
      or jsonb_typeof(p_mutations) is distinct from 'array'
      or jsonb_array_length(p_mutations) > 100 then
    raise invalid_parameter_value using message = 'Invalid Bike sync batch';
  end if;

  insert into public.stash_bike (user_id, document)
    values (caller, p_initial) on conflict do nothing;
  select document into strict current_document
    from public.stash_bike where user_id = caller for update;

  for entry in select value from jsonb_array_elements(p_mutations) loop
    if jsonb_typeof(entry -> 'patch') is distinct from 'object' then
      raise invalid_parameter_value using message = 'Invalid Bike patch';
    end if;
    insert into public.stash_bike_receipts (user_id, mutation_id)
      values (caller, (entry ->> 'id')::uuid) on conflict do nothing;
    if found then
      current_document := current_document || (entry -> 'patch');
      select coalesce(jsonb_object_agg(key, value), '{}'::jsonb)
        into current_document from jsonb_each(current_document)
        where value <> 'null'::jsonb;
      changed := true;
    end if;
  end loop;

  if changed then
    update public.stash_bike set document = current_document where user_id = caller;
  end if;
  return current_document;
end;
$$;

revoke all on function public.stash_sync_bike(uuid, jsonb, jsonb)
  from public, anon, authenticated;
grant execute on function public.stash_sync_bike(uuid, jsonb, jsonb)
  to authenticated;

commit;
