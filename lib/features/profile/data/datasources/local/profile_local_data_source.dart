import '../../models/profile_model.dart';

abstract class ProfileLocalDataSource {
  Future<ProfileModel> getProfile({DateTime? now});

  Future<void> setName(String name);

  Future<void> setWeeklyTarget(int hours);

  Future<void> setReminderEnabled(bool enabled);

  Future<String> exportCsv();
}
