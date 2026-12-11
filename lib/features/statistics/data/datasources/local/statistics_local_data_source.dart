import '../../../domain/entities/stats_range.dart';
import '../../models/statistics_model.dart';

abstract class StatisticsLocalDataSource {
  Future<StatisticsModel> getStatistics(StatsRange range, {DateTime? now});
}
