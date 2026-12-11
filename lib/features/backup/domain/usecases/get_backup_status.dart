import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/backup_status_entity.dart';
import '../repositories/backup_repository.dart';

class GetBackupStatus {
  final BackupRepository backupRepository;

  GetBackupStatus({required this.backupRepository});

  Future<Either<NetworkException, BackupStatusEntity>> execute() async {
    return await backupRepository.getStatus();
  }
}
