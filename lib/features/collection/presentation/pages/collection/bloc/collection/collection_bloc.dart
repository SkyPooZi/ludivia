import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../../../../core/exception/network_exception.dart';
import '../../../../../../game/domain/entities/game_entity.dart';
import '../../../../../../game/domain/entities/game_status.dart';
import '../../../../../../game/domain/usecases/delete_game.dart';
import '../../../../../domain/entities/collection_query.dart';
import '../../../../../domain/entities/collection_sort.dart';
import '../../../../../domain/entities/collection_summary_entity.dart';
import '../../../../../domain/usecases/get_collection_summary.dart';
import '../../../../../domain/usecases/get_continue_game.dart';
import '../../../../../domain/usecases/get_games.dart';

part 'collection_event.dart';

part 'collection_state.dart';

part 'collection_bloc.freezed.dart';

EventTransformer<E> _debounce<E>(Duration duration) {
  return (events, mapper) => events.debounceTime(duration).switchMap(mapper);
}

class CollectionBloc extends Bloc<CollectionEvent, CollectionState> {
  final GetGames getGames;
  final GetCollectionSummary getCollectionSummary;
  final GetContinueGame getContinueGame;
  final DeleteGame deleteGame;

  StreamSubscription<void>? _subscription;

  CollectionBloc({
    required this.getGames,
    required this.getCollectionSummary,
    required this.getContinueGame,
    required this.deleteGame,
    Stream<void>? changes,
  }) : super(const CollectionInitial()) {
    on<StartedCollectionEvent>((event, emit) async {
      final loading = CollectionLoading(
        filter: state.filter,
        sort: state.sort,
        search: state.search,
        searching: state.searching,
      );
      emit(loading);
      await _load(emit, loading);
    });

    on<RefreshedCollectionEvent>((event, emit) async {
      await _load(emit, state);
    }, transformer: _debounce(const Duration(milliseconds: 80)));

    on<FilterChangedCollectionEvent>((event, emit) async {
      final next = state.copyWith(filter: event.status);
      emit(next);
      await _load(emit, next);
    });

    on<SortChangedCollectionEvent>((event, emit) async {
      final next = state.copyWith(sort: event.sort);
      emit(next);
      await _load(emit, next);
    });

    on<SearchToggledCollectionEvent>((event, emit) async {
      final opening = !state.searching;
      final next = state.copyWith(
        searching: opening,
        search: opening ? state.search : '',
      );
      emit(next);
      if (!opening) await _load(emit, next);
    });

    on<SearchChangedCollectionEvent>((event, emit) async {
      final next = state.copyWith(search: event.query);
      emit(next);
      await _load(emit, next);
    }, transformer: _debounce(const Duration(milliseconds: 300)));

    on<GameDeletedCollectionEvent>((event, emit) async {
      final result = await deleteGame.execute(id: event.gameId);
      final current = state;
      if (current is! CollectionLoaded) return;
      result.fold(
        (failure) => emit(
          current.copyWith(
            feedback: failure.message,
            feedbackId: current.feedbackId + 1,
          ),
        ),
        (_) => emit(
          current.copyWith(
            feedback: 'Game dihapus dari koleksi',
            feedbackId: current.feedbackId + 1,
          ),
        ),
      );
    });

    _subscription = changes?.listen((_) {
      if (!isClosed && state is! CollectionInitial) {
        add(const CollectionEvent.refreshed());
      }
    });
  }

  Future<void> _load(
    Emitter<CollectionState> emit,
    CollectionState base,
  ) async {
    final query = CollectionQuery(
      status: base.filter,
      search: base.search,
      sort: base.sort,
    );
    final gamesResult = await getGames.execute(query: query);
    final summaryResult = await getCollectionSummary.execute();
    final continueResult = await getContinueGame.execute();

    gamesResult.fold(
      (failure) => emit(
        CollectionError(
          failure: failure,
          filter: base.filter,
          sort: base.sort,
          search: base.search,
          searching: base.searching,
        ),
      ),
      (games) {
        final previous = base is CollectionLoaded ? base : null;
        emit(
          CollectionLoaded(
            games: games,
            summary: summaryResult.getOrElse(
              () => previous?.summary ?? CollectionSummaryEntity.empty,
            ),
            continueGame: continueResult.getOrElse(() => null),
            filter: base.filter,
            sort: base.sort,
            search: base.search,
            searching: base.searching,
            feedbackId: previous?.feedbackId ?? 0,
          ),
        );
      },
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
