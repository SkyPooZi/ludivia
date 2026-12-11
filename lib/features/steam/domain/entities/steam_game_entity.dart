import 'package:equatable/equatable.dart';

class SteamGameEntity extends Equatable {
  const SteamGameEntity({
    required this.appId,
    required this.name,
    required this.playtimeMinutes,
    this.lastPlayedAt,
  });

  static const SteamGameEntity empty = SteamGameEntity(
    appId: 0,
    name: '',
    playtimeMinutes: 0,
  );

  final int appId;
  final String name;
  final int playtimeMinutes;
  final DateTime? lastPlayedAt;

  SteamGameEntity copyWith({
    int? appId,
    String? name,
    int? playtimeMinutes,
    DateTime? lastPlayedAt,
  }) {
    return SteamGameEntity(
      appId: appId ?? this.appId,
      name: name ?? this.name,
      playtimeMinutes: playtimeMinutes ?? this.playtimeMinutes,
      lastPlayedAt: lastPlayedAt ?? this.lastPlayedAt,
    );
  }

  @override
  List<Object?> get props => [appId, name, playtimeMinutes, lastPlayedAt];
}
