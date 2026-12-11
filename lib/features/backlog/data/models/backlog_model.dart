import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../game/data/models/game_model.dart';
import '../../domain/entities/backlog_entity.dart';

part 'backlog_model.freezed.dart';

part 'backlog_model.g.dart';

@freezed
abstract class BacklogModel with _$BacklogModel {
  const BacklogModel._();

  const factory BacklogModel({
    @JsonKey(name: 'total_count') @Default(0) int totalCount,
    GameModel? pick,
    @Default(<GameModel>[]) List<GameModel> oldest,
  }) = _BacklogModel;

  factory BacklogModel.fromJson(Map<String, dynamic> json) =>
      _$BacklogModelFromJson(json);

  BacklogEntity toEntity() => BacklogEntity(
    totalCount: totalCount,
    pick: pick?.toEntity(),
    oldest: oldest.map((e) => e.toEntity()).toList(),
  );

  factory BacklogModel.fromEntity(BacklogEntity e) => BacklogModel(
    totalCount: e.totalCount,
    pick: e.pick == null ? null : GameModel.fromEntity(e.pick!),
    oldest: e.oldest.map(GameModel.fromEntity).toList(),
  );
}
