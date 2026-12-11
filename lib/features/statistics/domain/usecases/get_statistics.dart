import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/stats_range.dart';
import '../entities/statistics_entity.dart';
import '../repositories/statistics_repository.dart';

class GetStatistics {
  final StatisticsRepository statisticsRepository;

  GetStatistics({required this.statisticsRepository});

  Future<Either<NetworkException, StatisticsEntity>> execute({
    required StatsRange range,
  }) async {
    return await statisticsRepository.getStatistics(range);
  }
}
