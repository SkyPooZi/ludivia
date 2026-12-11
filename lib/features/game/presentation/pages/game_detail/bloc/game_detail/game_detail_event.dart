part of 'game_detail_bloc.dart';

@freezed
abstract class GameDetailEvent with _$GameDetailEvent {
  const factory GameDetailEvent.started(int gameId) = StartedGameDetailEvent;

  const factory GameDetailEvent.refreshed() = RefreshedGameDetailEvent;

  const factory GameDetailEvent.statusChanged(GameStatus status) =
      StatusChangedGameDetailEvent;

  const factory GameDetailEvent.ratingSaved({int? rating, String? review}) =
      RatingSavedGameDetailEvent;

  const factory GameDetailEvent.sessionLogged({
    required DateTime date,
    required int durationMinutes,
    required int progress,
    String? progressNote,
  }) = SessionLoggedGameDetailEvent;

  const factory GameDetailEvent.sessionDeleted(int sessionId) =
      SessionDeletedGameDetailEvent;

  const factory GameDetailEvent.deleted() = DeletedGameDetailEvent;
}
