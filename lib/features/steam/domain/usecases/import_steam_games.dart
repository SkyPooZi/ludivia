import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/steam_import_result_entity.dart';
import '../repositories/steam_repository.dart';

class ImportSteamGames {
  final SteamRepository steamRepository;

  ImportSteamGames({required this.steamRepository});

  Future<Either<NetworkException, SteamImportResultEntity>> execute() async {
    return await steamRepository.importGames();
  }
}
