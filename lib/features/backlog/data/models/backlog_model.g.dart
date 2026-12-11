// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backlog_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BacklogModel _$BacklogModelFromJson(Map<String, dynamic> json) =>
    _BacklogModel(
      totalCount: (json['total_count'] as num?)?.toInt() ?? 0,
      pick: json['pick'] == null
          ? null
          : GameModel.fromJson(json['pick'] as Map<String, dynamic>),
      oldest:
          (json['oldest'] as List<dynamic>?)
              ?.map((e) => GameModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <GameModel>[],
    );

Map<String, dynamic> _$BacklogModelToJson(_BacklogModel instance) =>
    <String, dynamic>{
      'total_count': instance.totalCount,
      'pick': instance.pick,
      'oldest': instance.oldest,
    };
