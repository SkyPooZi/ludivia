import '../../models/steam_game_model.dart';

abstract class SteamRemoteDataSource {
  Future<String> resolveVanity({
    required String apiKey,
    required String vanity,
  });

  Future<List<SteamGameModel>> getOwnedGames({
    required String apiKey,
    required String steamId,
  });
}
