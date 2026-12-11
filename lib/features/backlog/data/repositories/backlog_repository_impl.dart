import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../../../game/data/models/game_model.dart';
import '../../domain/entities/backlog_entity.dart';
import '../../domain/repositories/backlog_repository.dart';
import '../datasources/local/backlog_local_data_source.dart';
import '../models/backlog_model.dart';

class BacklogRepositoryImpl extends BacklogRepository {
  final BacklogLocalDataSource backlogLocalDataSource;

  BacklogRepositoryImpl({required this.backlogLocalDataSource});

  @override
  Future<Either<NetworkException, BacklogEntity>> getBacklog(
    BacklogParams params,
  ) async {
    try {
      final count = await backlogLocalDataSource.countBacklog();
      if (count == 0) return const Right(BacklogEntity.empty);

      GameModel? pick = (!params.shuffle && params.currentPickId != null)
          ? await backlogLocalDataSource.backlogGameById(params.currentPickId!)
          : null;
      pick ??= await backlogLocalDataSource.randomPick(
        excludeId: params.shuffle ? params.currentPickId : null,
      );
      pick ??= await backlogLocalDataSource.randomPick();

      final oldest = await backlogLocalDataSource.oldestOnShelf();

      final BacklogModel model = BacklogModel(
        totalCount: count,
        pick: pick,
        oldest: oldest,
      );
      final BacklogEntity entity = model.toEntity();
      return Right(entity);
    } catch (e) {
      return Left(NetworkException(message: 'Gagal memuat backlog: $e'));
    }
  }

  @override
  Future<Either<NetworkException, Unit>> startPlaying(int gameId) async {
    try {
      await backlogLocalDataSource.startPlaying(gameId);
      return const Right(unit);
    } catch (e) {
      return Left(NetworkException(message: 'Gagal mengubah status: $e'));
    }
  }
}
