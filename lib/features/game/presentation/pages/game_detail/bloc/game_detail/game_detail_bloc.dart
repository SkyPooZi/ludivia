import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../../core/exception/network_exception.dart';
import '../../../../../domain/entities/game_entity.dart';
import '../../../../../domain/entities/game_status.dart';
import '../../../../../domain/entities/play_session_entity.dart';
import '../../../../../domain/usecases/delete_game.dart';
import '../../../../../domain/usecases/delete_play_session.dart';
import '../../../../../domain/usecases/get_game.dart';
import '../../../../../domain/usecases/get_play_sessions.dart';
import '../../../../../domain/usecases/log_play_session.dart';
import '../../../../../domain/usecases/save_rating.dart';
import '../../../../../domain/usecases/update_game_status.dart';

part 'game_detail_event.dart';

part 'game_detail_state.dart';

part 'game_detail_bloc.freezed.dart';

class GameDetailBloc extends Bloc<GameDetailEvent, GameDetailState> {
  final GetGame getGame;
  final GetPlaySessions getPlaySessions;
  final UpdateGameStatus updateGameStatus;
  final SaveRating saveRating;
  final LogPlaySession logPlaySession;
  final DeletePlaySession deletePlaySession;
  final DeleteGame deleteGame;

  StreamSubscription<void>? _subscription;
  int? _gameId;

  GameDetailBloc({
    required this.getGame,
    required this.getPlaySessions,
    required this.updateGameStatus,
    required this.saveRating,
    required this.logPlaySession,
    required this.deletePlaySession,
    required this.deleteGame,
    Stream<void>? changes,
  }) : super(const GameDetailInitial()) {
    on<StartedGameDetailEvent>((event, emit) async {
      _gameId = event.gameId;
      emit(const GameDetailLoading());
      await _load(emit);
    });

    on<RefreshedGameDetailEvent>((event, emit) async {
      await _load(emit);
    });

    on<StatusChangedGameDetailEvent>((event, emit) async {
      final id = _gameId;
      if (id == null) return;
      final result = await updateGameStatus.execute(
        gameId: id,
        status: event.status,
      );
      await _handle(
        emit,
        result,
        event.status == GameStatus.tamat
            ? 'Status Tamat, progres otomatis 100%'
            : 'Status diubah ke ${event.status.label}',
      );
    });

    on<RatingSavedGameDetailEvent>((event, emit) async {
      final id = _gameId;
      if (id == null) return;
      final result = await saveRating.execute(
        gameId: id,
        rating: event.rating,
        review: event.review,
      );
      await _handle(
        emit,
        result,
        event.rating == null ? 'Rating dihapus' : 'Rating tersimpan',
      );
    });

    on<SessionLoggedGameDetailEvent>((event, emit) async {
      final id = _gameId;
      if (id == null) return;
      final result = await logPlaySession.execute(
        session: PlaySessionEntity(
          gameId: id,
          date: event.date,
          durationMinutes: event.durationMinutes,
        ),
        progress: event.progress,
        progressNote: event.progressNote,
      );
      await _handle(emit, result, 'Sesi bermain tercatat');
    });

    on<SessionDeletedGameDetailEvent>((event, emit) async {
      final result = await deletePlaySession.execute(
        sessionId: event.sessionId,
      );
      await _handle(emit, result, 'Sesi dihapus');
    });

    on<DeletedGameDetailEvent>((event, emit) async {
      final id = _gameId;
      if (id == null) return;
      final result = await deleteGame.execute(id: id);
      result.fold(
        (failure) => _feedback(emit, failure.message, isError: true),
        (_) => emit(const GameDetailDeleted()),
      );
    });

    _subscription = changes?.listen((_) {
      if (_gameId != null && !isClosed && state is! GameDetailDeleted) {
        add(const GameDetailEvent.refreshed());
      }
    });
  }

  Future<void> _load(Emitter<GameDetailState> emit) async {
    final id = _gameId;
    if (id == null) return;

    final gameResult = await getGame.execute(id: id);
    final sessionResult = await getPlaySessions.execute(gameId: id);

    gameResult.fold((failure) => emit(GameDetailError(failure: failure)), (
      game,
    ) {
      final current = state;
      emit(
        GameDetailLoaded(
          game: game,
          sessions: sessionResult.getOrElse(() => const []),
          feedbackId: current is GameDetailLoaded ? current.feedbackId : 0,
        ),
      );
    });
  }

  void _feedback(
    Emitter<GameDetailState> emit,
    String message, {
    bool isError = false,
  }) {
    final current = state;
    if (current is! GameDetailLoaded) return;
    emit(
      current.copyWith(
        feedback: message,
        feedbackIsError: isError,
        feedbackId: current.feedbackId + 1,
      ),
    );
  }

  Future<void> _handle(
    Emitter<GameDetailState> emit,
    Either<NetworkException, Unit> result,
    String successMessage,
  ) async {
    await result.fold(
      (failure) async => _feedback(emit, failure.message, isError: true),
      (_) async {
        await _load(emit);
        _feedback(emit, successMessage);
      },
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
