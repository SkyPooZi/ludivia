import 'package:equatable/equatable.dart';

import '../../../game/domain/entities/game_status.dart';

class CollectionSummaryEntity extends Equatable {
  const CollectionSummaryEntity({
    required this.totalGames,
    required this.totalMinutes,
    required this.countByStatus,
  });

  static const CollectionSummaryEntity empty = CollectionSummaryEntity(
    totalGames: 0,
    totalMinutes: 0,
    countByStatus: {},
  );

  final int totalGames;
  final int totalMinutes;
  final Map<GameStatus, int> countByStatus;

  int countOf(GameStatus status) => countByStatus[status] ?? 0;

  @override
  List<Object?> get props => [totalGames, totalMinutes, countByStatus];
}
