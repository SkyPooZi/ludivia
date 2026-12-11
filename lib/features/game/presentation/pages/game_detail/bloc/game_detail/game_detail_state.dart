part of 'game_detail_bloc.dart';

@freezed
abstract class GameDetailState with _$GameDetailState {
  const factory GameDetailState.initial() = GameDetailInitial;

  const factory GameDetailState.loading() = GameDetailLoading;

  const factory GameDetailState.error({required NetworkException failure}) =
      GameDetailError;

  const factory GameDetailState.loaded({
    required GameEntity game,
    required List<PlaySessionEntity> sessions,

    String? feedback,
    @Default(false) bool feedbackIsError,
    @Default(0) int feedbackId,
  }) = GameDetailLoaded;

  const factory GameDetailState.deleted() = GameDetailDeleted;
}
