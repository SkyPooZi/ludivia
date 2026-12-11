import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../../../game/domain/entities/game_entity.dart';
import '../entities/collection_query.dart';
import '../entities/collection_summary_entity.dart';

abstract class CollectionRepository {
  Future<Either<NetworkException, List<GameEntity>>> getGames(
    CollectionQuery query,
  );

  Future<Either<NetworkException, CollectionSummaryEntity>> getSummary();

  Future<Either<NetworkException, GameEntity?>> getContinueGame();
}
