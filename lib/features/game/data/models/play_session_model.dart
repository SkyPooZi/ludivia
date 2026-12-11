import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/helper/json_converters.dart';
import '../../domain/entities/play_session_entity.dart';

part 'play_session_model.freezed.dart';

part 'play_session_model.g.dart';

@freezed
abstract class PlaySessionModel with _$PlaySessionModel {
  const PlaySessionModel._();

  const factory PlaySessionModel({
    int? id,
    @JsonKey(name: 'game_id') required int gameId,
    @DateOnlyConverter() required DateTime date,
    @JsonKey(name: 'duration_minutes') required int durationMinutes,
    String? note,
    @Default(PlaySessionEntity.sourceManual) String source,
  }) = _PlaySessionModel;

  factory PlaySessionModel.fromJson(Map<String, dynamic> json) =>
      _$PlaySessionModelFromJson(json);

  factory PlaySessionModel.fromRow(Map<String, Object?> row) =>
      PlaySessionModel.fromJson(Map<String, dynamic>.from(row));

  static List<PlaySessionModel> fromJsonList(List data) => data
      .map(
        (e) => PlaySessionModel.fromJson(Map<String, dynamic>.from(e as Map)),
      )
      .toList();

  static List<PlaySessionModel> fromRows(List<Map<String, Object?>> rows) =>
      rows.map(PlaySessionModel.fromRow).toList();

  PlaySessionEntity toEntity() => PlaySessionEntity(
    id: id,
    gameId: gameId,
    date: date,
    durationMinutes: durationMinutes,
    note: note,
    source: source,
  );

  factory PlaySessionModel.fromEntity(PlaySessionEntity e) {
    final note = e.note?.trim();
    return PlaySessionModel(
      id: e.id,
      gameId: e.gameId,
      date: e.date,
      durationMinutes: e.durationMinutes,
      note: (note == null || note.isEmpty) ? null : note,
      source: e.source,
    );
  }

  Map<String, Object?> toRow({bool includeId = false}) {
    final map = Map<String, Object?>.from(toJson());
    if (!includeId || id == null) map.remove('id');
    return map;
  }
}
