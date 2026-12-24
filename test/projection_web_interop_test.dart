import 'dart:convert';
import 'dart:ffi' show Abi;
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:isar_community/isar.dart';
import 'package:stash/bike/bike_store.dart';
import 'package:stash/finance/finance_store.dart';
import 'package:stash/finance/projection/projection_records.dart';
import 'package:stash/finance/projection/projection_store.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'web interoperability, failed sync isolation, and durable local recovery',
    () async {
      final dir = await Directory.systemTemp.createTemp('stash-projection-web');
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
      // An existing database made with the former 1 GiB default must reopen
      // with the smaller mapping without erasing the saved plan.
      final legacy = await Isar.open(
        [
          ProjectionIncomeSchema,
          PlannedExpenseSchema,
          ActiveProjectionSchema,
          ProjectionMutationSchema,
        ],
        directory: dir.path,
        name: 'stash_projection',
        inspector: false,
      );
      await legacy.writeTxn(() async {
        await legacy.activeProjections.put(
          ActiveProjection()
            ..document = '{"income":99000}'
            ..initialDocument = '{"income":99000}',
        );
      });
      await legacy.close();
      // Isar registers its instance before initializing collections. A caller
      // arriving in that window must wait for the same opening future.
      Future<Isar>? duringRegistration;
      void onOpen(Isar isar) {
        if (isar.name == 'stash_projection') {
          duringRegistration = openProjection();
        }
      }

      Isar.addOpenListener(onOpen);
      addTearDown(() => Isar.removeOpenListener(onOpen));
      final openingProjection = openProjection();
      final openingFinance = FinanceStore.open();
      final openingBike = BikeStore.open();
      final openingStore = ProjectionStore.open();
      final finance = await openingFinance;
      final bike = await openingBike;
      var store = await openingStore;
      Isar.removeOpenListener(onOpen);
      var db = await openProjection();
      addTearDown(() async {
        await db.close();
        await bike.db.close();
        await Isar.getInstance(FinanceStore.databaseName)?.close();
        await dir.delete(recursive: true);
      });
      expect(duringRegistration, same(openingProjection));
      expect((await finance.readMonth(DateTime(2026, 1))).expenses, isEmpty);
      expect(await bike.read(), isEmpty);
      expect((await store.read()).$1, 99000);
      final document = <String, dynamic>{
        'income': 100000.0,
        for (final (i, entry) in defaultNecessities.indexed)
          'default_$i': {
            'category': 'necessities',
            'description': entry.$1,
            'amount': entry.$2.toDouble(),
            'done': false,
          },
        'web-expense': {
          'category': 'savinvestments',
          'description': 'Web expense',
          'amount': 1500.0,
          'done': true,
        },
      };
      await db.writeTxn(() async {
        final state = (await db.activeProjections.get(1))!;
        await db.activeProjections.put(state..document = jsonEncode(document));
      });
      final (income, items) = await store.read();
      expect(income, 100000);
      expect(items, hasLength(7));
      expect(items.singleWhere((e) => e.key == 'web-expense').amount, 1500);
      await store.reset();
      final (afterIncome, afterItems) = await store.read();
      expect(afterIncome, income);
      expect(afterItems, hasLength(6));
      expect(afterItems.every((item) => !item.done), isTrue);
      expect(await db.projectionMutations.count(), 1);

      // Isar must be reused even when another caller opened it first.
      expect(await openProjection(), same(db));
      final openings = await Future.wait(
        List.generate(12, (_) => openProjection()),
      );
      expect(openings.every((value) => identical(value, db)), isTrue);

      // Flutter's widget binding otherwise replaces all HTTP with status 400.
      final previousHttpOverrides = HttpOverrides.current;
      HttpOverrides.global = null;
      addTearDown(() => HttpOverrides.global = previousHttpOverrides);
      final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      Object response = {
        'bad-row': {'amount': 100},
      };
      int responseStatus = 200;
      final subscription = server.listen((request) async {
        await request.drain<void>();
        request.response.statusCode = responseStatus;
        request.response.headers.contentType = ContentType.json;
        request.response.write(jsonEncode(response));
        await request.response.close();
      });
      final client = SupabaseClient(
        'http://127.0.0.1:${server.port}',
        'test-public-key',
        authOptions: const AuthClientOptions(autoRefreshToken: false),
      );
      addTearDown(() async {
        await client.dispose();
        await subscription.cancel();
        await server.close(force: true);
      });
      await client.auth.recoverSession(
        jsonEncode({
          'access_token': 'local-test-session',
          'token_type': 'bearer',
          'user': {'id': 'alice'},
        }),
      );
      await store.link('alice');
      final before = (await db.activeProjections.get(1))!.document;
      final queued = await db.projectionMutations.count();
      await expectLater(store.sync(client, 'alice'), throwsFormatException);
      expect((await db.activeProjections.get(1))!.document, before);
      expect(await db.projectionMutations.count(), queued);
      await store.saveExpense(
        key: 'default_0',
        category: ProjectionCategory.necessities,
        description: 'Edited without sync',
        amount: 6000,
      );
      expect(
        (await store.read()).$2.singleWhere((e) => e.key == 'default_0').amount,
        6000,
      );

      responseStatus = 503;
      response = {'message': 'Test server unavailable'};
      await expectLater(
        store.sync(client, 'alice'),
        throwsA(isA<PostgrestException>()),
      );
      await store.toggle('default_0', true);
      expect(
        (await store.read()).$2.singleWhere((e) => e.key == 'default_0').done,
        isTrue,
      );

      // Simulate an older version having saved unreadable data. Preserve its
      // bytes, recover the latest valid snapshot, and keep editing offline.
      const broken = '{"broken": null}';
      await db.writeTxn(() async {
        final state = (await db.activeProjections.get(1))!;
        await db.activeProjections.put(state..document = broken);
      });
      final recovered = await ProjectionStore(db).read();
      expect(
        recovered.$2.singleWhere((e) => e.key == 'default_0').amount,
        6000,
      );
      expect(await store.recoveredLocally(), isTrue);
      expect((await db.activeProjections.get(1))!.unreadableDocument, broken);
      await store.saveIncome(120000);
      expect((await ProjectionStore(db).read()).$1, 120000);

      // Upgrade recovery also works when no new-style backup exists yet.
      await db.writeTxn(() async {
        final state = (await db.activeProjections.get(1))!;
        await db.activeProjections.put(
          state
            ..document = broken
            ..lastReadableDocument = null,
        );
      });
      expect((await store.read()).$1, 120000);
      expect(
        (await store.read()).$2.singleWhere((e) => e.key == 'default_0').amount,
        6000,
      );
      final pendingBeforeReopen = await db.projectionMutations.count();
      await db.close();
      final reopened = await Future.wait(
        List.generate(12, (_) => openProjection()),
      );
      db = reopened.first;
      expect(reopened.every((value) => identical(value, db)), isTrue);
      store = ProjectionStore(db);
      expect((await store.read()).$1, 120000);
      expect(await db.projectionMutations.count(), pendingBeforeReopen);

      // A valid response restores cloud sync without losing post-recovery edits.
      responseStatus = 200;
      response = jsonDecode((await db.activeProjections.get(1))!.document);
      await store.sync(client, 'alice');
      expect(await store.recoveredLocally(), isFalse);
      expect(await db.projectionMutations.count(), 0);
      expect((await store.read()).$1, 120000);
    },
  );
}
