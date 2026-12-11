part of 'backlog_bloc.dart';

@freezed
abstract class BacklogEvent with _$BacklogEvent {
  const factory BacklogEvent.started() = StartedBacklogEvent;

  const factory BacklogEvent.refreshed() = RefreshedBacklogEvent;

  const factory BacklogEvent.shuffled() = ShuffledBacklogEvent;

  const factory BacklogEvent.startPressed(int gameId) =
      StartPressedBacklogEvent;
}
