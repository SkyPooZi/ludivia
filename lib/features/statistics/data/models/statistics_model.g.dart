// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'statistics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StatisticsModel _$StatisticsModelFromJson(Map<String, dynamic> json) =>
    _StatisticsModel(
      range: $enumDecode(_$StatsRangeEnumMap, json['range']),
      totalMinutes: (json['total_minutes'] as num?)?.toInt() ?? 0,
      previousMinutes: (json['previous_minutes'] as num?)?.toInt() ?? 0,
      buckets:
          (json['buckets'] as List<dynamic>?)
              ?.map((e) => StatsBucketModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <StatsBucketModel>[],
      allTimeMinutes: (json['all_time_minutes'] as num?)?.toInt() ?? 0,
      countByStatus:
          (json['count_by_status'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, (e as num).toInt()),
          ) ??
          const <String, int>{},
      totalGames: (json['total_games'] as num?)?.toInt() ?? 0,
      topGames:
          (json['top_games'] as List<dynamic>?)
              ?.map((e) => TopGameModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <TopGameModel>[],
      unplayedOnSale: (json['unplayed_on_sale'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$StatisticsModelToJson(_StatisticsModel instance) =>
    <String, dynamic>{
      'range': _$StatsRangeEnumMap[instance.range]!,
      'total_minutes': instance.totalMinutes,
      'previous_minutes': instance.previousMinutes,
      'buckets': instance.buckets,
      'all_time_minutes': instance.allTimeMinutes,
      'count_by_status': instance.countByStatus,
      'total_games': instance.totalGames,
      'top_games': instance.topGames,
      'unplayed_on_sale': instance.unplayedOnSale,
    };

const _$StatsRangeEnumMap = {
  StatsRange.week: 'week',
  StatsRange.month: 'month',
  StatsRange.year: 'year',
};
