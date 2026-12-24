import 'dart:convert';

import 'package:isar_community/isar.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import 'petrol_cycle.dart';

class BikeStore {
  BikeStore(this.db);
  final Isar db;
  static const _uuid = Uuid();

  static Future<BikeStore> open() async {
    final db = await openBike();
    await db.writeTxn(() async {
      if (await db.bikeSyncStates.get(1) != null) return;
      final document = <String, dynamic>{};
      for (final cycle in await db.petrolCycles.where().findAll()) {
        cycle.syncId ??= _uuid.v4();
        await db.petrolCycles.put(cycle);
        document[cycle.syncId!] = _encode(cycle);
      }
      await db.bikeSyncStates.put(
        BikeSyncState()..initialDocument = jsonEncode(document),
      );
    });
    return BikeStore(db);
  }

  Future<List<PetrolCycle>> read() async {
    final cycles = await db.petrolCycles.where().findAll();
    cycles.sort(compare);
    return cycles;
  }

  static int compare(PetrolCycle a, PetrolCycle b) {
    final date = a.fillingDate.compareTo(b.fillingDate);
    return date == 0 ? (a.syncId ?? '').compareTo(b.syncId ?? '') : date;
  }

  Stream<void> watch() => db.petrolCycles.watchLazy();
  Future<String?> owner() async => (await db.bikeSyncStates.get(1))!.owner;

  Future<void> link(String userId) => db.writeTxn(() async {
    final state = (await db.bikeSyncStates.get(1))!;
    if (state.owner != null && state.owner != userId) {
      throw StateError('Bike is linked to another account.');
    }
    await db.bikeSyncStates.put(state..owner = userId);
  });

  Future<void> save(PetrolCycle cycle) => db.writeTxn(() async {
    final existing = cycle.id == Isar.autoIncrement
        ? null
        : await db.petrolCycles.get(cycle.id);
    if (cycle.id != Isar.autoIncrement && existing == null) {
      throw StateError('Filling was removed.');
    }
    cycle.syncId = existing?.syncId ?? _uuid.v4();
    await db.petrolCycles.put(cycle);
    await _queue({cycle.syncId!: _encode(cycle)});
  });

  Future<void> deleteLatest(int id) => db.writeTxn(() async {
    final rows = await read();
    if (rows.isEmpty || rows.last.id != id) {
      throw StateError('Only the latest filling can be deleted.');
    }
    await db.petrolCycles.delete(id);
    await _queue({rows.last.syncId!: null});
  });

  Future<void> _queue(Map<String, dynamic> patch) async {
    await db.bikeMutations.put(
      BikeMutation()
        ..mutationId = _uuid.v4()
        ..patch = jsonEncode(patch),
    );
  }

  static Future<bool?> syncLinked(SupabaseClient client, String userId) async {
    final db = await openBike();
    final state = await db.bikeSyncStates.get(1);
    if (state?.owner == null) return null;
    if (state!.owner != userId) return false;
    await BikeStore(db)._sync(client, userId, state.initialDocument);
    return true;
  }

  Future<void> _sync(
    SupabaseClient client,
    String userId,
    String initial,
  ) async {
    while (client.auth.currentUser?.id == userId) {
      final pending = await db.bikeMutations.where().limit(100).findAll();
      final remote = await client
          .rpc<Map<String, dynamic>>(
            'stash_sync_bike',
            params: {
              'p_user_id': userId,
              'p_initial': jsonDecode(initial),
              'p_mutations': [
                for (final mutation in pending)
                  {
                    'id': mutation.mutationId,
                    'patch': jsonDecode(mutation.patch),
                  },
              ],
            },
          )
          .timeout(const Duration(seconds: 15));
      if (client.auth.currentUser?.id != userId) return;
      // Validate every returned cycle before changing the local database.
      for (final entry in remote.entries) {
        _decode(entry.key, entry.value as Map<String, dynamic>);
      }
      await db.writeTxn(() async {
        await db.bikeMutations.deleteAll(pending.map((row) => row.id).toList());
        for (final mutation in await db.bikeMutations.where().findAll()) {
          (jsonDecode(mutation.patch) as Map<String, dynamic>).forEach((
            key,
            value,
          ) {
            if (value == null) {
              remote.remove(key);
            } else {
              remote[key] = value;
            }
          });
        }
        final local = {for (final row in await read()) row.syncId!: row};
        for (final entry in remote.entries) {
          final old = local.remove(entry.key);
          final cycle = _decode(entry.key, entry.value as Map<String, dynamic>);
          if (old == null ||
              jsonEncode(_encode(old)) != jsonEncode(_encode(cycle))) {
            cycle.id = old?.id ?? Isar.autoIncrement;
            await db.petrolCycles.put(cycle);
          }
        }
        await db.petrolCycles.deleteAll(
          local.values.map((row) => row.id).toList(),
        );
      });
      if (pending.length < 100) return;
    }
  }

  static Map<String, dynamic> _encode(PetrolCycle c) => {
    'date':
        '${c.fillingDate.year.toString().padLeft(4, '0')}-${c.fillingDate.month.toString().padLeft(2, '0')}-${c.fillingDate.day.toString().padLeft(2, '0')}',
    'km': c.fillingKm,
    'litres': c.litres,
    'price': c.price,
    'station': c.station,
    'actual': c.actualEnd,
    'cost': c.costOverride,
    'days': c.daysOverride,
    'estimate': c.estimateOverride,
    'travelled': c.travelledOverride,
    'average': c.averageOverride,
    'costPerKm': c.costPerKmOverride,
    'remaining': c.remainingOverride,
  };

  static PetrolCycle _decode(String id, Map<String, dynamic> d) => PetrolCycle()
    ..syncId = id
    ..fillingDate = DateTime.parse(d['date'] as String)
    ..fillingKm = (d['km'] as num).toDouble()
    ..litres = (d['litres'] as num).toDouble()
    ..price = (d['price'] as num).toDouble()
    ..station = d['station'] as String
    ..actualEnd = (d['actual'] as num?)?.toDouble()
    ..costOverride = (d['cost'] as num?)?.toDouble()
    ..daysOverride = (d['days'] as num?)?.toDouble()
    ..estimateOverride = (d['estimate'] as num?)?.toDouble()
    ..travelledOverride = (d['travelled'] as num?)?.toDouble()
    ..averageOverride = (d['average'] as num?)?.toDouble()
    ..costPerKmOverride = (d['costPerKm'] as num?)?.toDouble()
    ..remainingOverride = (d['remaining'] as num?)?.toDouble();
}
