import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../repositories/steam_repository.dart';

class ClearSteamCredentials {
  final SteamRepository steamRepository;

  ClearSteamCredentials({required this.steamRepository});

  Future<Either<NetworkException, Unit>> execute() async {
    return await steamRepository.clearCredentials();
  }
}
