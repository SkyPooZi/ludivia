import '../../models/backup_snapshot_model.dart';

abstract class BackupLocalDataSource {
  Future<BackupSnapshotModel> exportAll();

  Future<void> replaceAll(BackupSnapshotModel snapshot);

  DateTime? getLastBackupAt();

  Future<void> setLastBackupAt(DateTime value);
}
