// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'top_game_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TopGameModel _$TopGameModelFromJson(Map<String, dynamic> json) =>
    _TopGameModel(
      gameId: (json['game_id'] as num).toInt(),
      title: json['title'] as String,
      minutes: (json['minutes'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$TopGameModelToJson(_TopGameModel instance) =>
    <String, dynamic>{
      'game_id': instance.gameId,
      'title': instance.title,
      'minutes': instance.minutes,
    };
