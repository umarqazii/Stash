import 'dart:convert';

import 'package:isar_community/isar.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import 'projection_records.dart';

const _uuid = Uuid();
const _incomeKey = 'income';

class ProjectionItem {
  const ProjectionItem(
    this.key,
    this.category,
    this.description,
    this.amount,
    this.done,
  );

  factory ProjectionItem.fromJson(String key, Map<String, dynamic> data) =>
      ProjectionItem(
        key,
        ProjectionCategory.values.byName(data['category'] as String),
        data['description'] as String,
        data['amount'] as int,
        data['done'] as bool,
      );

  final String key;
  final ProjectionCategory category;
  final String description;
  final int amount;
  final bool done;

  Map<String, Object> toJson() => {
    'category': category.name,
    'description': description,
    'amount': amount,
    'done': done,
  };
}

final _defaults = {
  for (final (index, item) in defaultNecessities.indexed)
    'default_$index': ProjectionItem(
      'default_$index',
      ProjectionCategory.necessities,
      item.$1,
      item.$2,
      false,
    ).toJson(),
};

Map<String, dynamic> _decode(String value) =>
    jsonDecode(value) as Map<String, dynamic>;

class ProjectionStore {
  ProjectionStore(this._db);

  final Isar _db;

  static Future<ProjectionStore> open() async {
    final db = await openProjection();
    if (await db.activeProjections.get(1) == null) {
      await db.writeTxn(() async {
        if (await db.activeProjections.get(1) != null) return;
        final now = DateTime.now();
        final month = now.year * 100 + now.month;
        final income = await db.projectionIncomes.get(month);
        final oldRows = await db.plannedExpenses
            .where()
            .monthEqualTo(month)
            .findAll();
        final document = <String, dynamic>{
          if (income?.necessitiesPrefilled != true) ..._defaults,
          _incomeKey: ?income?.amount,
        };
        final claimed = <String>{};
        for (final row in oldRows) {
          var key = _uuid.v4();
          if (row.category == ProjectionCategory.necessities) {
            for (final entry in _defaults.entries) {
              if ((entry.value['description'] as String).toLowerCase() ==
                      row.description.trim().toLowerCase() &&
                  claimed.add(entry.key)) {
                key = entry.key;
                break;
              }
            }
          }
          document[key] = ProjectionItem(
            key,
            row.category,
            row.description,
            row.amount,
            row.done,
          ).toJson();
        }
        final encoded = jsonEncode(document);
        await db.activeProjections.put(
          ActiveProjection()
            ..document = encoded
            ..initialDocument = encoded,
        );
      });
    }
    return ProjectionStore(db);
  }

  Future<(int?, List<ProjectionItem>)> read() async {
    final document = _decode((await _db.activeProjections.get(1))!.document);
    final keys = document.keys.where((key) => key != _incomeKey).toList()
      ..sort();
    return (
      document[_incomeKey] as int?,
      [
        for (final key in keys)
          ProjectionItem.fromJson(key, document[key] as Map<String, dynamic>),
      ],
    );
  }

  Stream<void> watch() => _db.activeProjections.watchObjectLazy(1);

  Future<String?> owner() async => (await _db.activeProjections.get(1))!.owner;

  Future<void> link(String userId) => _db.writeTxn(() async {
    final active = (await _db.activeProjections.get(1))!;
    if (active.owner != null && active.owner != userId) {
      throw StateError('Projection is linked to another account.');
    }
    if (active.owner == userId) return;
    await _db.activeProjections.put(active..owner = userId);
  });

  Future<void> saveIncome(int amount) => _change((_) => {_incomeKey: amount});

  Future<void> saveExpense({
    String? key,
    required ProjectionCategory category,
    required String description,
    required int amount,
  }) => _change((document) {
    final id = key ?? _uuid.v4();
    if (key != null && !document.containsKey(id)) {
      throw StateError('Expense was removed.');
    }
    final previous = document[id] as Map<String, dynamic>?;
    return {
      id: ProjectionItem(
        id,
        category,
        description,
        amount,
        previous?['done'] as bool? ?? false,
      ).toJson(),
    };
  });

  Future<void> toggle(String key, bool done) => _change((document) {
    final row = document[key] as Map<String, dynamic>?;
    return row == null
        ? {}
        : {
            key: {...row, 'done': done},
          };
  });

  Future<void> delete(String key) => _change((_) => {key: null});

  Future<void> reset() => _change(
    (document) => {
      for (final key in document.keys)
        if (key != _incomeKey && !_defaults.containsKey(key)) key: null,
      for (final entry in _defaults.entries)
        entry.key: {
          ...((document[entry.key] as Map<String, dynamic>?) ?? entry.value),
          'done': false,
        },
    },
  );

  Future<void> _change(
    Map<String, dynamic> Function(Map<String, dynamic>) patchFor,
  ) => _db.writeTxn(() async {
    final state = (await _db.activeProjections.get(1))!;
    final document = _decode(state.document);
    final patch = patchFor(document);
    if (patch.isEmpty) return;
    _apply(document, patch);
    await _db.activeProjections.put(state..document = jsonEncode(document));
    await _db.projectionMutations.put(
      ProjectionMutation()
        ..mutationId = _uuid.v4()
        ..patch = jsonEncode(patch),
    );
  });

  static Future<bool?> syncLinked(SupabaseClient client, String userId) async {
    final db = await openProjection();
    final active = await db.activeProjections.get(1);
    if (active?.owner == null) return null;
    if (active!.owner != userId) return false;
    await ProjectionStore(db).sync(client, userId);
    return true;
  }

  Future<void> sync(SupabaseClient client, String userId) async {
    final state = (await _db.activeProjections.get(1))!;
    if (state.owner != userId) return;
    const timeout = Duration(seconds: 15);
    while (client.auth.currentUser?.id == userId) {
      final pending = await _db.projectionMutations
          .where()
          .limit(100)
          .findAll();
      final remote = await client
          .rpc<Map<String, dynamic>>(
            'stash_sync_projection',
            params: {
              'p_user_id': userId,
              'p_initial': _decode(state.initialDocument),
              'p_mutations': [
                for (final mutation in pending)
                  {'id': mutation.mutationId, 'patch': _decode(mutation.patch)},
              ],
            },
          )
          .timeout(timeout);
      if (client.auth.currentUser?.id != userId) return;
      await _db.writeTxn(() async {
        await _db.projectionMutations.deleteAll(
          pending.map((row) => row.id).toList(),
        );
        // A local edit written during the request stays visible and queued.
        for (final row in await _db.projectionMutations.where().findAll()) {
          _apply(remote, _decode(row.patch));
        }
        final current = (await _db.activeProjections.get(1))!;
        final encoded = jsonEncode(remote);
        if (encoded != current.document) {
          await _db.activeProjections.put(current..document = encoded);
        }
      });
      if (pending.length < 100) return;
    }
  }

  static void _apply(Map<String, dynamic> doc, Map<String, dynamic> patch) {
    patch.forEach((key, value) {
      if (value == null) {
        doc.remove(key);
      } else {
        doc[key] = value;
      }
    });
  }
}
