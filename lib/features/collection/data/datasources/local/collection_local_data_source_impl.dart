import '../../../../../core/database/database_instance.dart';
import '../../../../game/data/models/game_model.dart';
import '../../../../game/domain/entities/game_status.dart';
import '../../../domain/entities/collection_query.dart';
import '../../../domain/entities/collection_sort.dart';
import '../../models/collection_summary_model.dart';
import 'collection_local_data_source.dart';

class CollectionLocalDataSourceImpl extends CollectionLocalDataSource {
  CollectionLocalDataSourceImpl({DatabaseManager? manager})
    : _manager = manager ?? DatabaseManager.instance;

  final DatabaseManager _manager;

  static String orderBy(CollectionSort sort) {
    switch (sort) {
      case CollectionSort.lastPlayed:
        return 'last_played IS NULL, last_played DESC, g.created_at DESC';
      case CollectionSort.title:
        return 'g.title COLLATE NOCASE ASC';
      case CollectionSort.rating:
        return 'g.rating IS NULL, g.rating DESC, g.title COLLATE NOCASE ASC';
      case CollectionSort.hours:
        return 'total_minutes DESC, g.title COLLATE NOCASE ASC';
      case CollectionSort.added:
        return 'g.created_at DESC, g.id DESC';
    }
  }

  static String _escapeLike(String value) => value
      .replaceAll(r'\', r'\\')
      .replaceAll('%', r'\%')
      .replaceAll('_', r'\_');

  @override
  Future<List<GameModel>> getGames(CollectionQuery query) async {
    final db = await _manager.db;
    final where = <String>[];
    final args = <Object?>[];

    if (query.status != null) {
      where.add('g.status = ?');
      args.add(query.status!.dbValue);
    }
    final search = query.search.trim();
    if (search.isNotEmpty) {
      final like = '%${_escapeLike(search)}%';
      where.add(
        "(g.title LIKE ? ESCAPE '\\' OR g.genre LIKE ? ESCAPE '\\' OR g.platform LIKE ? ESCAPE '\\')",
      );
      args.addAll([like, like, like]);
    }

    final sql =
        '${DatabaseManager.gameSelect} '
        '${where.isEmpty ? '' : 'WHERE ${where.join(' AND ')} '}'
        'GROUP BY g.id ORDER BY ${orderBy(query.sort)}';
    final rows = await db.rawQuery(sql, args);
    return GameModel.fromRows(rows);
  }

  @override
  Future<CollectionSummaryModel> getSummary() async {
    final db = await _manager.db;
    final statusRows = await db.rawQuery(
      'SELECT status, COUNT(*) AS c FROM games GROUP BY status',
    );
    final counts = <String, int>{};
    var total = 0;
    for (final row in statusRows) {
      final count = (row['c'] as int?) ?? 0;
      counts[(row['status'] as String?) ?? GameStatus.belumMain.dbValue] =
          count;
      total += count;
    }
    final minutesRows = await db.rawQuery(
      'SELECT COALESCE(SUM(duration_minutes), 0) AS m FROM play_sessions',
    );
    final minutes = (minutesRows.first['m'] as int?) ?? 0;
    return CollectionSummaryModel.fromJson({
      'total_games': total,
      'total_minutes': minutes,
      'count_by_status': counts,
    });
  }

  @override
  Future<GameModel?> getContinueGame() async {
    final db = await _manager.db;
    final rows = await db.rawQuery(
      "${DatabaseManager.gameSelect} WHERE g.status = ? GROUP BY g.id "
      "ORDER BY last_played IS NULL, last_played DESC, g.id DESC LIMIT 1",
      [GameStatus.sedangMain.dbValue],
    );
    if (rows.isEmpty) return null;
    return GameModel.fromRow(rows.first);
  }
}
