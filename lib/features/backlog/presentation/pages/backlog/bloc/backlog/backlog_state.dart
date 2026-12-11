part of 'backlog_bloc.dart';

@freezed
abstract class BacklogState with _$BacklogState {
  const factory BacklogState.initial() = BacklogInitial;

  const factory BacklogState.loading() = BacklogLoading;

  const factory BacklogState.error({required NetworkException failure}) =
      BacklogError;

  const factory BacklogState.loaded({
    required BacklogEntity backlog,

    int? startedGameId,
    @Default(0) int startedToken,
    String? feedback,
    @Default(0) int feedbackId,
  }) = BacklogLoaded;
}
