import '../../../../../core/database/database_instance.dart';
import '../../../../../core/settings/app_settings_service.dart';
import '../../../../../core/settings/app_settings_service_impl.dart';
import '../../../../game/data/models/game_model.dart';
import '../../../../game/data/models/play_session_model.dart';
import '../../models/backup_snapshot_model.dart';
import 'backup_local_data_source.dart';

class BackupLocalDataSourceImpl extends BackupLocalDataSource {
  BackupLocalDataSourceImpl({
    DatabaseManager? manager,
    AppSettingsService? settings,
  }) : _manager = manager ?? DatabaseManager.instance,
       _settings = settings ?? AppSettingsServiceImpl();

  final DatabaseManager _manager;
  final AppSettingsService _settings;

  @override
  Future<BackupSnapshotModel> exportAll() async {
    final db = await _manager.db;
    final games = await db.query('games', orderBy: 'id ASC');
    final sessions = await db.query('play_sessions', orderBy: 'id ASC');
    return BackupSnapshotModel(
      games: GameModel.fromRows(games),
      sessions: PlaySessionModel.fromRows(sessions),
    );
  }

  @override
  Future<void> replaceAll(BackupSnapshotModel snapshot) async {
    final db = await _manager.db;
    await db.transaction((txn) async {
      await txn.delete('play_sessions');
      await txn.delete('games');
      for (final game in snapshot.games) {
        await txn.insert('games', game.toRow(includeId: true));
      }
      for (final session in snapshot.sessions) {
        await txn.insert('play_sessions', session.toRow(includeId: true));
      }
    });
    _manager.notifyChanged();
  }

  @override
  DateTime? getLastBackupAt() => _settings.lastBackupAt;

  @override
  Future<void> setLastBackupAt(DateTime value) =>
      _settings.setLastBackupAt(value);
}
