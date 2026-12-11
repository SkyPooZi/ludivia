// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backup_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BackupResultModel _$BackupResultModelFromJson(Map<String, dynamic> json) =>
    _BackupResultModel(
      gameCount: (json['game_count'] as num?)?.toInt() ?? 0,
      sessionCount: (json['session_count'] as num?)?.toInt() ?? 0,
      at: DateTime.parse(json['at'] as String),
    );

Map<String, dynamic> _$BackupResultModelToJson(_BackupResultModel instance) =>
    <String, dynamic>{
      'game_count': instance.gameCount,
      'session_count': instance.sessionCount,
      'at': instance.at.toIso8601String(),
    };
