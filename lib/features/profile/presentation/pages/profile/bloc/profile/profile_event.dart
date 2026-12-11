part of 'profile_bloc.dart';

@freezed
abstract class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.started() = StartedProfileEvent;

  const factory ProfileEvent.refreshed() = RefreshedProfileEvent;

  const factory ProfileEvent.nameChanged(String name) = NameChangedProfileEvent;

  const factory ProfileEvent.weeklyTargetChanged(int hours) =
      WeeklyTargetChangedProfileEvent;

  const factory ProfileEvent.reminderToggled(bool enabled) =
      ReminderToggledProfileEvent;

  const factory ProfileEvent.exportRequested() = ExportRequestedProfileEvent;
}
