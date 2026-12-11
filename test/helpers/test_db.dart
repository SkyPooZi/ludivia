import 'package:ludivia/core/database/database_instance.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

bool _ffiReady = false;

DatabaseManager createTestManager() {
  if (!_ffiReady) {
    sqfliteFfiInit();
    _ffiReady = true;
  }
  return DatabaseManager.withOpener(
    () => databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(
        version: DatabaseManager.dbVersion,
        singleInstance: false,
        onConfigure: DatabaseManager.configure,
        onCreate: DatabaseManager.createSchema,
      ),
    ),
  );
}

Future<int> seedGame(
  DatabaseManager manager,
  String title, {
  String status = 'BELUM_MAIN',
  String platform = 'PC · Steam',
  String createdAt = '2026-01-01T10:00:00.000',
  int progress = 0,
  int? rating,
  int boughtOnSale = 0,
  int? steamAppId,
}) async {
  final db = await manager.db;
  return db.insert('games', {
    'title': title,
    'platform': platform,
    'status': status,
    'progress': progress,
    'rating': rating,
    'created_at': createdAt,
    'bought_on_sale': boughtOnSale,
    'steam_app_id': steamAppId,
  });
}

Future<int> seedSession(
  DatabaseManager manager,
  int gameId,
  String date,
  int minutes, {
  String source = 'manual',
}) async {
  final db = await manager.db;
  return db.insert('play_sessions', {
    'game_id': gameId,
    'date': date,
    'duration_minutes': minutes,
    'source': source,
  });
}
