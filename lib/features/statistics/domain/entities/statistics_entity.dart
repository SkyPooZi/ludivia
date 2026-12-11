import 'package:equatable/equatable.dart';

import '../../../game/domain/entities/game_status.dart';
import 'stats_range.dart';

class StatsBucket extends Equatable {
  const StatsBucket({required this.start, required this.minutes});

  final DateTime start;
  final int minutes;

  @override
  List<Object?> get props => [start, minutes];
}

class TopGameEntity extends Equatable {
  const TopGameEntity({
    required this.gameId,
    required this.title,
    required this.minutes,
  });

  final int gameId;
  final String title;
  final int minutes;

  @override
  List<Object?> get props => [gameId, title, minutes];
}

class StatisticsEntity extends Equatable {
  const StatisticsEntity({
    required this.range,
    required this.totalMinutes,
    required this.previousMinutes,
    required this.buckets,
    required this.allTimeMinutes,
    required this.countByStatus,
    required this.totalGames,
    required this.topGames,
    required this.unplayedOnSale,
  });

  final StatsRange range;

  final int totalMinutes;
  final int previousMinutes;
  final List<StatsBucket> buckets;

  final int allTimeMinutes;
  final Map<GameStatus, int> countByStatus;
  final int totalGames;
  final List<TopGameEntity> topGames;

  final int unplayedOnSale;

  int countOf(GameStatus s) => countByStatus[s] ?? 0;

  int get maxBucketMinutes =>
      buckets.fold(0, (m, b) => b.minutes > m ? b.minutes : m);

  @override
  List<Object?> get props => [
    range,
    totalMinutes,
    previousMinutes,
    buckets,
    allTimeMinutes,
    countByStatus,
    totalGames,
    topGames,
    unplayedOnSale,
  ];
}
