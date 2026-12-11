part of 'steam_bloc.dart';

@freezed
abstract class SteamState with _$SteamState {
  const factory SteamState.initial() = SteamInitial;

  const factory SteamState.loading() = SteamLoading;

  const factory SteamState.error({required NetworkException failure}) =
      SteamError;

  const factory SteamState.loaded({
    SteamCredentialsEntity? credentials,
    DateTime? lastImportAt,
    @Default(false) bool importing,
    @Default(false) bool saving,
    SteamImportResultEntity? result,
    String? feedback,
    @Default(false) bool feedbackIsError,
    @Default(0) int feedbackId,

    String? errorMessage,
  }) = SteamLoaded;
}
