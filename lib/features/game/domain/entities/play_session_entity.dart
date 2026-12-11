import 'package:equatable/equatable.dart';

class PlaySessionEntity extends Equatable {
  const PlaySessionEntity({
    this.id,
    required this.gameId,
    required this.date,
    required this.durationMinutes,
    this.note,
    this.source = sourceManual,
  });

  static const String sourceManual = 'manual';
  static const String sourceSteam = 'steam';

  static final PlaySessionEntity empty = PlaySessionEntity(
    gameId: 0,
    date: DateTime.fromMillisecondsSinceEpoch(0),
    durationMinutes: 0,
  );

  final int? id;
  final int gameId;
  final DateTime date;
  final int durationMinutes;
  final String? note;
  final String source;

  PlaySessionEntity copyWith({
    int? id,
    int? gameId,
    DateTime? date,
    int? durationMinutes,
    String? note,
    String? source,
  }) {
    return PlaySessionEntity(
      id: id ?? this.id,
      gameId: gameId ?? this.gameId,
      date: date ?? this.date,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      note: note ?? this.note,
      source: source ?? this.source,
    );
  }

  @override
  List<Object?> get props => [id, gameId, date, durationMinutes, note, source];
}
