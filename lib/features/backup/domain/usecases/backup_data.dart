import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/backup_result_entity.dart';
import '../repositories/backup_repository.dart';

class BackupData {
  final BackupRepository backupRepository;

  BackupData({required this.backupRepository});

  Future<Either<NetworkException, BackupResultEntity>> execute() async {
    return await backupRepository.backup();
  }
}
