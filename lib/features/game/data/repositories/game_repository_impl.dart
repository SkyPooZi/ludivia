import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../../domain/entities/game_entity.dart';
import '../../domain/entities/game_status.dart';
import '../../domain/entities/play_session_entity.dart';
import '../../domain/repositories/game_repository.dart';
import '../datasources/local/game_local_data_source.dart';
import '../models/game_model.dart';
import '../models/play_session_model.dart';

class GameRepositoryImpl extends GameRepository {
  final GameLocalDataSource gameLocalDataSource;

  GameRepositoryImpl({required this.gameLocalDataSource});

  Future<Either<NetworkException, T>> _guard<T>(
    Future<T> Function() action,
    String message,
  ) async {
    try {
      return Right(await action());
    } catch (e) {
      return Left(NetworkException(message: '$message: $e'));
    }
  }

  @override
  Future<Either<NetworkException, GameEntity>> getGame(int id) async {
    try {
      final GameModel? model = await gameLocalDataSource.getGame(id);
      if (model == null) {
        return Left(NetworkException(message: 'Game tidak ditemukan.'));
      }
      final GameEntity entity = model.toEntity();
      return Right(entity);
    } catch (e) {
      return Left(NetworkException(message: 'Gagal membaca game: $e'));
    }
  }

  @override
  Future<Either<NetworkException, int>> addGame(GameEntity game) => _guard(
    () => gameLocalDataSource.insertGame(GameModel.fromEntity(game)),
    'Gagal menyimpan game',
  );

  @override
  Future<Either<NetworkException, Unit>> updateGame(GameEntity game) =>
      _guard(() async {
        await gameLocalDataSource.updateGame(GameModel.fromEntity(game));
        return unit;
      }, 'Gagal memperbarui game');

  @override
  Future<Either<NetworkException, Unit>> deleteGame(int id) => _guard(() async {
    await gameLocalDataSource.deleteGame(id);
    return unit;
  }, 'Gagal menghapus game');

  @override
  Future<Either<NetworkException, Unit>> updateStatus(
    int id,
    GameStatus status,
  ) => _guard(() async {
    await gameLocalDataSource.updateStatus(id, status);
    return unit;
  }, 'Gagal mengubah status');

  @override
  Future<Either<NetworkException, Unit>> saveRating(
    int id,
    int? rating,
    String? review,
  ) => _guard(() async {
    await gameLocalDataSource.updateRating(id, rating, review);
    return unit;
  }, 'Gagal menyimpan rating');

  @override
  Future<Either<NetworkException, List<PlaySessionEntity>>> getSessions(
    int gameId,
  ) => _guard(() async {
    final List<PlaySessionModel> models = await gameLocalDataSource.getSessions(
      gameId,
    );
    return models.map((e) => e.toEntity()).toList();
  }, 'Gagal membaca sesi bermain');

  @override
  Future<Either<NetworkException, Unit>> logSession(
    PlaySessionEntity session, {
    required int progress,
    String? progressNote,
  }) => _guard(() async {
    await gameLocalDataSource.insertSession(
      PlaySessionModel.fromEntity(session),
      progress: progress,
      progressNote: progressNote,
    );
    return unit;
  }, 'Gagal mencatat sesi');

  @override
  Future<Either<NetworkException, Unit>> deleteSession(int sessionId) =>
      _guard(() async {
        await gameLocalDataSource.deleteSession(sessionId);
        return unit;
      }, 'Gagal menghapus sesi');
}
