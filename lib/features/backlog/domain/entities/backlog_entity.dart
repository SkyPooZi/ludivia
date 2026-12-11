import 'package:equatable/equatable.dart';

import '../../../game/domain/entities/game_entity.dart';

class BacklogEntity extends Equatable {
  const BacklogEntity({
    required this.totalCount,
    this.pick,
    this.oldest = const [],
  });

  static const BacklogEntity empty = BacklogEntity(totalCount: 0);

  final int totalCount;

  final GameEntity? pick;

  final List<GameEntity> oldest;

  BacklogEntity copyWith({
    int? totalCount,
    GameEntity? pick,
    List<GameEntity>? oldest,
  }) {
    return BacklogEntity(
      totalCount: totalCount ?? this.totalCount,
      pick: pick ?? this.pick,
      oldest: oldest ?? this.oldest,
    );
  }

  @override
  List<Object?> get props => [totalCount, pick, oldest];
}
