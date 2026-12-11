import 'package:equatable/equatable.dart';

class SteamCredentialsEntity extends Equatable {
  const SteamCredentialsEntity({required this.steamId, required this.apiKey});

  static const SteamCredentialsEntity empty = SteamCredentialsEntity(
    steamId: '',
    apiKey: '',
  );

  final String steamId;
  final String apiKey;

  SteamCredentialsEntity copyWith({String? steamId, String? apiKey}) {
    return SteamCredentialsEntity(
      steamId: steamId ?? this.steamId,
      apiKey: apiKey ?? this.apiKey,
    );
  }

  @override
  List<Object?> get props => [steamId, apiKey];
}
