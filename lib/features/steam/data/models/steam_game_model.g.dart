// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'steam_game_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SteamGameModel _$SteamGameModelFromJson(Map<String, dynamic> json) =>
    _SteamGameModel(
      appId: (json['appid'] as num).toInt(),
      name: json['name'] as String,
      playtimeForever: (json['playtime_forever'] as num?)?.toInt() ?? 0,
      lastPlayedAt: const SteamEpochConverter().fromJson(
        (json['rtime_last_played'] as num?)?.toInt(),
      ),
    );

Map<String, dynamic> _$SteamGameModelToJson(_SteamGameModel instance) =>
    <String, dynamic>{
      'appid': instance.appId,
      'name': instance.name,
      'playtime_forever': instance.playtimeForever,
      'rtime_last_played': const SteamEpochConverter().toJson(
        instance.lastPlayedAt,
      ),
    };
