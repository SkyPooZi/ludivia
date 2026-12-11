part of 'steam_bloc.dart';

@freezed
abstract class SteamEvent with _$SteamEvent {
  const factory SteamEvent.started() = StartedSteamEvent;

  const factory SteamEvent.credentialsSubmitted({
    required String steamId,
    required String apiKey,
    @Default(false) bool importAfter,
  }) = CredentialsSubmittedSteamEvent;

  const factory SteamEvent.importRequested() = ImportRequestedSteamEvent;

  const factory SteamEvent.disconnected() = DisconnectedSteamEvent;
}
