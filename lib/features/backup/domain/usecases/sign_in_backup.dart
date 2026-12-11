import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/backup_user_entity.dart';
import '../repositories/backup_repository.dart';

class SignInBackup {
  final BackupRepository backupRepository;

  SignInBackup({required this.backupRepository});

  Future<Either<NetworkException, BackupUserEntity>> execute({
    required String email,
    required String password,
  }) async {
    return await backupRepository.signIn(email, password);
  }
}
