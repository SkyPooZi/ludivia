part of 'statistics_bloc.dart';

@freezed
abstract class StatisticsEvent with _$StatisticsEvent {
  const factory StatisticsEvent.started() = StartedStatisticsEvent;

  const factory StatisticsEvent.refreshed() = RefreshedStatisticsEvent;

  const factory StatisticsEvent.rangeChanged(StatsRange range) =
      RangeChangedStatisticsEvent;
}
