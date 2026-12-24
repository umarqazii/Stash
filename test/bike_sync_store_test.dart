import 'dart:ffi' show Abi;
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:stash/bike/bike_store.dart';
import 'package:stash/bike/petrol_cycle.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'Bike keeps existing fillings and queues offline edits and latest deletion',
    () async {
      final dir = await Directory.systemTemp.createTemp('stash-bike-check');
      final cache =
          Platform.environment['PUB_CACHE'] ??
          '${Platform.environment['HOME']}/.pub-cache';
      await Isar.initializeIsarCore(
        libraries: {
          Abi.current():
              '$cache/hosted/pub.dev/isar_community_flutter_libs-3.4.1/macos/libisar.dylib',
        },
      );
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (_) async => dir.path,
          );
      final legacy = await Isar.open(
        [PetrolCycleSchema, BikeSyncStateSchema, BikeMutationSchema],
        name: 'stash_bike',
        directory: dir.path,
        inspector: false,
      );
      await legacy.writeTxn(
        () => legacy.petrolCycles.put(
          PetrolCycle()
            ..fillingDate = DateTime(2026, 1, 1)
            ..fillingKm = 100
            ..litres = 7.5
            ..price = 250
            ..station = 'Existing'
            ..averageOverride = 46,
        ),
      );
      await legacy.close();
      final store = await BikeStore.open();
      addTearDown(() async {
        await store.db.close();
        await dir.delete(recursive: true);
      });
      final first = (await store.read()).single;
      expect(first.station, 'Existing');
      expect(first.averageOverride, 46);
      expect(first.syncId, isNotNull);
      expect(await store.db.bikeMutations.count(), 0);
      await store.link('alice');
      await expectLater(store.link('bob'), throwsStateError);
      first.actualEnd = 400;
      await store.save(first);
      final id = first.syncId;
      expect((await store.read()).single.syncId, id);
      await store.save(
        PetrolCycle()
          ..fillingDate = DateTime(2026, 1, 20)
          ..fillingKm = 400
          ..litres = 7.5
          ..price = 270
          ..station = 'New',
      );
      await expectLater(store.deleteLatest(first.id), throwsStateError);
      final last = (await store.read()).last;
      await store.deleteLatest(last.id);
      expect((await store.read()).single.syncId, id);
      final mutations = await store.db.bikeMutations.where().findAll();
      expect(mutations, hasLength(3));
      expect(mutations.last.patch, contains('null'));
    },
  );
}
