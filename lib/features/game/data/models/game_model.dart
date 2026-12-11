import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../core/helper/json_converters.dart';
import '../../domain/entities/game_entity.dart';
import '../../domain/entities/game_status.dart';
import 'game_status_converter.dart';

part 'game_model.freezed.dart';

part 'game_model.g.dart';

@freezed
abstract class GameModel with _$GameModel {
  const GameModel._();

  const factory GameModel({
    int? id,
    required String title,
    required String platform,
    String? genre,
    @GameStatusConverter() @Default(GameStatus.belumMain) GameStatus status,
    @Default(0) int progress,
    @JsonKey(name: 'progress_note') String? progressNote,
    int? rating,
    String? review,
    String? note,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'purchase_date') DateTime? purchaseDate,
    int? price,
    @JsonKey(name: 'bought_on_sale')
    @BoolIntConverter()
    @Default(false)
    bool boughtOnSale,
    @JsonKey(name: 'cover_path') String? coverPath,
    @JsonKey(name: 'cover_url') String? coverUrl,
    @JsonKey(name: 'current_chapter') int? currentChapter,
    @JsonKey(name: 'total_chapters') int? totalChapters,
    @JsonKey(name: 'steam_app_id') int? steamAppId,

    @JsonKey(name: 'total_minutes') @Default(0) int totalMinutes,

    @JsonKey(name: 'last_played') DateTime? lastPlayed,
  }) = _GameModel;

  factory GameModel.fromJson(Map<String, dynamic> json) =>
      _$GameModelFromJson(json);

  factory GameModel.fromRow(Map<String, Object?> row) =>
      GameModel.fromJson(Map<String, dynamic>.from(row));

  static List<GameModel> fromJsonList(List data) => data
      .map((e) => GameModel.fromJson(Map<String, dynamic>.from(e as Map)))
      .toList();

  static List<GameModel> fromRows(List<Map<String, Object?>> rows) =>
      rows.map(GameModel.fromRow).toList();

  GameEntity toEntity() => GameEntity(
    id: id,
    title: title,
    platform: platform,
    genre: genre,
    status: status,
    progress: progress,
    progressNote: progressNote,
    rating: rating,
    review: review,
    note: note,
    createdAt: createdAt,
    purchaseDate: purchaseDate,
    price: price,
    boughtOnSale: boughtOnSale,
    coverPath: coverPath,
    coverUrl: coverUrl,
    currentChapter: currentChapter,
    totalChapters: totalChapters,
    steamAppId: steamAppId,
    totalMinutes: totalMinutes,
    lastPlayedAt: lastPlayed,
  );

  factory GameModel.fromEntity(GameEntity e) => GameModel(
    id: e.id,
    title: e.title.trim(),
    platform: e.platform,
    genre: _nullIfEmpty(e.genre),
    status: e.status,
    progress: e.progress,
    progressNote: _nullIfEmpty(e.progressNote),
    rating: e.rating,
    review: _nullIfEmpty(e.review),
    note: _nullIfEmpty(e.note),
    createdAt: e.createdAt,
    purchaseDate: e.purchaseDate,
    price: e.price,
    boughtOnSale: e.boughtOnSale,
    coverPath: e.coverPath,
    coverUrl: e.coverUrl,
    currentChapter: e.currentChapter,
    totalChapters: e.totalChapters,
    steamAppId: e.steamAppId,
    totalMinutes: e.totalMinutes,
    lastPlayed: e.lastPlayedAt,
  );

  Map<String, Object?> toRow({bool includeId = false}) {
    final map = Map<String, Object?>.from(toJson());
    map.remove('total_minutes');
    map.remove('last_played');
    if (!includeId || id == null) map.remove('id');
    return map;
  }

  static String? _nullIfEmpty(String? v) {
    if (v == null) return null;
    final t = v.trim();
    return t.isEmpty ? null : t;
  }
}
