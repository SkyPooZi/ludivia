import '../../models/steam_credentials_model.dart';
import '../../models/steam_game_model.dart';
import '../../models/steam_import_result_model.dart';

abstract class SteamLocalDataSource {
  SteamCredentialsModel? getCredentials();

  DateTime? getLastImportAt();

  Future<void> saveCredentials(SteamCredentialsModel credentials);

  Future<void> clearCredentials();

  Future<void> setLastImportAt(DateTime value);

  Future<SteamImportResultModel> upsertGames(
    List<SteamGameModel> games, {
    DateTime? now,
  });
}
