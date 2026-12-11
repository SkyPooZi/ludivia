import 'package:sqflite/sqflite.dart';

import '../../../../../core/database/database_instance.dart';
import '../../../../../core/network/api_end_point.dart';
import '../../../../../core/settings/app_settings_service.dart';
import '../../../../../core/settings/app_settings_service_impl.dart';
import '../../../../../core/service/formatted_service.dart';
import '../../../../game/domain/entities/game_status.dart';
import '../../../../game/domain/entities/play_session_entity.dart';
import '../../models/steam_credentials_model.dart';
import '../../models/steam_game_model.dart';
import '../../models/steam_import_result_model.dart';
import 'steam_local_data_source.dart';

class SteamLocalDataSourceImpl extends SteamLocalDataSource {
  SteamLocalDataSourceImpl({
    DatabaseManager? manager,
    AppSettingsService? settings,
  }) : _manager = manager ?? DatabaseManager.instance,
       _settings = settings ?? AppSettingsServiceImpl();

  final DatabaseManager _manager;
  final AppSettingsService _settings;

  static const String steamPlatform = 'PC · Steam';

  @override
  SteamCredentialsModel? getCredentials() {
    if (!_settings.steamLinked) return null;
    return SteamCredentialsModel(
      steamId: _settings.steamId!,
      apiKey: _settings.steamApiKey!,
    );
  }

  @override
  DateTime? getLastImportAt() => _settings.steamLastImportAt;

  @override
  Future<void> saveCredentials(SteamCredentialsModel credentials) => _settings
      .saveSteam(steamId: credentials.steamId, apiKey: credentials.apiKey);

  @override
  Future<void> clearCredentials() => _settings.clearSteam();

  @override
  Future<void> setLastImportAt(DateTime value) =>
      _settings.setSteamLastImportAt(value);

  @override
  Future<SteamImportResultModel> upsertGames(
    List<SteamGameModel> games, {
    DateTime? now,
  }) async {
    final db = await _manager.db;
    final stamp = now ?? DateTime.now();
    var added = 0, updated = 0, linked = 0;

    await db.transaction((txn) async {
      for (final game in games) {
        final byApp = await txn.query(
          'games',
          columns: ['id', 'status'],
          where: 'steam_app_id = ?',
          whereArgs: [game.appId],
          limit: 1,
        );

        int gameId;
        if (byApp.isNotEmpty) {
          gameId = byApp.first['id'] as int;
          await _promoteIfPlayed(
            txn,
            gameId,
            byApp.first['status'] as String,
            game,
          );
          updated++;
        } else {
          final byTitle = await txn.query(
            'games',
            columns: ['id', 'status', 'cover_url'],
            where: 'title = ? COLLATE NOCASE AND steam_app_id IS NULL',
            whereArgs: [game.name],
            limit: 1,
          );
          if (byTitle.isNotEmpty) {
            gameId = byTitle.first['id'] as int;
            await txn.update(
              'games',
              {
                'steam_app_id': game.appId,
                if (byTitle.first['cover_url'] == null)
                  'cover_url': ApiEndPoint.steamCover(game.appId),
              },
              where: 'id = ?',
              whereArgs: [gameId],
            );
            await _promoteIfPlayed(
              txn,
              gameId,
              byTitle.first['status'] as String,
              game,
            );
            linked++;
          } else {
            gameId = await txn.insert('games', {
              'title': game.name,
              'platform': steamPlatform,
              'status': game.playtimeForever > 0
                  ? GameStatus.sedangMain.dbValue
                  : GameStatus.belumMain.dbValue,
              'progress': 0,
              'created_at': stamp.toIso8601String(),
              'bought_on_sale': 0,
              'cover_url': ApiEndPoint.steamCover(game.appId),
              'steam_app_id': game.appId,
            });
            added++;
          }
        }
        await _syncSteamSession(txn, gameId, game, stamp);
      }
    });

    _manager.notifyChanged();
    return SteamImportResultModel(
      added: added,
      updated: updated,
      linked: linked,
      importedAt: stamp,
    );
  }

  Future<void> _promoteIfPlayed(
    DatabaseExecutor txn,
    int gameId,
    String status,
    SteamGameModel game,
  ) async {
    if (game.playtimeForever > 0 && status == GameStatus.belumMain.dbValue) {
      await txn.update(
        'games',
        {'status': GameStatus.sedangMain.dbValue},
        where: 'id = ?',
        whereArgs: [gameId],
      );
    }
  }

  Future<void> _syncSteamSession(
    DatabaseExecutor txn,
    int gameId,
    SteamGameModel game,
    DateTime stamp,
  ) async {
    final existing = await txn.query(
      'play_sessions',
      columns: ['id'],
      where: 'game_id = ? AND source = ?',
      whereArgs: [gameId, PlaySessionEntity.sourceSteam],
      limit: 1,
    );
    if (game.playtimeForever <= 0) {
      if (existing.isNotEmpty) {
        await txn.delete(
          'play_sessions',
          where: 'id = ?',
          whereArgs: [existing.first['id']],
        );
      }
      return;
    }
    final values = {
      'date': FormattedService.isoDate(game.lastPlayedAt ?? stamp),
      'duration_minutes': game.playtimeForever,
      'note': 'Diimpor dari Steam',
    };
    if (existing.isEmpty) {
      await txn.insert('play_sessions', {
        'game_id': gameId,
        'source': PlaySessionEntity.sourceSteam,
        ...values,
      });
    } else {
      await txn.update(
        'play_sessions',
        values,
        where: 'id = ?',
        whereArgs: [existing.first['id']],
      );
    }
  }
}
