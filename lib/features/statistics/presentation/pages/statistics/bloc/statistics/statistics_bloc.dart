import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../../core/exception/network_exception.dart';
import '../../../../../domain/entities/stats_range.dart';
import '../../../../../domain/entities/statistics_entity.dart';
import '../../../../../domain/usecases/get_statistics.dart';

part 'statistics_event.dart';

part 'statistics_state.dart';

part 'statistics_bloc.freezed.dart';

class StatisticsBloc extends Bloc<StatisticsEvent, StatisticsState> {
  final GetStatistics getStatistics;

  StreamSubscription<void>? _subscription;

  StatisticsBloc({required this.getStatistics, Stream<void>? changes})
    : super(const StatisticsInitial()) {
    on<StartedStatisticsEvent>((event, emit) async {
      final next = StatisticsLoading(range: state.range);
      emit(next);
      await _load(emit, next.range);
    });

    on<RefreshedStatisticsEvent>((event, emit) async {
      await _load(emit, state.range);
    });

    on<RangeChangedStatisticsEvent>((event, emit) async {
      emit(state.copyWith(range: event.range));
      await _load(emit, event.range);
    });

    _subscription = changes?.listen((_) {
      if (!isClosed && state is! StatisticsInitial) {
        add(const StatisticsEvent.refreshed());
      }
    });
  }

  Future<void> _load(Emitter<StatisticsState> emit, StatsRange range) async {
    final result = await getStatistics.execute(range: range);
    result.fold(
      (failure) => emit(StatisticsError(failure: failure, range: range)),
      (stats) => emit(StatisticsLoaded(stats: stats, range: range)),
    );
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
