import '../../../../game/data/models/game_model.dart';
import '../../../domain/entities/collection_query.dart';
import '../../models/collection_summary_model.dart';

abstract class CollectionLocalDataSource {
  Future<List<GameModel>> getGames(CollectionQuery query);

  Future<CollectionSummaryModel> getSummary();

  Future<GameModel?> getContinueGame();
}
