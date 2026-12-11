import 'package:get_storage/get_storage.dart';

import 'app_settings_service.dart';

class AppSettingsServiceImpl extends AppSettingsService {
  AppSettingsServiceImpl({GetStorage? storage})
    : _storage = storage ?? GetStorage();

  final GetStorage _storage;

  static const String _kName = 'profile_name';
  static const String _kWeeklyTarget = 'weekly_target_hours';
  static const String _kReminder = 'backlog_reminder_enabled';
  static const String _kLastBackup = 'last_backup_at';
  static const String _kSteamId = 'steam_id';
  static const String _kSteamKey = 'steam_api_key';
  static const String _kSteamImportAt = 'steam_last_import_at';

  @override
  String get profileName => _storage.read<String>(_kName) ?? 'Pemain';
  @override
  Future<void> setProfileName(String v) => _storage.write(_kName, v);

  @override
  int get weeklyTargetHours => _storage.read<int>(_kWeeklyTarget) ?? 10;
  @override
  Future<void> setWeeklyTargetHours(int v) => _storage.write(_kWeeklyTarget, v);

  @override
  bool get reminderEnabled => _storage.read<bool>(_kReminder) ?? false;
  @override
  Future<void> setReminderEnabled(bool v) => _storage.write(_kReminder, v);

  @override
  DateTime? get lastBackupAt => _readDate(_kLastBackup);
  @override
  Future<void> setLastBackupAt(DateTime v) =>
      _storage.write(_kLastBackup, v.toIso8601String());

  @override
  String? get steamId => _storage.read<String>(_kSteamId);
  @override
  String? get steamApiKey => _storage.read<String>(_kSteamKey);
  @override
  bool get steamLinked =>
      (steamId?.isNotEmpty ?? false) && (steamApiKey?.isNotEmpty ?? false);

  @override
  Future<void> saveSteam({
    required String steamId,
    required String apiKey,
  }) async {
    await _storage.write(_kSteamId, steamId);
    await _storage.write(_kSteamKey, apiKey);
  }

  @override
  Future<void> clearSteam() async {
    await _storage.remove(_kSteamId);
    await _storage.remove(_kSteamKey);
    await _storage.remove(_kSteamImportAt);
  }

  @override
  DateTime? get steamLastImportAt => _readDate(_kSteamImportAt);
  @override
  Future<void> setSteamLastImportAt(DateTime v) =>
      _storage.write(_kSteamImportAt, v.toIso8601String());

  DateTime? _readDate(String key) {
    final raw = _storage.read<String>(key);
    return raw == null ? null : DateTime.tryParse(raw);
  }
}
