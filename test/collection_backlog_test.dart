import 'package:flutter_test/flutter_test.dart';
import 'package:ludivia/core/database/database_instance.dart';
import 'package:ludivia/features/backlog/data/datasources/local/backlog_local_data_source_impl.dart';
import 'package:ludivia/features/backlog/data/repositories/backlog_repository_impl.dart';
import 'package:ludivia/features/backlog/domain/repositories/backlog_repository.dart';
import 'package:ludivia/features/collection/data/datasources/local/collection_local_data_source_impl.dart';
import 'package:ludivia/features/collection/data/repositories/collection_repository_impl.dart';
import 'package:ludivia/features/collection/domain/entities/collection_query.dart';
import 'package:ludivia/features/collection/domain/entities/collection_sort.dart';
import 'package:ludivia/features/game/domain/entities/game_entity.dart';
import 'package:ludivia/features/game/domain/entities/game_status.dart';

import 'helpers/test_db.dart';

void main() {
  late DatabaseManager manager;
  late CollectionRepositoryImpl collection;
  late BacklogRepositoryImpl backlog;

  setUp(() {
    manager = createTestManager();
    collection = CollectionRepositoryImpl(
      collectionLocalDataSource: CollectionLocalDataSourceImpl(
        manager: manager,
      ),
    );
    backlog = BacklogRepositoryImpl(
      backlogLocalDataSource: BacklogLocalDataSourceImpl(manager: manager),
    );
  });

  tearDown(() => manager.closeDB());

  Future<List<String>> titles(CollectionQuery q) async {
    final games = (await collection.getGames(q))
        .getOrElse(() => <GameEntity>[]);
    return games.map((g) => g.title).toList();
  }

  group('Koleksi', () {
    setUp(() async {
      final elden = await seedGame(
        manager,
        'Elden Ring',
        status: 'SEDANG_MAIN',
        rating: 5,
        createdAt: '2026-03-01T00:00:00.000',
      );
      final hades = await seedGame(
        manager,
        'Hades II',
        status: 'BELUM_MAIN',
        createdAt: '2026-02-01T00:00:00.000',
      );
      final celeste = await seedGame(
        manager,
        'Celeste',
        status: 'TAMAT',
        rating: 4,
        createdAt: '2026-01-01T00:00:00.000',
      );
      await seedGame(
        manager,
        '100% Orange Juice',
        createdAt: '2026-04-01T00:00:00.000',
      );
      await seedSession(manager, elden, '2026-12-01', 600);
      await seedSession(manager, celeste, '2026-12-05', 120);
      await seedSession(manager, hades, '2026-12-09', 30);
    });

    test('filter status', () async {
      expect(await titles(const CollectionQuery(status: GameStatus.tamat)), [
        'Celeste',
      ]);
      expect(
        await titles(const CollectionQuery(status: GameStatus.sedangMain)),
        ['Elden Ring'],
      );
    });

    test('urut judul A-Z', () async {
      expect(await titles(const CollectionQuery(sort: CollectionSort.title)), [
        '100% Orange Juice',
        'Celeste',
        'Elden Ring',
        'Hades II',
      ]);
    });

    test('urut jam main terbanyak', () async {
      final result = await titles(
        const CollectionQuery(sort: CollectionSort.hours),
      );
      expect(result.take(3), ['Elden Ring', 'Celeste', 'Hades II']);
    });

    test(
      'urut terakhir dimainkan, game belum pernah main di paling bawah',
      () async {
        final result = await titles(
          const CollectionQuery(sort: CollectionSort.lastPlayed),
        );
        expect(result.take(3), ['Hades II', 'Celeste', 'Elden Ring']);
        expect(result.last, '100% Orange Juice');
      },
    );

    test(
      'pencarian tidak peka huruf besar dan memperlakukan % sebagai teks biasa',
      () async {
        expect(await titles(const CollectionQuery(search: 'hades')), [
          'Hades II',
        ]);
        expect(await titles(const CollectionQuery(search: '100%')), [
          '100% Orange Juice',
        ]);
        expect(await titles(const CollectionQuery(search: '%')), [
          '100% Orange Juice',
        ]);
        expect(
          await titles(const CollectionQuery(search: 'tidak ada')),
          isEmpty,
        );
      },
    );

    test('ringkasan: total game, total menit, hitungan per status', () async {
      final summary = (await collection.getSummary()).getOrElse(
        () => throw StateError('x'),
      );
      expect(summary.totalGames, 4);
      expect(summary.totalMinutes, 750);
      expect(summary.countByStatus[GameStatus.tamat], 1);
      expect(summary.countByStatus[GameStatus.sedangMain], 1);
      expect(summary.countByStatus[GameStatus.belumMain], 2);
    });

    test('Lanjutkan = game Sedang Main yang terakhir dimainkan', () async {
      final game = (await collection.getContinueGame()).getOrElse(() => null);
      expect(game?.title, 'Elden Ring');
    });
  });

  group('Backlog', () {
    test('hanya menghitung BELUM_MAIN dan memberi pilihan malam ini', () async {
      await seedGame(manager, 'A', status: 'TAMAT');
      final b = await seedGame(
        manager,
        'B',
        createdAt: '2026-01-01T00:00:00.000',
      );
      await seedGame(manager, 'C', createdAt: '2026-02-01T00:00:00.000');

      final result = (await backlog.getBacklog(const BacklogParams()))
          .getOrElse(() => throw StateError('x'));
      expect(result.totalCount, 2);
      expect(result.pick, isNotNull);
      expect(result.pick!.status, GameStatus.belumMain);
      expect(result.oldest.first.id, b);
    });

    test('shuffle memilih game lain bila ada lebih dari satu', () async {
      final a = await seedGame(manager, 'A');
      await seedGame(manager, 'B');
      for (var i = 0; i < 10; i++) {
        final result = (await backlog.getBacklog(
          BacklogParams(currentPickId: a, shuffle: true),
        )).getOrElse(() => throw StateError('x'));
        expect(result.pick!.id, isNot(a));
      }
    });

    test('backlog kosong tidak punya pilihan', () async {
      await seedGame(manager, 'A', status: 'TAMAT');
      final result = (await backlog.getBacklog(const BacklogParams()))
          .getOrElse(() => throw StateError('x'));
      expect(result.totalCount, 0);
      expect(result.pick, isNull);
    });

    test('startPlaying mengubah status menjadi SEDANG_MAIN', () async {
      final id = await seedGame(manager, 'A');
      await backlog.startPlaying(id);
      final db = await manager.db;
      final row = (await db.query(
        'games',
        where: 'id = ?',
        whereArgs: [id],
      )).single;
      expect(row['status'], 'SEDANG_MAIN');
    });
  });
}
