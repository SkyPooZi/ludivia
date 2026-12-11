import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/backup_result_entity.dart';

part 'backup_result_model.freezed.dart';

part 'backup_result_model.g.dart';

@freezed
abstract class BackupResultModel with _$BackupResultModel {
  const BackupResultModel._();

  const factory BackupResultModel({
    @JsonKey(name: 'game_count') @Default(0) int gameCount,
    @JsonKey(name: 'session_count') @Default(0) int sessionCount,
    required DateTime at,
  }) = _BackupResultModel;

  factory BackupResultModel.fromJson(Map<String, dynamic> json) =>
      _$BackupResultModelFromJson(json);

  BackupResultEntity toEntity() => BackupResultEntity(
    gameCount: gameCount,
    sessionCount: sessionCount,
    at: at,
  );

  factory BackupResultModel.fromEntity(BackupResultEntity e) =>
      BackupResultModel(
        gameCount: e.gameCount,
        sessionCount: e.sessionCount,
        at: e.at,
      );
}
