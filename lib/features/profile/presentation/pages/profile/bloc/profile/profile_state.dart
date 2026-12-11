part of 'profile_bloc.dart';

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = ProfileInitial;

  const factory ProfileState.loading() = ProfileLoading;

  const factory ProfileState.error({required NetworkException failure}) =
      ProfileError;

  const factory ProfileState.loaded({
    required ProfileEntity profile,
    String? feedback,
    @Default(false) bool feedbackIsError,
    @Default(0) int feedbackId,

    String? exportPath,
    @Default(0) int exportToken,
    @Default(false) bool exporting,
  }) = ProfileLoaded;
}
