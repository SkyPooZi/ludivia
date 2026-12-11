import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/profile_entity.dart';

part 'profile_model.freezed.dart';

part 'profile_model.g.dart';

@freezed
abstract class ProfileModel with _$ProfileModel {
  const ProfileModel._();

  const factory ProfileModel({
    @JsonKey(name: 'display_name') @Default('Pemain') String displayName,
    @JsonKey(name: 'shelf_since') DateTime? shelfSince,
    @JsonKey(name: 'total_minutes') @Default(0) int totalMinutes,
    @JsonKey(name: 'finished_count') @Default(0) int finishedCount,
    @JsonKey(name: 'total_games') @Default(0) int totalGames,
    @JsonKey(name: 'weekly_minutes') @Default(0) int weeklyMinutes,
    @JsonKey(name: 'weekly_target_hours') @Default(10) int weeklyTargetHours,
    @JsonKey(name: 'reminder_enabled') @Default(false) bool reminderEnabled,
    @JsonKey(name: 'last_backup_at') DateTime? lastBackupAt,
    @JsonKey(name: 'steam_linked') @Default(false) bool steamLinked,
  }) = _ProfileModel;

  factory ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileModelFromJson(json);

  ProfileEntity toEntity() => ProfileEntity(
    displayName: displayName,
    shelfSince: shelfSince,
    totalMinutes: totalMinutes,
    finishedCount: finishedCount,
    totalGames: totalGames,
    weeklyMinutes: weeklyMinutes,
    weeklyTargetHours: weeklyTargetHours,
    reminderEnabled: reminderEnabled,
    lastBackupAt: lastBackupAt,
    steamLinked: steamLinked,
  );

  factory ProfileModel.fromEntity(ProfileEntity e) => ProfileModel(
    displayName: e.displayName,
    shelfSince: e.shelfSince,
    totalMinutes: e.totalMinutes,
    finishedCount: e.finishedCount,
    totalGames: e.totalGames,
    weeklyMinutes: e.weeklyMinutes,
    weeklyTargetHours: e.weeklyTargetHours,
    reminderEnabled: e.reminderEnabled,
    lastBackupAt: e.lastBackupAt,
    steamLinked: e.steamLinked,
  );
}
