import '../../../../../core/database/database_instance.dart';
import '../../../../game/data/models/game_model.dart';
import '../../../../game/domain/entities/game_status.dart';
import 'backlog_local_data_source.dart';

class BacklogLocalDataSourceImpl extends BacklogLocalDataSource {
  BacklogLocalDataSourceImpl({DatabaseManager? manager})
    : _manager = manager ?? DatabaseManager.instance;

  final DatabaseManager _manager;

  static final String _belum = GameStatus.belumMain.dbValue;

  @override
  Future<int> countBacklog() async {
    final db = await _manager.db;
    final rows = await db.rawQuery(
      'SELECT COUNT(*) AS c FROM games WHERE status = ?',
      [_belum],
    );
    return (rows.first['c'] as int?) ?? 0;
  }

  @override
  Future<GameModel?> randomPick({int? excludeId}) async {
    final db = await _manager.db;
    final rows = await db.rawQuery(
      '${DatabaseManager.gameSelect} WHERE g.status = ? AND g.id != ? '
      'GROUP BY g.id ORDER BY RANDOM() LIMIT 1',
      [_belum, excludeId ?? -1],
    );
    if (rows.isEmpty) return null;
    return GameModel.fromRow(rows.first);
  }

  @override
  Future<GameModel?> backlogGameById(int id) async {
    final db = await _manager.db;
    final rows = await db.rawQuery(
      '${DatabaseManager.gameSelect} WHERE g.status = ? AND g.id = ? GROUP BY g.id',
      [_belum, id],
    );
    if (rows.isEmpty) return null;
    return GameModel.fromRow(rows.first);
  }

  @override
  Future<List<GameModel>> oldestOnShelf({int limit = 10}) async {
    final db = await _manager.db;
    final rows = await db.rawQuery(
      '${DatabaseManager.gameSelect} WHERE g.status = ? GROUP BY g.id '
      'ORDER BY COALESCE(g.purchase_date, g.created_at) ASC, g.id ASC LIMIT ?',
      [_belum, limit],
    );
    return GameModel.fromRows(rows);
  }

  @override
  Future<void> startPlaying(int gameId) async {
    final db = await _manager.db;
    await db.update(
      'games',
      {'status': GameStatus.sedangMain.dbValue},
      where: 'id = ? AND status = ?',
      whereArgs: [gameId, _belum],
    );
    _manager.notifyChanged();
  }
}
