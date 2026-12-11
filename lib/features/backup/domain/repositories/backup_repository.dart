import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/backup_result_entity.dart';
import '../entities/backup_status_entity.dart';
import '../entities/backup_user_entity.dart';

abstract class BackupRepository {
  Future<Either<NetworkException, BackupStatusEntity>> getStatus();

  Future<Either<NetworkException, BackupUserEntity>> signIn(
    String email,
    String password,
  );

  Future<Either<NetworkException, BackupUserEntity>> register(
    String email,
    String password,
  );

  Future<Either<NetworkException, Unit>> signOut();

  Future<Either<NetworkException, BackupResultEntity>> backup();

  Future<Either<NetworkException, BackupResultEntity>> restore();
}
