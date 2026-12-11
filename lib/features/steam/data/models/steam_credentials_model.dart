import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/steam_credentials_entity.dart';

part 'steam_credentials_model.freezed.dart';

part 'steam_credentials_model.g.dart';

@freezed
abstract class SteamCredentialsModel with _$SteamCredentialsModel {
  const SteamCredentialsModel._();

  const factory SteamCredentialsModel({
    @JsonKey(name: 'steam_id') required String steamId,
    @JsonKey(name: 'api_key') required String apiKey,
  }) = _SteamCredentialsModel;

  factory SteamCredentialsModel.fromJson(Map<String, dynamic> json) =>
      _$SteamCredentialsModelFromJson(json);

  SteamCredentialsEntity toEntity() =>
      SteamCredentialsEntity(steamId: steamId, apiKey: apiKey);

  factory SteamCredentialsModel.fromEntity(SteamCredentialsEntity e) =>
      SteamCredentialsModel(steamId: e.steamId, apiKey: e.apiKey);
}
