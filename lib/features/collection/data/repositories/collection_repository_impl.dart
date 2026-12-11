import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../../../game/data/models/game_model.dart';
import '../../../game/domain/entities/game_entity.dart';
import '../../domain/entities/collection_query.dart';
import '../../domain/entities/collection_summary_entity.dart';
import '../../domain/repositories/collection_repository.dart';
import '../datasources/local/collection_local_data_source.dart';
import '../models/collection_summary_model.dart';

class CollectionRepositoryImpl extends CollectionRepository {
  final CollectionLocalDataSource collectionLocalDataSource;

  CollectionRepositoryImpl({required this.collectionLocalDataSource});

  @override
  Future<Either<NetworkException, List<GameEntity>>> getGames(
    CollectionQuery query,
  ) async {
    try {
      final List<GameModel> models = await collectionLocalDataSource.getGames(
        query,
      );
      final List<GameEntity> entities = models
          .map((e) => e.toEntity())
          .toList();
      return Right(entities);
    } catch (e) {
      return Left(NetworkException(message: 'Gagal memuat koleksi: $e'));
    }
  }

  @override
  Future<Either<NetworkException, CollectionSummaryEntity>> getSummary() async {
    try {
      final CollectionSummaryModel model = await collectionLocalDataSource
          .getSummary();
      final CollectionSummaryEntity entity = model.toEntity();
      return Right(entity);
    } catch (e) {
      return Left(NetworkException(message: 'Gagal memuat ringkasan: $e'));
    }
  }

  @override
  Future<Either<NetworkException, GameEntity?>> getContinueGame() async {
    try {
      final GameModel? model = await collectionLocalDataSource
          .getContinueGame();
      return Right(model?.toEntity());
    } catch (e) {
      return Left(NetworkException(message: 'Gagal memuat game terakhir: $e'));
    }
  }
}
