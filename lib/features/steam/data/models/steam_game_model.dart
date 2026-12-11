import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/steam_game_entity.dart';

part 'steam_game_model.freezed.dart';

part 'steam_game_model.g.dart';

class SteamEpochConverter implements JsonConverter<DateTime?, int?> {
  const SteamEpochConverter();

  @override
  DateTime? fromJson(int? json) => (json == null || json <= 0)
      ? null
      : DateTime.fromMillisecondsSinceEpoch(json * 1000);

  @override
  int? toJson(DateTime? object) =>
      object == null ? null : object.millisecondsSinceEpoch ~/ 1000;
}

@freezed
abstract class SteamGameModel with _$SteamGameModel {
  const SteamGameModel._();

  const factory SteamGameModel({
    @JsonKey(name: 'appid') required int appId,
    required String name,
    @JsonKey(name: 'playtime_forever') @Default(0) int playtimeForever,
    @JsonKey(name: 'rtime_last_played')
    @SteamEpochConverter()
    DateTime? lastPlayedAt,
  }) = _SteamGameModel;

  factory SteamGameModel.fromJson(Map<String, dynamic> json) =>
      _$SteamGameModelFromJson(json);

  static List<SteamGameModel> fromJsonList(List data) {
    final result = <SteamGameModel>[];
    for (final item in data) {
      if (item is! Map) continue;
      final json = Map<String, dynamic>.from(item);
      final name = json['name'];
      if (json['appid'] is! int || name is! String || name.trim().isEmpty) {
        continue;
      }
      json['name'] = name.trim();
      result.add(SteamGameModel.fromJson(json));
    }
    return result;
  }

  SteamGameEntity toEntity() => SteamGameEntity(
    appId: appId,
    name: name,
    playtimeMinutes: playtimeForever,
    lastPlayedAt: lastPlayedAt,
  );

  factory SteamGameModel.fromEntity(SteamGameEntity e) => SteamGameModel(
    appId: e.appId,
    name: e.name,
    playtimeForever: e.playtimeMinutes,
    lastPlayedAt: e.lastPlayedAt,
  );
}
