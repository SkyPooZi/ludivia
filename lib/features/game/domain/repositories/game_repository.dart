import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/game_entity.dart';
import '../entities/game_status.dart';
import '../entities/play_session_entity.dart';

abstract class GameRepository {
  Future<Either<NetworkException, GameEntity>> getGame(int id);

  Future<Either<NetworkException, int>> addGame(GameEntity game);

  Future<Either<NetworkException, Unit>> updateGame(GameEntity game);

  Future<Either<NetworkException, Unit>> deleteGame(int id);

  Future<Either<NetworkException, Unit>> updateStatus(
    int id,
    GameStatus status,
  );

  Future<Either<NetworkException, Unit>> saveRating(
    int id,
    int? rating,
    String? review,
  );

  Future<Either<NetworkException, List<PlaySessionEntity>>> getSessions(
    int gameId,
  );

  Future<Either<NetworkException, Unit>> logSession(
    PlaySessionEntity session, {
    required int progress,
    String? progressNote,
  });

  Future<Either<NetworkException, Unit>> deleteSession(int sessionId);
}
