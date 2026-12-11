import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../../../core/database/database_instance.dart';
import '../../../../../core/settings/app_settings_service.dart';
import '../../../../../core/settings/app_settings_service_impl.dart';
import '../../../../../core/service/formatted_service.dart';
import '../../../../game/data/models/game_model.dart';
import '../../../../game/domain/entities/game_status.dart';
import '../../../../game/domain/entities/play_session_entity.dart';
import '../../models/profile_model.dart';
import 'profile_local_data_source.dart';

class ProfileLocalDataSourceImpl extends ProfileLocalDataSource {
  ProfileLocalDataSourceImpl({
    DatabaseManager? manager,
    AppSettingsService? settings,
  }) : _manager = manager ?? DatabaseManager.instance,
       _settings = settings ?? AppSettingsServiceImpl();

  final DatabaseManager _manager;
  final AppSettingsService _settings;

  @override
  Future<ProfileModel> getProfile({DateTime? now}) async {
    final db = await _manager.db;
    final today = now ?? DateTime.now();
    final weekStart = DateTime(
      today.year,
      today.month,
      today.day,
    ).subtract(const Duration(days: 6));

    final gameRows = await db.rawQuery(
      'SELECT COUNT(*) AS total, MIN(created_at) AS since, '
      'SUM(CASE WHEN status = ? THEN 1 ELSE 0 END) AS finished FROM games',
      [GameStatus.tamat.dbValue],
    );
    final g = gameRows.first;

    final minutesRows = await db.rawQuery(
      'SELECT COALESCE(SUM(duration_minutes), 0) AS m FROM play_sessions',
    );
    final weekRows = await db.rawQuery(
      'SELECT COALESCE(SUM(duration_minutes), 0) AS m FROM play_sessions '
      "WHERE date >= ? AND source != '${PlaySessionEntity.sourceSteam}'",
      [FormattedService.isoDate(weekStart)],
    );

    return ProfileModel(
      displayName: _settings.profileName,
      shelfSince: g['since'] == null
          ? null
          : DateTime.tryParse(g['since'] as String),
      totalMinutes: (minutesRows.first['m'] as int?) ?? 0,
      finishedCount: (g['finished'] as int?) ?? 0,
      totalGames: (g['total'] as int?) ?? 0,
      weeklyMinutes: (weekRows.first['m'] as int?) ?? 0,
      weeklyTargetHours: _settings.weeklyTargetHours,
      reminderEnabled: _settings.reminderEnabled,
      lastBackupAt: _settings.lastBackupAt,
      steamLinked: _settings.steamLinked,
    );
  }

  @override
  Future<void> setName(String name) => _settings.setProfileName(name);

  @override
  Future<void> setWeeklyTarget(int hours) =>
      _settings.setWeeklyTargetHours(hours);

  @override
  Future<void> setReminderEnabled(bool enabled) =>
      _settings.setReminderEnabled(enabled);

  static String csvCell(Object? value) {
    final text = value?.toString() ?? '';
    if (text.contains(',') || text.contains('"') || text.contains('\n')) {
      return '"${text.replaceAll('"', '""')}"';
    }
    return text;
  }

  static String buildCsv(List<GameModel> games) {
    final buffer = StringBuffer()
      ..writeln(
        'judul,platform,genre,status,progres_persen,jam_main,rating,ulasan,'
        'tanggal_beli,harga_beli,dibeli_saat_diskon,catatan',
      );
    for (final g in games) {
      buffer.writeln(
        [
          g.title,
          g.platform,
          g.genre,
          g.status.label,
          g.progress,
          (g.totalMinutes / 60).toStringAsFixed(1),
          g.rating,
          g.review,
          g.purchaseDate == null
              ? ''
              : FormattedService.isoDate(g.purchaseDate!),
          g.price,
          g.boughtOnSale ? 'ya' : 'tidak',
          g.note,
        ].map(csvCell).join(','),
      );
    }
    return buffer.toString();
  }

  @override
  Future<String> exportCsv() async {
    final db = await _manager.db;
    final rows = await db.rawQuery(
      '${DatabaseManager.gameSelect} GROUP BY g.id ORDER BY g.title COLLATE NOCASE ASC',
    );
    final csv = buildCsv(GameModel.fromRows(rows));
    final dir = await getTemporaryDirectory();
    final stamp = FormattedService.isoDate(DateTime.now()).replaceAll('-', '');
    final file = File(p.join(dir.path, 'ludivia_koleksi_$stamp.csv'));
    await file.writeAsString('﻿$csv', flush: true);
    return file.path;
  }
}
