import 'dart:async';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

typedef DatabaseOpener = Future<Database> Function();

class DatabaseManager {
  DatabaseManager._private() : _opener = null;

  DatabaseManager.withOpener(DatabaseOpener opener) : _opener = opener;

  static final DatabaseManager instance = DatabaseManager._private();

  static const String gameSelect = '''
    SELECT g.*,
           COALESCE(SUM(s.duration_minutes), 0) AS total_minutes,
           MAX(s.date) AS last_played
    FROM games g
    LEFT JOIN play_sessions s ON s.game_id = g.id
  ''';

  static const String dbName = 'ludivia.db';
  static const int dbVersion = 1;

  final DatabaseOpener? _opener;
  Database? _db;
  Future<Database>? _opening;

  final StreamController<void> _changes = StreamController<void>.broadcast();

  Stream<void> get changes => _changes.stream;

  void notifyChanged() {
    if (!_changes.isClosed) _changes.add(null);
  }

  Future<Database> get db async {
    if (_db != null) return _db!;
    _opening ??= _open();
    _db = await _opening;
    return _db!;
  }

  Future<Database> _open() async {
    if (_opener != null) return _opener();
    final dir = await getDatabasesPath();
    final path = join(dir, dbName);
    return openDatabase(
      path,
      version: dbVersion,
      onConfigure: configure,
      onCreate: createSchema,
    );
  }

  static Future<void> configure(Database database) async {
    await database.execute('PRAGMA foreign_keys = ON');
  }

  static Future<void> createSchema(Database database, int version) async {
    await database.execute('''
      CREATE TABLE games (
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        title TEXT NOT NULL,
        platform TEXT NOT NULL,
        genre TEXT,
        status TEXT NOT NULL DEFAULT 'BELUM_MAIN',
        progress INTEGER NOT NULL DEFAULT 0,
        progress_note TEXT,
        rating INTEGER,
        review TEXT,
        note TEXT,
        created_at TEXT NOT NULL,
        purchase_date TEXT,
        price INTEGER,
        bought_on_sale INTEGER NOT NULL DEFAULT 0,
        cover_path TEXT,
        cover_url TEXT,
        current_chapter INTEGER,
        total_chapters INTEGER,
        steam_app_id INTEGER UNIQUE
      )
    ''');
    await database.execute('''
      CREATE TABLE play_sessions (
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        game_id INTEGER NOT NULL,
        date TEXT NOT NULL,
        duration_minutes INTEGER NOT NULL,
        note TEXT,
        source TEXT NOT NULL DEFAULT 'manual',
        FOREIGN KEY (game_id) REFERENCES games(id) ON DELETE CASCADE
      )
    ''');
    await database.execute(
      'CREATE INDEX idx_sessions_game ON play_sessions(game_id)',
    );
    await database.execute(
      'CREATE INDEX idx_sessions_date ON play_sessions(date)',
    );
    await database.execute('CREATE INDEX idx_games_status ON games(status)');
  }

  Future<void> closeDB() async {
    await _db?.close();
    _db = null;
    _opening = null;
  }
}
