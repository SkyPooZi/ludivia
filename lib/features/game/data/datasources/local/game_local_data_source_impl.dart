import '../../../../../core/database/database_instance.dart';
import '../../../domain/entities/game_status.dart';
import '../../models/game_model.dart';
import '../../models/play_session_model.dart';
import 'game_local_data_source.dart';

class GameLocalDataSourceImpl extends GameLocalDataSource {
  GameLocalDataSourceImpl({DatabaseManager? manager})
    : _manager = manager ?? DatabaseManager.instance;

  final DatabaseManager _manager;

  @override
  Future<GameModel?> getGame(int id) async {
    final db = await _manager.db;
    final rows = await db.rawQuery(
      '${DatabaseManager.gameSelect} WHERE g.id = ? GROUP BY g.id',
      [id],
    );
    if (rows.isEmpty) return null;
    return GameModel.fromRow(rows.first);
  }

  @override
  Future<int> insertGame(GameModel game) async {
    final db = await _manager.db;
    final id = await db.insert('games', game.toRow());
    _manager.notifyChanged();
    return id;
  }

  @override
  Future<void> updateGame(GameModel game) async {
    final db = await _manager.db;
    final values = game.toRow();
    values.remove('created_at');
    await db.update('games', values, where: 'id = ?', whereArgs: [game.id]);
    _manager.notifyChanged();
  }

  @override
  Future<void> deleteGame(int id) async {
    final db = await _manager.db;
    await db.delete('games', where: 'id = ?', whereArgs: [id]);
    _manager.notifyChanged();
  }

  @override
  Future<void> updateStatus(int id, GameStatus status) async {
    final db = await _manager.db;
    final values = <String, Object?>{'status': status.dbValue};
    if (status == GameStatus.tamat) values['progress'] = 100;
    await db.update('games', values, where: 'id = ?', whereArgs: [id]);
    _manager.notifyChanged();
  }

  @override
  Future<void> updateRating(int id, int? rating, String? review) async {
    final db = await _manager.db;
    await db.update(
      'games',
      {'rating': rating, 'review': review},
      where: 'id = ?',
      whereArgs: [id],
    );
    _manager.notifyChanged();
  }

  @override
  Future<List<PlaySessionModel>> getSessions(int gameId) async {
    final db = await _manager.db;
    final rows = await db.query(
      'play_sessions',
      where: 'game_id = ?',
      whereArgs: [gameId],
      orderBy: 'date DESC, id DESC',
    );
    return PlaySessionModel.fromRows(rows);
  }

  @override
  Future<void> insertSession(
    PlaySessionModel session, {
    required int progress,
    String? progressNote,
  }) async {
    final db = await _manager.db;
    await db.transaction((txn) async {
      await txn.insert('play_sessions', session.toRow());

      final current = await txn.query(
        'games',
        columns: ['status'],
        where: 'id = ?',
        whereArgs: [session.gameId],
      );
      final values = <String, Object?>{'progress': progress};
      if (progressNote != null && progressNote.isNotEmpty) {
        values['progress_note'] = progressNote;
      }
      if (current.isNotEmpty &&
          GameStatus.fromDb(current.first['status'] as String?) ==
              GameStatus.belumMain) {
        values['status'] = GameStatus.sedangMain.dbValue;
      }
      await txn.update(
        'games',
        values,
        where: 'id = ?',
        whereArgs: [session.gameId],
      );
    });
    _manager.notifyChanged();
  }

  @override
  Future<void> deleteSession(int sessionId) async {
    final db = await _manager.db;
    await db.delete('play_sessions', where: 'id = ?', whereArgs: [sessionId]);
    _manager.notifyChanged();
  }
}
