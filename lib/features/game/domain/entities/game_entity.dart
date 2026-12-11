import 'package:equatable/equatable.dart';

import 'game_status.dart';

const Object _unset = Object();

class GameEntity extends Equatable {
  const GameEntity({
    this.id,
    required this.title,
    required this.platform,
    this.genre,
    this.status = GameStatus.belumMain,
    this.progress = 0,
    this.progressNote,
    this.rating,
    this.review,
    this.note,
    required this.createdAt,
    this.purchaseDate,
    this.price,
    this.boughtOnSale = false,
    this.coverPath,
    this.coverUrl,
    this.currentChapter,
    this.totalChapters,
    this.steamAppId,
    this.totalMinutes = 0,
    this.lastPlayedAt,
  });

  static final GameEntity empty = GameEntity(
    title: '',
    platform: '',
    createdAt: DateTime.fromMillisecondsSinceEpoch(0),
  );

  final int? id;
  final String title;
  final String platform;
  final String? genre;
  final GameStatus status;
  final int progress;
  final String? progressNote;
  final int? rating;
  final String? review;
  final String? note;
  final DateTime createdAt;
  final DateTime? purchaseDate;
  final int? price;
  final bool boughtOnSale;
  final String? coverPath;
  final String? coverUrl;
  final int? currentChapter;
  final int? totalChapters;
  final int? steamAppId;

  final int totalMinutes;

  final DateTime? lastPlayedAt;

  bool get hasPlayed => totalMinutes > 0 || lastPlayedAt != null;

  int? get chaptersLeft {
    if (currentChapter == null || totalChapters == null) return null;
    final left = totalChapters! - currentChapter!;
    return left < 0 ? 0 : left;
  }

  GameEntity copyWith({
    Object? id = _unset,
    String? title,
    String? platform,
    Object? genre = _unset,
    GameStatus? status,
    int? progress,
    Object? progressNote = _unset,
    Object? rating = _unset,
    Object? review = _unset,
    Object? note = _unset,
    DateTime? createdAt,
    Object? purchaseDate = _unset,
    Object? price = _unset,
    bool? boughtOnSale,
    Object? coverPath = _unset,
    Object? coverUrl = _unset,
    Object? currentChapter = _unset,
    Object? totalChapters = _unset,
    Object? steamAppId = _unset,
    int? totalMinutes,
    Object? lastPlayedAt = _unset,
  }) {
    return GameEntity(
      id: id == _unset ? this.id : id as int?,
      title: title ?? this.title,
      platform: platform ?? this.platform,
      genre: genre == _unset ? this.genre : genre as String?,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      progressNote: progressNote == _unset
          ? this.progressNote
          : progressNote as String?,
      rating: rating == _unset ? this.rating : rating as int?,
      review: review == _unset ? this.review : review as String?,
      note: note == _unset ? this.note : note as String?,
      createdAt: createdAt ?? this.createdAt,
      purchaseDate: purchaseDate == _unset
          ? this.purchaseDate
          : purchaseDate as DateTime?,
      price: price == _unset ? this.price : price as int?,
      boughtOnSale: boughtOnSale ?? this.boughtOnSale,
      coverPath: coverPath == _unset ? this.coverPath : coverPath as String?,
      coverUrl: coverUrl == _unset ? this.coverUrl : coverUrl as String?,
      currentChapter: currentChapter == _unset
          ? this.currentChapter
          : currentChapter as int?,
      totalChapters: totalChapters == _unset
          ? this.totalChapters
          : totalChapters as int?,
      steamAppId: steamAppId == _unset ? this.steamAppId : steamAppId as int?,
      totalMinutes: totalMinutes ?? this.totalMinutes,
      lastPlayedAt: lastPlayedAt == _unset
          ? this.lastPlayedAt
          : lastPlayedAt as DateTime?,
    );
  }

  @override
  List<Object?> get props => [
    id,
    title,
    platform,
    genre,
    status,
    progress,
    progressNote,
    rating,
    review,
    note,
    createdAt,
    purchaseDate,
    price,
    boughtOnSale,
    coverPath,
    coverUrl,
    currentChapter,
    totalChapters,
    steamAppId,
    totalMinutes,
    lastPlayedAt,
  ];
}
