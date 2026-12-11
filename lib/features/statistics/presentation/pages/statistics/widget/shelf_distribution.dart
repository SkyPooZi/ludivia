import 'package:flutter/material.dart';

import '../../../../../../core/styles/colors/colors.dart';
import '../../../../../../core/styles/typography/text_styles.dart';
import '../../../../../game/domain/entities/game_status.dart';
import '../../../../../../common/common_status_badge.dart';
import '../../../../domain/entities/statistics_entity.dart';

class ShelfDistribution extends StatelessWidget {
  const ShelfDistribution({super.key, required this.stats});

  final StatisticsEntity stats;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = Theme.of(context).extension<AppColors>()!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Color segmentColor(GameStatus s) {
      if (s == GameStatus.belumMain && !isDark) return const Color(0xFFB9B9AE);
      return StatusColors.fill(s);
    }

    final hasData = stats.totalGames > 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 18,
          child: hasData
              ? Row(
                  children: [
                    for (final s in GameStatus.values)
                      if (stats.countOf(s) > 0)
                        Expanded(
                          flex: stats.countOf(s),
                          child: Container(
                            margin: const EdgeInsets.only(right: 2),
                            color: segmentColor(s),
                          ),
                        ),
                  ],
                )
              : Container(color: colors.cardAlt),
        ),
        const SizedBox(height: 14),
        LayoutBuilder(
          builder: (context, constraints) {
            final itemWidth = (constraints.maxWidth - 8) / 2;
            return Wrap(
              spacing: 8,
              runSpacing: 10,
              children: [
                for (final s in GameStatus.values)
                  SizedBox(
                    width: itemWidth,
                    child: Row(
                      children: [
                        Container(
                          width: 14,
                          height: 14,
                          color: segmentColor(s),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            s.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: tsBodyRegular(cs.onSurface, 13),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${stats.countOf(s)}',
                          style: tsBodySemiBold(cs.onSurface, 13),
                        ),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}
