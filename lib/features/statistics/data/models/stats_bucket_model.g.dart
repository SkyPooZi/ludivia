// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stats_bucket_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StatsBucketModel _$StatsBucketModelFromJson(Map<String, dynamic> json) =>
    _StatsBucketModel(
      start: DateTime.parse(json['start'] as String),
      minutes: (json['minutes'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$StatsBucketModelToJson(_StatsBucketModel instance) =>
    <String, dynamic>{
      'start': instance.start.toIso8601String(),
      'minutes': instance.minutes,
    };
