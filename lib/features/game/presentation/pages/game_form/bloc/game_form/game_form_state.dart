part of 'game_form_bloc.dart';

@freezed
abstract class GameFormState with _$GameFormState {
  const factory GameFormState.initial() = GameFormInitial;

  const factory GameFormState.loading() = GameFormLoading;

  const factory GameFormState.error({required NetworkException failure}) =
      GameFormError;

  const factory GameFormState.loaded({
    GameEntity? game,
    @Default(false) bool saving,
    String? errorMessage,
    @Default(0) int errorId,

    @Default(0) int loadId,
  }) = GameFormLoaded;

  const factory GameFormState.saved({required bool isEdit}) = GameFormSaved;
}
