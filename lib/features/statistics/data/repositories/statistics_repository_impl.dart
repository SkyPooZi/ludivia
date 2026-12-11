import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../../domain/entities/stats_range.dart';
import '../../domain/entities/statistics_entity.dart';
import '../../domain/repositories/statistics_repository.dart';
import '../datasources/local/statistics_local_data_source.dart';
import '../models/statistics_model.dart';

class StatisticsRepositoryImpl extends StatisticsRepository {
  final StatisticsLocalDataSource statisticsLocalDataSource;

  StatisticsRepositoryImpl({required this.statisticsLocalDataSource});

  @override
  Future<Either<NetworkException, StatisticsEntity>> getStatistics(
    StatsRange range,
  ) async {
    try {
      final StatisticsModel model = await statisticsLocalDataSource
          .getStatistics(range);
      final StatisticsEntity entity = model.toEntity();
      return Right(entity);
    } catch (e) {
      return Left(NetworkException(message: 'Gagal memuat statistik: $e'));
    }
  }
}
