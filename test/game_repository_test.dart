import 'package:flutter_test/flutter_test.dart';
import 'package:ludivia/core/database/database_instance.dart';
import 'package:ludivia/features/game/data/datasources/local/game_local_data_source_impl.dart';
import 'package:ludivia/features/game/data/repositories/game_repository_impl.dart';
import 'package:ludivia/features/game/domain/entities/game_entity.dart';
import 'package:ludivia/features/game/domain/entities/game_status.dart';
import 'package:ludivia/features/game/domain/entities/play_session_entity.dart';

import 'helpers/test_db.dart';

void main() {
  late DatabaseManager manager;
  late GameRepositoryImpl repo;

  setUp(() {
    manager = createTestManager();
    repo = GameRepositoryImpl(
      gameLocalDataSource: GameLocalDataSourceImpl(manager: manager),
    );
  });

  tearDown(() => manager.closeDB());

  GameEntity newGame({String title = 'Hades II'}) => GameEntity(
    title: title,
    platform: 'PC · Steam',
    genre: 'Roguelike',
    createdAt: DateTime(2026, 12, 1),
    price: 250000,
    boughtOnSale: true,
  );

  Future<int> add([GameEntity? game]) async {
    final result = await repo.addGame(game ?? newGame());
    return result.getOrElse(() => -1);
  }

  test(
    'addGame lalu getGame mengembalikan data yang sama, jam main 0',
    () async {
      final id = await add();
      expect(id, greaterThan(0));

      final game = (await repo.getGame(id))
          .getOrElse(() => throw StateError('gagal'));
      expect(game.title, 'Hades II');
      expect(game.status, GameStatus.belumMain);
      expect(game.totalMinutes, 0);
      expect(game.lastPlayedAt, isNull);
      expect(game.boughtOnSale, isTrue);
      expect(game.price, 250000);
    },
  );

  test('getGame untuk id yang tidak ada mengembalikan Left', () async {
    expect((await repo.getGame(999)).isLeft(), isTrue);
  });

  test('logSession menjumlahkan jam, memperbarui progres, dan otomatis SEDANG_MAIN', () async {
    final id = await add();
    await repo.logSession(
      PlaySessionEntity(
        gameId: id,
        date: DateTime(2026, 12, 2),
        durationMinutes: 90,
      ),
      progress: 20,
      progressNote: 'Selesai area 1',
    );
    await repo.logSession(
      PlaySessionEntity(
        gameId: id,
        date: DateTime(2026, 12, 4),
        durationMinutes: 30,
      ),
      progress: 35,
    );

    final game = (await repo.getGame(id))
        .getOrElse(() => throw StateError('gagal'));
    expect(game.totalMinutes, 120);
    expect(game.progress, 35);
    expect(game.status, GameStatus.sedangMain);
    expect(game.lastPlayedAt, DateTime(2026, 12, 4));

    final sessions = (await repo.getSessions(id)).getOrElse(() => []);
    expect(sessions.map((s) => s.durationMinutes), [30, 90]); // terbaru dulu
  });

  test('status TAMAT otomatis mengisi progres 100', () async {
    final id = await add();
    await repo.updateStatus(id, GameStatus.tamat);
    final game = (await repo.getGame(id))
        .getOrElse(() => throw StateError('gagal'));
    expect(game.status, GameStatus.tamat);
    expect(game.progress, 100);
  });

  test('menghapus game ikut menghapus sesinya (ON DELETE CASCADE)', () async {
    final id = await add();
    await repo.logSession(
      PlaySessionEntity(
        gameId: id,
        date: DateTime(2026, 12, 2),
        durationMinutes: 45,
      ),
      progress: 10,
    );
    await repo.deleteGame(id);

    final db = await manager.db;
    expect(await db.query('play_sessions'), isEmpty);
    expect(await db.query('games'), isEmpty);
  });

  test('menghapus satu sesi mengurangi total jam', () async {
    final id = await add();
    await repo.logSession(
      PlaySessionEntity(
        gameId: id,
        date: DateTime(2026, 12, 2),
        durationMinutes: 60,
      ),
      progress: 10,
    );
    await repo.logSession(
      PlaySessionEntity(
        gameId: id,
        date: DateTime(2026, 12, 3),
        durationMinutes: 40,
      ),
      progress: 15,
    );
    final sessions = (await repo.getSessions(id)).getOrElse(() => []);
    await repo.deleteSession(sessions.first.id!);

    final game = (await repo.getGame(id))
        .getOrElse(() => throw StateError('gagal'));
    expect(game.totalMinutes, 60);
  });

  test('saveRating menyimpan rating dan ulasan', () async {
    final id = await add();
    await repo.saveRating(id, 5, 'Mantap');
    final game = (await repo.getGame(id))
        .getOrElse(() => throw StateError('gagal'));
    expect(game.rating, 5);
    expect(game.review, 'Mantap');
  });

  test('setiap penulisan memicu stream changes', () async {
    var events = 0;
    final sub = manager.changes.listen((_) => events++);
    final id = await add();
    await repo.updateStatus(id, GameStatus.sedangMain);
    await Future<void>.delayed(Duration.zero);
    await sub.cancel();
    expect(events, greaterThanOrEqualTo(2));
  });
}
