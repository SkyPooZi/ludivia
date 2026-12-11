import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../game/domain/entities/game_status.dart';
import '../../domain/entities/stats_range.dart';
import '../../domain/entities/statistics_entity.dart';
import 'stats_bucket_model.dart';
import 'top_game_model.dart';

part 'statistics_model.freezed.dart';

part 'statistics_model.g.dart';

@freezed
abstract class StatisticsModel with _$StatisticsModel {
  const StatisticsModel._();

  const factory StatisticsModel({
    required StatsRange range,
    @JsonKey(name: 'total_minutes') @Default(0) int totalMinutes,
    @JsonKey(name: 'previous_minutes') @Default(0) int previousMinutes,
    @Default(<StatsBucketModel>[]) List<StatsBucketModel> buckets,
    @JsonKey(name: 'all_time_minutes') @Default(0) int allTimeMinutes,

    @JsonKey(name: 'count_by_status')
    @Default(<String, int>{})
    Map<String, int> countByStatus,
    @JsonKey(name: 'total_games') @Default(0) int totalGames,
    @JsonKey(name: 'top_games')
    @Default(<TopGameModel>[])
    List<TopGameModel> topGames,
    @JsonKey(name: 'unplayed_on_sale') @Default(0) int unplayedOnSale,
  }) = _StatisticsModel;

  factory StatisticsModel.fromJson(Map<String, dynamic> json) =>
      _$StatisticsModelFromJson(json);

  StatisticsEntity toEntity() => StatisticsEntity(
    range: range,
    totalMinutes: totalMinutes,
    previousMinutes: previousMinutes,
    buckets: buckets.map((e) => e.toEntity()).toList(),
    allTimeMinutes: allTimeMinutes,
    countByStatus: {
      for (final e in countByStatus.entries) GameStatus.fromDb(e.key): e.value,
    },
    totalGames: totalGames,
    topGames: topGames.map((e) => e.toEntity()).toList(),
    unplayedOnSale: unplayedOnSale,
  );
}
