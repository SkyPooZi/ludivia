import 'package:equatable/equatable.dart';

class BackupResultEntity extends Equatable {
  const BackupResultEntity({
    required this.gameCount,
    required this.sessionCount,
    required this.at,
  });

  static final BackupResultEntity empty = BackupResultEntity(
    gameCount: 0,
    sessionCount: 0,
    at: DateTime.fromMillisecondsSinceEpoch(0),
  );

  final int gameCount;
  final int sessionCount;
  final DateTime at;

  BackupResultEntity copyWith({
    int? gameCount,
    int? sessionCount,
    DateTime? at,
  }) {
    return BackupResultEntity(
      gameCount: gameCount ?? this.gameCount,
      sessionCount: sessionCount ?? this.sessionCount,
      at: at ?? this.at,
    );
  }

  @override
  List<Object?> get props => [gameCount, sessionCount, at];
}
