import 'package:dartz/dartz.dart';

import '../../../../core/exception/network_exception.dart';
import '../entities/steam_credentials_entity.dart';
import '../repositories/steam_repository.dart';

class SaveSteamCredentials {
  final SteamRepository steamRepository;

  SaveSteamCredentials({required this.steamRepository});

  Future<Either<NetworkException, Unit>> execute({
    required String steamId,
    required String apiKey,
  }) async {
    final id = steamId.trim();
    final key = apiKey.trim();
    if (id.isEmpty) {
      return Left(
        NetworkException(message: 'SteamID64 atau vanity URL wajib diisi'),
      );
    }
    if (!RegExp(r'^[A-Za-z0-9]{32}$').hasMatch(key)) {
      return Left(
        NetworkException(
          message: 'API key Steam berisi 32 karakter huruf/angka',
        ),
      );
    }
    return await steamRepository.saveCredentials(
      SteamCredentialsEntity(steamId: id, apiKey: key),
    );
  }
}
