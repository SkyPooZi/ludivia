import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../repositories/backup_repository.dart';

class SignOutBackup {
  final BackupRepository backupRepository;

  SignOutBackup({required this.backupRepository});

  Future<Either<NetworkException, Unit>> execute() async {
    return await backupRepository.signOut();
  }
}
