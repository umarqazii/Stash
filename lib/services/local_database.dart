import 'dart:async';

import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';

class LocalDatabase {
  LocalDatabase(this.name, this.schemas);

  final String name;
  final List<CollectionSchema<dynamic>> schemas;

  static Future<void> _openQueue = Future.value();
  Isar? _database;
  Future<Isar>? _opening;

  Future<Isar> open() {
    final database = _database;
    if (database != null && database.isOpen) return Future.value(database);
    return _opening ??= _open();
  }

  Future<Isar> _open() async {
    // Isar 3.4.1 shares a native result pointer across async opens, even when
    // their database names differ. Serialize opens, but leave reads and writes
    // on already-open databases independent.
    final previous = _openQueue;
    final done = Completer<void>();
    _openQueue = done.future;
    try {
      await previous;
      final directory = await getApplicationSupportDirectory();
      final database = await Isar.open(
        schemas,
        directory: directory.path,
        name: name,
        maxSizeMiB: 64,
        inspector: false,
      );
      // Isar's own registry is populated before it attaches the collections.
      // Publish only the fully initialized handle returned by Isar.open.
      _database = database;
      return database;
    } finally {
      _opening = null;
      done.complete();
    }
  }
}
