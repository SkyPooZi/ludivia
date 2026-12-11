part of 'game_form_bloc.dart';

@freezed
abstract class GameFormEvent with _$GameFormEvent {
  const factory GameFormEvent.started({int? gameId}) = StartedGameFormEvent;

  const factory GameFormEvent.submitted({
    required GameEntity draft,

    String? newCoverSourcePath,
  }) = SubmittedGameFormEvent;
}
