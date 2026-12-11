import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  const ProfileEntity({
    required this.displayName,
    this.shelfSince,
    required this.totalMinutes,
    required this.finishedCount,
    required this.totalGames,
    required this.weeklyMinutes,
    required this.weeklyTargetHours,
    required this.reminderEnabled,
    this.lastBackupAt,
    required this.steamLinked,
  });

  static const ProfileEntity empty = ProfileEntity(
    displayName: 'Pemain',
    totalMinutes: 0,
    finishedCount: 0,
    totalGames: 0,
    weeklyMinutes: 0,
    weeklyTargetHours: 10,
    reminderEnabled: false,
    steamLinked: false,
  );

  final String displayName;

  final DateTime? shelfSince;
  final int totalMinutes;
  final int finishedCount;
  final int totalGames;

  final int weeklyMinutes;
  final int weeklyTargetHours;
  final bool reminderEnabled;
  final DateTime? lastBackupAt;
  final bool steamLinked;

  int get completionPercent =>
      totalGames == 0 ? 0 : ((finishedCount / totalGames) * 100).round();

  double get weeklyProgress {
    final target = weeklyTargetHours * 60;
    if (target <= 0) return 0;
    return (weeklyMinutes / target).clamp(0, 1).toDouble();
  }

  String get initials {
    final words = displayName
        .trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    if (words.isEmpty) return '?';
    if (words.length == 1) {
      final w = words.first;
      return (w.length <= 2 ? w : w.substring(0, 2)).toUpperCase();
    }
    return (words.first[0] + words[1][0]).toUpperCase();
  }

  ProfileEntity copyWith({
    String? displayName,
    DateTime? shelfSince,
    int? totalMinutes,
    int? finishedCount,
    int? totalGames,
    int? weeklyMinutes,
    int? weeklyTargetHours,
    bool? reminderEnabled,
    DateTime? lastBackupAt,
    bool? steamLinked,
  }) {
    return ProfileEntity(
      displayName: displayName ?? this.displayName,
      shelfSince: shelfSince ?? this.shelfSince,
      totalMinutes: totalMinutes ?? this.totalMinutes,
      finishedCount: finishedCount ?? this.finishedCount,
      totalGames: totalGames ?? this.totalGames,
      weeklyMinutes: weeklyMinutes ?? this.weeklyMinutes,
      weeklyTargetHours: weeklyTargetHours ?? this.weeklyTargetHours,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      lastBackupAt: lastBackupAt ?? this.lastBackupAt,
      steamLinked: steamLinked ?? this.steamLinked,
    );
  }

  @override
  List<Object?> get props => [
    displayName,
    shelfSince,
    totalMinutes,
    finishedCount,
    totalGames,
    weeklyMinutes,
    weeklyTargetHours,
    reminderEnabled,
    lastBackupAt,
    steamLinked,
  ];
}
