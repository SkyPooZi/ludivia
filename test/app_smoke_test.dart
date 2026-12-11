import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ludivia/core/database/database_instance.dart';
import 'package:ludivia/features/profile/presentation/pages/profile/page/profile_screen.dart';
import 'package:ludivia/main.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'helpers/test_db.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    final dir = await Directory.systemTemp.createTemp('ludivia_smoke_');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => dir.path,
        );
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    databaseFactory = databaseFactoryFfiNoIsolate;
    await databaseFactory.setDatabasesPath(dir.path);
    await GetStorage.init();
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('alur utama aplikasi berjalan tanpa error', (tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final manager = DatabaseManager.instance;
    await tester.runAsync(() async {
      final elden = await seedGame(
        manager,
        'Elden Ring',
        status: 'SEDANG_MAIN',
        platform: 'PlayStation 5',
        progress: 40,
      );
      await seedGame(manager, 'Hades II');
      await seedGame(manager, 'Celeste', status: 'TAMAT', progress: 100);
      final today = DateTime.now();
      final iso =
          '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
      await seedSession(manager, elden, iso, 95);
    });

    await tester.pumpWidget(const MyApp());
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
    await tester.pump(const Duration(seconds: 3));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 500)),
    );
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Elden Ring'), findsWidgets);
    expect(find.text('Celeste'), findsWidgets);

    Future<void> settle() async {
      await tester.pump();
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 400)),
      );
      await tester.pump(const Duration(milliseconds: 1000));
    }

    await tester.tap(find.text('BACKLOG').last);
    await settle();
    expect(find.text('Hades II'), findsWidgets);

    await tester.tap(find.text('STATISTIK').last);
    await settle();
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('PROFIL').last);
    await settle();
    await settle();
    expect(find.text('Ekspor koleksi'), findsOneWidget);

    final profileScroll = find.descendant(
      of: find.byType(ProfileScreen),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(
      find.text('Impor dari Steam'),
      150,
      scrollable: profileScroll,
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Impor dari Steam'));
    await settle();
    expect(find.text('SIMPAN & IMPOR'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back_rounded).last);
    await settle();

    await tester.scrollUntilVisible(
      find.text('Cadangkan data'),
      150,
      scrollable: profileScroll,
    );
    await tester.tap(find.text('Cadangkan data'));
    await settle();
    expect(find.text('Firebase belum dikonfigurasi'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back_rounded).last);
    await settle();

    await tester.tap(find.byIcon(Icons.add_rounded).last);
    await settle();
    expect(find.text('Judul game'), findsWidgets);
    await tester.tap(find.byIcon(Icons.close_rounded).last);
    await settle();

    await tester.tap(find.text('KOLEKSI').last);
    await settle();
    await tester.tap(find.text('Celeste').first);
    await settle();
    expect(tester.takeException(), isNull);
    expect(find.text('CELESTE'), findsWidgets);
    expect(find.text('CATAT SESI'), findsOneWidget);
  });
}
