import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ludivia/core/database/database_instance.dart';
import 'package:ludivia/features/backup/data/datasources/local/backup_local_data_source_impl.dart';
import 'package:ludivia/features/profile/data/datasources/local/profile_local_data_source_impl.dart';
import 'package:ludivia/features/statistics/data/datasources/local/statistics_local_data_source_impl.dart';
import 'package:ludivia/features/statistics/domain/entities/stats_range.dart';
import 'package:ludivia/features/steam/data/datasources/local/steam_local_data_source_impl.dart';
import 'package:ludivia/features/steam/data/models/steam_game_model.dart';
import 'package:ludivia/features/steam/data/repositories/steam_repository_impl.dart';

import 'helpers/test_db.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late DatabaseManager manager;

  setUpAll(() async {
    final dir = await Directory.systemTemp.createTemp('ludivia_test_');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (call) async => dir.path,
        );
    await GetStorage.init();
  });

  setUp(() => manager = createTestManager());
  tearDown(() => manager.closeDB());

  group('Statistik', () {
    final now = DateTime(2026, 12, 10);

    test(
      'periode 7 hari: total, periode sebelumnya, 7 bucket, steam dikecualikan',
      () async {
        final g = await seedGame(manager, 'Hades II', status: 'SEDANG_MAIN');
        await seedSession(manager, g, '2026-12-10', 60);
        await seedSession(manager, g, '2026-12-05', 30);
        await seedSession(manager, g, '2026-12-03', 45);
        await seedSession(manager, g, '2026-12-09', 600, source: 'steam');

        final stats = await StatisticsLocalDataSourceImpl(manager: manager)
            .getStatistics(StatsRange.week, now: now);

        expect(stats.totalMinutes, 90);
        expect(stats.previousMinutes, 45);
        expect(
          stats.allTimeMinutes,
          735,
        );
        expect(stats.buckets, hasLength(7));
        expect(stats.buckets.last.minutes, 60);
        expect(stats.buckets.fold<int>(0, (a, b) => a + b.minutes), 90);
      },
    );

    test(
      'hari ini kosong tetap menjadi bucket terakhir dengan 0 menit',
      () async {
        final g = await seedGame(manager, 'A');
        await seedSession(manager, g, '2026-12-08', 20);

        final stats = await StatisticsLocalDataSourceImpl(manager: manager)
            .getStatistics(StatsRange.week, now: now);
        expect(stats.buckets.last.minutes, 0);
        expect(stats.totalMinutes, 20);
      },
    );

    test('periode tahun punya 12 bucket bulanan', () async {
      final g = await seedGame(manager, 'A');
      await seedSession(manager, g, '2026-03-15', 100);
      await seedSession(manager, g, '2026-12-01', 50);
      await seedSession(manager, g, '2025-12-31', 999);

      final stats = await StatisticsLocalDataSourceImpl(manager: manager)
          .getStatistics(StatsRange.year, now: now);
      expect(stats.buckets, hasLength(12));
      expect(stats.buckets[2].minutes, 100);
      expect(stats.buckets[11].minutes, 50);
      expect(stats.totalMinutes, 150);
    });

    test(
      'top game, sebaran status, dan game belum dimainkan yang dibeli diskon',
      () async {
        final a = await seedGame(manager, 'A', status: 'TAMAT');
        final b = await seedGame(manager, 'B', status: 'SEDANG_MAIN');
        await seedGame(manager, 'C', boughtOnSale: 1);
        await seedGame(manager, 'D');
        await seedSession(manager, a, '2026-12-09', 300);
        await seedSession(manager, b, '2026-12-09', 100);

        final stats = await StatisticsLocalDataSourceImpl(manager: manager)
            .getStatistics(StatsRange.week, now: now);
        expect(stats.topGames.map((t) => t.title).toList(), ['A', 'B']);
        expect(stats.countByStatus['BELUM_MAIN'], 2);
        expect(stats.totalGames, 4);
        expect(stats.unplayedOnSale, 1);
      },
    );
  });

  group('Impor Steam', () {
    final stamp = DateTime(2026, 12, 10, 9);

    test(
      'game baru masuk dengan platform, cover, status, dan sesi steam',
      () async {
        final local = SteamLocalDataSourceImpl(manager: manager);
        final result = await local.upsertGames([
          SteamGameModel(
            appId: 1145360,
            name: 'Hades',
            playtimeForever: 1200,
            lastPlayedAt: DateTime(2026, 11, 20),
          ),
          const SteamGameModel(
            appId: 620,
            name: 'Portal 2',
            playtimeForever: 0,
          ),
        ], now: stamp);

        expect(result.added, 2);
        expect(result.updated, 0);

        final db = await manager.db;
        final hades = (await db.query(
          'games',
          where: 'steam_app_id = ?',
          whereArgs: [1145360],
        )).single;
        expect(hades['platform'], 'PC · Steam');
        expect(hades['status'], 'SEDANG_MAIN');
        expect(hades['cover_url'], contains('1145360'));

        final portal = (await db.query(
          'games',
          where: 'steam_app_id = ?',
          whereArgs: [620],
        )).single;
        expect(portal['status'], 'BELUM_MAIN');

        final sessions = await db.query('play_sessions');
        expect(sessions, hasLength(1));
        expect(sessions.single['source'], 'steam');
        expect(sessions.single['duration_minutes'], 1200);
        expect(sessions.single['date'], '2026-11-20');
      },
    );

    test(
      'impor ulang memperbarui jam, bukan menggandakan game atau sesi',
      () async {
        final local = SteamLocalDataSourceImpl(manager: manager);
        await local.upsertGames([
          const SteamGameModel(appId: 1, name: 'Hades', playtimeForever: 100),
        ], now: stamp);
        final second = await local.upsertGames([
          const SteamGameModel(appId: 1, name: 'Hades', playtimeForever: 160),
        ], now: stamp);

        expect(second.added, 0);
        expect(second.updated, 1);
        final db = await manager.db;
        expect(await db.query('games'), hasLength(1));
        final sessions = await db.query('play_sessions');
        expect(sessions, hasLength(1));
        expect(sessions.single['duration_minutes'], 160);
      },
    );

    test(
      'game manual berjudul sama ditautkan, status & rating tidak berubah',
      () async {
        final id = await seedGame(
          manager,
          'hades',
          status: 'TAMAT',
          rating: 5,
          platform: 'PC · Epic Games',
        );
        final result = await SteamLocalDataSourceImpl(manager: manager)
            .upsertGames([
              const SteamGameModel(
                appId: 1145360,
                name: 'Hades',
                playtimeForever: 500,
              ),
            ], now: stamp);

        expect(result.linked, 1);
        expect(result.added, 0);
        final db = await manager.db;
        final row = (await db.query(
          'games',
          where: 'id = ?',
          whereArgs: [id],
        )).single;
        expect(row['steam_app_id'], 1145360);
        expect(row['status'], 'TAMAT');
        expect(row['rating'], 5);
        expect(row['platform'], 'PC · Epic Games');
      },
    );

    test(
      'tautan manual dengan game BELUM_MAIN yang punya jam menjadi SEDANG_MAIN',
      () async {
        final id = await seedGame(manager, 'Portal 2');
        await SteamLocalDataSourceImpl(manager: manager).upsertGames([
          const SteamGameModel(
            appId: 620,
            name: 'Portal 2',
            playtimeForever: 90,
          ),
        ], now: stamp);
        final db = await manager.db;
        final row = (await db.query(
          'games',
          where: 'id = ?',
          whereArgs: [id],
        )).single;
        expect(row['status'], 'SEDANG_MAIN');
      },
    );

    test(
      'model Steam: parsing JSON, rtime 0 dianggap belum pernah dimainkan',
      () {
        final models = SteamGameModel.fromJsonList([
          {
            'appid': 10,
            'name': ' Counter-Strike ',
            'playtime_forever': 42,
            'rtime_last_played': 0,
          },
          {'appid': 10},
          'bukan map',
        ]);
        expect(models, hasLength(1));
        expect(models.single.name, 'Counter-Strike');
        expect(models.single.playtimeForever, 42);
        expect(models.single.lastPlayedAt, isNull);
        expect(models.single.toEntity().playtimeMinutes, 42);
      },
    );

    test('normalizeId menerima link profil, vanity, dan SteamID64', () {
      expect(
        SteamRepositoryImpl.normalizeId('76561198000000000'),
        '76561198000000000',
      );
      expect(
        SteamRepositoryImpl.normalizeId(
          'https://steamcommunity.com/id/rongawi/',
        ),
        'rongawi',
      );
      expect(
        SteamRepositoryImpl.normalizeId(
          'steamcommunity.com/profiles/76561198000000000',
        ),
        '76561198000000000',
      );
      expect(SteamRepositoryImpl.normalizeId('  gabe  '), 'gabe');
    });
  });

  group('Cadangan & ekspor', () {
    test(
      'exportAll lalu replaceAll di database lain menghasilkan data identik',
      () async {
        final a = await seedGame(
          manager,
          'Hades II',
          status: 'SEDANG_MAIN',
          rating: 5,
        );
        final b = await seedGame(manager, 'Celeste', status: 'TAMAT');
        await seedSession(manager, a, '2026-12-01', 60);
        await seedSession(manager, a, '2026-12-02', 30);
        await seedSession(manager, b, '2026-11-02', 120, source: 'steam');

        final snapshot = await BackupLocalDataSourceImpl(manager: manager)
            .exportAll();
        expect(snapshot.games, hasLength(2));
        expect(snapshot.sessions, hasLength(3));
        expect(
          snapshot.gameDocuments().first.containsKey('cover_path'),
          isFalse,
        );

        final other = createTestManager();
        addTearDown(other.closeDB);
        await seedGame(other, 'Sampah lama');
        await BackupLocalDataSourceImpl(manager: other).replaceAll(snapshot);

        final db = await other.db;
        expect((await db.query('games')).map((r) => r['title']).toSet(), {
          'Hades II',
          'Celeste',
        });
        final restored = await BackupLocalDataSourceImpl(manager: other)
            .exportAll();
        expect(restored.gameDocuments(), snapshot.gameDocuments());
        expect(restored.sessionDocuments(), snapshot.sessionDocuments());
      },
    );

    test('CSV: sel berisi koma, kutip, dan baris baru di-escape', () {
      expect(ProfileLocalDataSourceImpl.csvCell('Biasa'), 'Biasa');
      expect(ProfileLocalDataSourceImpl.csvCell('A, B'), '"A, B"');
      expect(
        ProfileLocalDataSourceImpl.csvCell('Dia bilang "wow"'),
        '"Dia bilang ""wow"""',
      );
      expect(
        ProfileLocalDataSourceImpl.csvCell('baris1\nbaris2'),
        '"baris1\nbaris2"',
      );
      expect(ProfileLocalDataSourceImpl.csvCell(null), '');
    });

    test('profil: jam total, jumlah tamat, selesai%, dan jam minggu ini tanpa steam', () async {
      final a = await seedGame(
        manager,
        'A',
        status: 'TAMAT',
        createdAt: '2026-02-01T00:00:00.000',
      );
      await seedGame(manager, 'B', createdAt: '2026-01-15T00:00:00.000');
      await seedSession(manager, a, '2026-12-09', 120);
      await seedSession(manager, a, '2026-12-08', 600, source: 'steam');

      final profile = await ProfileLocalDataSourceImpl(manager: manager)
          .getProfile(now: DateTime(2026, 12, 10));
      expect(profile.totalMinutes, 720);
      expect(profile.finishedCount, 1);
      expect(profile.totalGames, 2);
      expect(profile.toEntity().completionPercent, 50);
      expect(profile.weeklyMinutes, 120);
      expect(profile.shelfSince, DateTime(2026, 1, 15));
    });
  });
}
