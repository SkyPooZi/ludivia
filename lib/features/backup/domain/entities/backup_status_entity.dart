import 'package:equatable/equatable.dart';

import 'backup_user_entity.dart';

class BackupStatusEntity extends Equatable {
  const BackupStatusEntity({
    required this.available,
    this.user,
    this.lastBackupAt,
  });

  static const BackupStatusEntity empty = BackupStatusEntity(available: false);

  final bool available;
  final BackupUserEntity? user;
  final DateTime? lastBackupAt;

  @override
  List<Object?> get props => [available, user, lastBackupAt];
}
