import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ludivia/core/styles/themes/theme.dart';
import 'package:ludivia/features/backlog/presentation/pages/backlog/shimmer/backlog_shimmer.dart';
import 'package:ludivia/features/backup/presentation/pages/backup/shimmer/backup_shimmer.dart';
import 'package:ludivia/features/collection/presentation/pages/collection/shimmer/collection_shimmer.dart';
import 'package:ludivia/features/game/presentation/pages/game_detail/shimmer/game_detail_shimmer.dart';
import 'package:ludivia/features/game/presentation/pages/game_form/shimmer/game_form_shimmer.dart';
import 'package:ludivia/features/profile/presentation/pages/profile/shimmer/profile_shimmer.dart';
import 'package:ludivia/features/statistics/presentation/pages/statistics/shimmer/statistics_shimmer.dart';
import 'package:ludivia/features/steam/presentation/pages/steam/shimmer/steam_shimmer.dart';

void main() {
  final shimmers = <String, Widget>{
    'collection': const CollectionShimmer(),
    'backlog': const BacklogShimmer(),
    'statistics': const StatisticsShimmer(),
    'profile': const ProfileShimmer(),
    'game detail': const GameDetailShimmer(),
    'game form': const GameFormShimmer(),
    'steam': const SteamShimmer(),
    'backup': const BackupShimmer(),
  };

  for (final size in const [Size(320, 640), Size(360, 800), Size(412, 915)]) {
    for (final entry in shimmers.entries) {
      testWidgets('shimmer ${entry.key} @${size.width.toInt()}', (
        tester,
      ) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          MaterialApp(
            theme: Themes.darkTheme,
            home: Scaffold(body: entry.value),
          ),
        );
        await tester.pump(const Duration(milliseconds: 600));
        expect(tester.takeException(), isNull);
      });
    }
  }
}
