part of 'statistics_bloc.dart';

@freezed
abstract class StatisticsState with _$StatisticsState {
  const factory StatisticsState.initial({
    @Default(StatsRange.week) StatsRange range,
  }) = StatisticsInitial;

  const factory StatisticsState.loading({
    @Default(StatsRange.week) StatsRange range,
  }) = StatisticsLoading;

  const factory StatisticsState.error({
    required NetworkException failure,
    @Default(StatsRange.week) StatsRange range,
  }) = StatisticsError;

  const factory StatisticsState.loaded({
    required StatisticsEntity stats,
    @Default(StatsRange.week) StatsRange range,
  }) = StatisticsLoaded;
}
