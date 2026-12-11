// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GameModel _$GameModelFromJson(Map<String, dynamic> json) => _GameModel(
  id: (json['id'] as num?)?.toInt(),
  title: json['title'] as String,
  platform: json['platform'] as String,
  genre: json['genre'] as String?,
  status: json['status'] == null
      ? GameStatus.belumMain
      : const GameStatusConverter().fromJson(json['status'] as String?),
  progress: (json['progress'] as num?)?.toInt() ?? 0,
  progressNote: json['progress_note'] as String?,
  rating: (json['rating'] as num?)?.toInt(),
  review: json['review'] as String?,
  note: json['note'] as String?,
  createdAt: DateTime.parse(json['created_at'] as String),
  purchaseDate: json['purchase_date'] == null
      ? null
      : DateTime.parse(json['purchase_date'] as String),
  price: (json['price'] as num?)?.toInt(),
  boughtOnSale: json['bought_on_sale'] == null
      ? false
      : const BoolIntConverter().fromJson(json['bought_on_sale']),
  coverPath: json['cover_path'] as String?,
  coverUrl: json['cover_url'] as String?,
  currentChapter: (json['current_chapter'] as num?)?.toInt(),
  totalChapters: (json['total_chapters'] as num?)?.toInt(),
  steamAppId: (json['steam_app_id'] as num?)?.toInt(),
  totalMinutes: (json['total_minutes'] as num?)?.toInt() ?? 0,
  lastPlayed: json['last_played'] == null
      ? null
      : DateTime.parse(json['last_played'] as String),
);

Map<String, dynamic> _$GameModelToJson(_GameModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'platform': instance.platform,
      'genre': instance.genre,
      'status': const GameStatusConverter().toJson(instance.status),
      'progress': instance.progress,
      'progress_note': instance.progressNote,
      'rating': instance.rating,
      'review': instance.review,
      'note': instance.note,
      'created_at': instance.createdAt.toIso8601String(),
      'purchase_date': instance.purchaseDate?.toIso8601String(),
      'price': instance.price,
      'bought_on_sale': const BoolIntConverter().toJson(instance.boughtOnSale),
      'cover_path': instance.coverPath,
      'cover_url': instance.coverUrl,
      'current_chapter': instance.currentChapter,
      'total_chapters': instance.totalChapters,
      'steam_app_id': instance.steamAppId,
      'total_minutes': instance.totalMinutes,
      'last_played': instance.lastPlayed?.toIso8601String(),
    };
