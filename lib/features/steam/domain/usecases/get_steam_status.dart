import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/steam_status_entity.dart';
import '../repositories/steam_repository.dart';

class GetSteamStatus {
  final SteamRepository steamRepository;

  GetSteamStatus({required this.steamRepository});

  Future<Either<NetworkException, SteamStatusEntity>> execute() async {
    return await steamRepository.getStatus();
  }
}
