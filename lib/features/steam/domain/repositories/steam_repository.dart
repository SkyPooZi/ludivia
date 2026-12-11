import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/steam_credentials_entity.dart';
import '../entities/steam_import_result_entity.dart';
import '../entities/steam_status_entity.dart';

abstract class SteamRepository {
  Future<Either<NetworkException, SteamStatusEntity>> getStatus();

  Future<Either<NetworkException, Unit>> saveCredentials(
    SteamCredentialsEntity credentials,
  );

  Future<Either<NetworkException, Unit>> clearCredentials();

  Future<Either<NetworkException, SteamImportResultEntity>> importGames();
}
