import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../../core/exception/network_exception.dart';
import '../../../../../domain/entities/backlog_entity.dart';
import '../../../../../domain/usecases/get_backlog.dart';
import '../../../../../domain/usecases/start_playing.dart';

part 'backlog_event.dart';

part 'backlog_state.dart';

part 'backlog_bloc.freezed.dart';

class BacklogBloc extends Bloc<BacklogEvent, BacklogState> {
  final GetBacklog getBacklog;
  final StartPlaying startPlaying;

  StreamSubscription<void>? _subscription;

  BacklogBloc({
    required this.getBacklog,
    required this.startPlaying,
    Stream<void>? changes,
  }) : super(const BacklogInitial()) {
    on<StartedBacklogEvent>((event, emit) async {
      emit(const BacklogLoading());
      await _load(emit);
    });

    on<RefreshedBacklogEvent>((event, emit) async {
      await _load(emit);
    });

    on<ShuffledBacklogEvent>((event, emit) async {
      await _load(emit, shuffle: true);
    });

    on<StartPressedBacklogEvent>((event, emit) async {
      final current = state;
      if (current is! BacklogLoaded) return;
      final result = await startPlaying.execute(gameId: event.gameId);
      result.fold(
        (failure) => emit(
          current.copyWith(
            startedGameId: null,
            feedback: failure.message,
            feedbackId: current.feedbackId + 1,
          ),
        ),
        (_) => emit(
          current.copyWith(
            startedGameId: event.gameId,
            startedToken: current.startedToken + 1,
          ),
        ),
      );
    });

    _subscription = changes?.listen((_) {
      if (!isClosed && state is! BacklogInitial) {
        add(const BacklogEvent.refreshed());
      }
    });
  }

  Future<void> _load(Emitter<BacklogState> emit, {bool shuffle = false}) async {
    final current = state;
    final previous = current is BacklogLoaded ? current : null;
    final result = await getBacklog.execute(
      currentPickId: previous?.backlog.pick?.id,
      shuffle: shuffle,
    );
    result.fold(
      (failure) => emit(BacklogError(failure: failure)),
      (backlog) => emit(
        BacklogLoaded(
          backlog: backlog,
          startedToken: previous?.startedToken ?? 0,
          feedbackId: previous?.feedbackId ?? 0,
        ),
      ),
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
