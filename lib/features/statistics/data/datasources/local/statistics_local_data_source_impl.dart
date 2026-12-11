import '../../../../../core/database/database_instance.dart';
import '../../../../../core/service/formatted_service.dart';
import '../../../../game/domain/entities/game_status.dart';
import '../../../../game/domain/entities/play_session_entity.dart';
import '../../../domain/entities/stats_range.dart';
import '../../models/stats_bucket_model.dart';
import '../../models/statistics_model.dart';
import '../../models/top_game_model.dart';
import 'statistics_local_data_source.dart';

class StatisticsLocalDataSourceImpl extends StatisticsLocalDataSource {
  StatisticsLocalDataSourceImpl({DatabaseManager? manager})
    : _manager = manager ?? DatabaseManager.instance;

  final DatabaseManager _manager;

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

  @override
  Future<StatisticsModel> getStatistics(
    StatsRange range, {
    DateTime? now,
  }) async {
    final db = await _manager.db;
    final today = _day(now ?? DateTime.now());

    late DateTime start;
    late DateTime prevStart;
    late DateTime prevEnd;
    switch (range) {
      case StatsRange.week:
        start = today.subtract(const Duration(days: 6));
        prevEnd = start.subtract(const Duration(days: 1));
        prevStart = prevEnd.subtract(const Duration(days: 6));
      case StatsRange.month:
        start = today.subtract(const Duration(days: 29));
        prevEnd = start.subtract(const Duration(days: 1));
        prevStart = prevEnd.subtract(const Duration(days: 29));
      case StatsRange.year:
        start = DateTime(today.year, 1, 1);
        prevStart = DateTime(today.year - 1, 1, 1);
        prevEnd = DateTime(today.year - 1, today.month, today.day);
    }

    const notSteam = "source != '${PlaySessionEntity.sourceSteam}'";

    final rows = await db.rawQuery(
      'SELECT date, SUM(duration_minutes) AS m FROM play_sessions '
      'WHERE date >= ? AND date <= ? AND $notSteam GROUP BY date',
      [FormattedService.isoDate(start), FormattedService.isoDate(today)],
    );
    final perDay = <String, int>{
      for (final r in rows) r['date'] as String: (r['m'] as int?) ?? 0,
    };

    final buckets = <StatsBucketModel>[];
    if (range == StatsRange.year) {
      for (var month = 1; month <= 12; month++) {
        final prefix = '${today.year}-${month.toString().padLeft(2, '0')}';
        var sum = 0;
        perDay.forEach((date, minutes) {
          if (date.startsWith(prefix)) sum += minutes;
        });
        buckets.add(
          StatsBucketModel(start: DateTime(today.year, month, 1), minutes: sum),
        );
      }
    } else {
      final days = range == StatsRange.week ? 7 : 30;
      for (var i = 0; i < days; i++) {
        final d = start.add(Duration(days: i));
        buckets.add(
          StatsBucketModel(
            start: d,
            minutes: perDay[FormattedService.isoDate(d)] ?? 0,
          ),
        );
      }
    }
    final total = buckets.fold<int>(0, (a, b) => a + b.minutes);

    final prevRows = await db.rawQuery(
      'SELECT COALESCE(SUM(duration_minutes), 0) AS m FROM play_sessions '
      'WHERE date >= ? AND date <= ? AND $notSteam',
      [FormattedService.isoDate(prevStart), FormattedService.isoDate(prevEnd)],
    );
    final previous = (prevRows.first['m'] as int?) ?? 0;

    final allRows = await db.rawQuery(
      'SELECT COALESCE(SUM(duration_minutes), 0) AS m FROM play_sessions',
    );
    final allTime = (allRows.first['m'] as int?) ?? 0;

    final statusRows = await db.rawQuery(
      'SELECT status, COUNT(*) AS c FROM games GROUP BY status',
    );
    final counts = <String, int>{};
    var totalGames = 0;
    for (final r in statusRows) {
      final c = (r['c'] as int?) ?? 0;
      counts[(r['status'] as String?) ?? GameStatus.belumMain.dbValue] = c;
      totalGames += c;
    }

    final topRows = await db.rawQuery(
      'SELECT g.id AS id, g.title AS title, SUM(s.duration_minutes) AS m '
      'FROM games g JOIN play_sessions s ON s.game_id = g.id '
      'GROUP BY g.id HAVING m > 0 ORDER BY m DESC, g.title COLLATE NOCASE ASC LIMIT 3',
    );
    final top = [
      for (final r in topRows)
        TopGameModel(
          gameId: r['id'] as int,
          title: r['title'] as String,
          minutes: (r['m'] as int?) ?? 0,
        ),
    ];

    final saleRows = await db.rawQuery(
      'SELECT COUNT(*) AS c FROM games WHERE bought_on_sale = 1 AND status = ?',
      [GameStatus.belumMain.dbValue],
    );
    final unplayedOnSale = (saleRows.first['c'] as int?) ?? 0;

    return StatisticsModel(
      range: range,
      totalMinutes: total,
      previousMinutes: previous,
      buckets: buckets,
      allTimeMinutes: allTime,
      countByStatus: counts,
      totalGames: totalGames,
      topGames: top,
      unplayedOnSale: unplayedOnSale,
    );
  }
}
