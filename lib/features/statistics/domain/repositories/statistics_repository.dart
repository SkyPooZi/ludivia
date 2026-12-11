import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/stats_range.dart';
import '../entities/statistics_entity.dart';

abstract class StatisticsRepository {
  Future<Either<NetworkException, StatisticsEntity>> getStatistics(
    StatsRange range,
  );
}
