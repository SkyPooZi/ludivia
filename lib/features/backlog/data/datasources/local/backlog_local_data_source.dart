import '../../../../game/data/models/game_model.dart';

abstract class BacklogLocalDataSource {
  Future<int> countBacklog();

  Future<GameModel?> randomPick({int? excludeId});

  Future<GameModel?> backlogGameById(int id);

  Future<List<GameModel>> oldestOnShelf({int limit = 10});

  Future<void> startPlaying(int gameId);
}
