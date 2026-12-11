// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'play_session_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlaySessionModel _$PlaySessionModelFromJson(Map<String, dynamic> json) =>
    _PlaySessionModel(
      id: (json['id'] as num?)?.toInt(),
      gameId: (json['game_id'] as num).toInt(),
      date: const DateOnlyConverter().fromJson(json['date'] as String),
      durationMinutes: (json['duration_minutes'] as num).toInt(),
      note: json['note'] as String?,
      source: json['source'] as String? ?? PlaySessionEntity.sourceManual,
    );

Map<String, dynamic> _$PlaySessionModelToJson(_PlaySessionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'game_id': instance.gameId,
      'date': const DateOnlyConverter().toJson(instance.date),
      'duration_minutes': instance.durationMinutes,
      'note': instance.note,
      'source': instance.source,
    };
