import '../../models/backup_snapshot_model.dart';
import '../../models/backup_user_model.dart';

abstract class BackupRemoteDataSource {
  BackupUserModel? get currentUser;

  Future<BackupUserModel> signIn(String email, String password);

  Future<BackupUserModel> register(String email, String password);

  Future<void> signOut();

  Future<void> upload(String uid, BackupSnapshotModel snapshot);

  Future<BackupSnapshotModel?> download(String uid);
}
