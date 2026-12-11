import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../game/data/models/game_model.dart';
import '../../../game/data/models/play_session_model.dart';

part 'backup_snapshot_model.freezed.dart';

@freezed
abstract class BackupSnapshotModel with _$BackupSnapshotModel {
  const BackupSnapshotModel._();

  const factory BackupSnapshotModel({
    @Default(<GameModel>[]) List<GameModel> games,
    @Default(<PlaySessionModel>[]) List<PlaySessionModel> sessions,
  }) = _BackupSnapshotModel;

  factory BackupSnapshotModel.fromDocuments({
    required List<Map<String, Object?>> games,
    required List<Map<String, Object?>> sessions,
  }) => BackupSnapshotModel(
    games: GameModel.fromRows(games),
    sessions: PlaySessionModel.fromRows(sessions),
  );

  List<Map<String, Object?>> gameDocuments() => [
    for (final g in games) g.toRow(includeId: true)..remove('cover_path'),
  ];

  List<Map<String, Object?>> sessionDocuments() => [
    for (final s in sessions) s.toRow(includeId: true),
  ];
}
