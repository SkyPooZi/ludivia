// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collection_summary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CollectionSummaryModel _$CollectionSummaryModelFromJson(
  Map<String, dynamic> json,
) => _CollectionSummaryModel(
  totalGames: (json['total_games'] as num?)?.toInt() ?? 0,
  totalMinutes: (json['total_minutes'] as num?)?.toInt() ?? 0,
  countByStatus:
      (json['count_by_status'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const <String, int>{},
);

Map<String, dynamic> _$CollectionSummaryModelToJson(
  _CollectionSummaryModel instance,
) => <String, dynamic>{
  'total_games': instance.totalGames,
  'total_minutes': instance.totalMinutes,
  'count_by_status': instance.countByStatus,
};
