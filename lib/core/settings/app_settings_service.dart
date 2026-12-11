abstract class AppSettingsService {
  String get profileName;

  Future<void> setProfileName(String value);

  int get weeklyTargetHours;

  Future<void> setWeeklyTargetHours(int value);

  bool get reminderEnabled;

  Future<void> setReminderEnabled(bool value);

  DateTime? get lastBackupAt;

  Future<void> setLastBackupAt(DateTime value);

  String? get steamId;

  String? get steamApiKey;

  bool get steamLinked;

  Future<void> saveSteam({required String steamId, required String apiKey});

  Future<void> clearSteam();

  DateTime? get steamLastImportAt;

  Future<void> setSteamLastImportAt(DateTime value);
}
