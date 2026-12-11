import '../../../domain/entities/game_status.dart';
import '../../models/game_model.dart';
import '../../models/play_session_model.dart';

abstract class GameLocalDataSource {
  Future<GameModel?> getGame(int id);

  Future<int> insertGame(GameModel game);

  Future<void> updateGame(GameModel game);

  Future<void> deleteGame(int id);

  Future<void> updateStatus(int id, GameStatus status);

  Future<void> updateRating(int id, int? rating, String? review);

  Future<List<PlaySessionModel>> getSessions(int gameId);

  Future<void> insertSession(
    PlaySessionModel session, {
    required int progress,
    String? progressNote,
  });

  Future<void> deleteSession(int sessionId);
}
