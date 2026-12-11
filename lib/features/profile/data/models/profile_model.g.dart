// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProfileModel _$ProfileModelFromJson(Map<String, dynamic> json) =>
    _ProfileModel(
      displayName: json['display_name'] as String? ?? 'Pemain',
      shelfSince: json['shelf_since'] == null
          ? null
          : DateTime.parse(json['shelf_since'] as String),
      totalMinutes: (json['total_minutes'] as num?)?.toInt() ?? 0,
      finishedCount: (json['finished_count'] as num?)?.toInt() ?? 0,
      totalGames: (json['total_games'] as num?)?.toInt() ?? 0,
      weeklyMinutes: (json['weekly_minutes'] as num?)?.toInt() ?? 0,
      weeklyTargetHours: (json['weekly_target_hours'] as num?)?.toInt() ?? 10,
      reminderEnabled: json['reminder_enabled'] as bool? ?? false,
      lastBackupAt: json['last_backup_at'] == null
          ? null
          : DateTime.parse(json['last_backup_at'] as String),
      steamLinked: json['steam_linked'] as bool? ?? false,
    );

Map<String, dynamic> _$ProfileModelToJson(_ProfileModel instance) =>
    <String, dynamic>{
      'display_name': instance.displayName,
      'shelf_since': instance.shelfSince?.toIso8601String(),
      'total_minutes': instance.totalMinutes,
      'finished_count': instance.finishedCount,
      'total_games': instance.totalGames,
      'weekly_minutes': instance.weeklyMinutes,
      'weekly_target_hours': instance.weeklyTargetHours,
      'reminder_enabled': instance.reminderEnabled,
      'last_backup_at': instance.lastBackupAt?.toIso8601String(),
      'steam_linked': instance.steamLinked,
    };
