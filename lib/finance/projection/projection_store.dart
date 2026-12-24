import 'dart:convert';

import 'package:isar_community/isar.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

import 'projection_records.dart';

const _uuid = Uuid();
const _incomeKey = 'income';

int _wholeAmount(Object? value) {
  if (value is num &&
      value.isFinite &&
      value == value.truncateToDouble() &&
      value >= 0 &&
      value <= 999999999999) {
    return value.toInt();
  }
  throw const FormatException('Projection contains an invalid amount.');
}

(int?, List<ProjectionItem>) _readDocument(Map<String, dynamic> document) {
  final keys = document.keys.where((key) => key != _incomeKey).toList()..sort();
  return (
    document[_incomeKey] == null ? null : _wholeAmount(document[_incomeKey]),
    [
      for (final key in keys)
        ProjectionItem.fromJson(key, document[key] as Map<String, dynamic>),
    ],
  );
}

class ProjectionItem {
  const ProjectionItem(
    this.key,
    this.category,
    this.description,
    this.amount,
    this.done,
  );

  factory ProjectionItem.fromJson(String key, Map<String, dynamic> data) {
    if (!ProjectionCategory.values.any((c) => c.name == data['category'])) {
      throw const FormatException('An expense has an invalid category.');
    }
    if (data['description'] is! String || data['done'] is! bool) {
      throw const FormatException('An expense has missing or invalid fields.');
    }
    return ProjectionItem(
      key,
      ProjectionCategory.values.byName(data['category'] as String),
      data['description'] as String,
      _wholeAmount(data['amount']),
      data['done'] as bool,
    );
  }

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
            ..lastReadableDocument = encoded
            ..initialDocument = encoded,
        );
      });
    }
    return ProjectionStore(db);
  }

  Future<(int?, List<ProjectionItem>)> read() async {
    return _db.writeTxn(() async {
      final state = (await _db.activeProjections.get(1))!;
      return _readDocument(await _workingDocument(state));
    });
  }

  Future<bool> recoveredLocally() async =>
      (await _db.activeProjections.get(1))!.recoveredLocally;

  // Called only inside a write transaction, so recovery cannot race a local
  // edit or sync. Never discard the original unreadable bytes or edit queue.
  Future<Map<String, dynamic>> _workingDocument(ActiveProjection state) async {
    try {
      final document = _decode(state.document);
      _readDocument(document);
      if (state.lastReadableDocument != state.document) {
        await _db.activeProjections.put(
          state..lastReadableDocument = state.document,
        );
      }
      return document;
    } on FormatException {
      // Try the last validated snapshot, then the pre-sync migration snapshot.
    } on TypeError {
      // Older versions may have stored a document before validating its shape.
    }
    for (final encoded in [state.lastReadableDocument, state.initialDocument]) {
      if (encoded == null) continue;
      try {
        final document = _decode(encoded);
        _readDocument(document);
        for (final row in await _db.projectionMutations.where().findAll()) {
          _apply(document, _decode(row.patch));
        }
        _readDocument(document);
        state.unreadableDocument ??= state.document;
        final restored = jsonEncode(document);
        await _db.activeProjections.put(
          state
            ..document = restored
            ..lastReadableDocument = restored
            ..recoveredLocally = true,
        );
        return document;
      } on FormatException {
        continue;
      } on TypeError {
        continue;
      }
    }
    throw const FormatException(
      'No readable local backup was found. Stored data has been preserved.',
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
    final document = await _workingDocument(state);
    final patch = patchFor(document);
    if (patch.isEmpty) return;
    _apply(document, patch);
    _readDocument(document);
    final encoded = jsonEncode(document);
    await _db.activeProjections.put(
      state
        ..document = encoded
        ..lastReadableDocument = encoded,
    );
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
      // Reject unreadable cloud data before acknowledging edits or replacing
      // the working offline document.
      _readDocument(remote);
      await _db.writeTxn(() async {
        await _db.projectionMutations.deleteAll(
          pending.map((row) => row.id).toList(),
        );
        // A local edit written during the request stays visible and queued.
        for (final row in await _db.projectionMutations.where().findAll()) {
          _apply(remote, _decode(row.patch));
        }
        _readDocument(remote);
        final current = (await _db.activeProjections.get(1))!;
        final encoded = jsonEncode(remote);
        if (encoded != current.document ||
            current.recoveredLocally ||
            current.lastReadableDocument != encoded) {
          await _db.activeProjections.put(
            current
              ..document = encoded
              ..lastReadableDocument = encoded
              ..recoveredLocally = false,
          );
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
