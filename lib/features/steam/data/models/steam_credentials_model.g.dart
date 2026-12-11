// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'steam_credentials_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SteamCredentialsModel _$SteamCredentialsModelFromJson(
  Map<String, dynamic> json,
) => _SteamCredentialsModel(
  steamId: json['steam_id'] as String,
  apiKey: json['api_key'] as String,
);

Map<String, dynamic> _$SteamCredentialsModelToJson(
  _SteamCredentialsModel instance,
) => <String, dynamic>{
  'steam_id': instance.steamId,
  'api_key': instance.apiKey,
};
