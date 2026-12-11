import 'package:flutter/material.dart';

import '../../../../../../common/common_parallelogram_border.dart';
import '../../../../../../common/common_star_rating.dart';
import '../../../../../../core/service/formatted_service.dart';
import '../../../../../../core/styles/colors/colors.dart';
import '../../../../../../core/styles/typography/text_styles.dart';
import '../../../../../game/domain/entities/game_entity.dart';
import '../../../../../../common/common_game_cover.dart';

class ContinueCard extends StatelessWidget {
  const ContinueCard({super.key, required this.game, required this.onTap});

  final GameEntity game;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = Theme.of(context).extension<AppColors>()!;
    final hasChapters =
        game.currentChapter != null && game.totalChapters != null;
    final progressLabel = hasChapters
        ? 'BAB ${game.currentChapter} DARI ${game.totalChapters}'
        : 'PROGRES';

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Material(
              color: colors.card,
              shape: const RoundedRectangleBorder(
                side: BorderSide(color: ColorsResources.yellow, width: 2),
                borderRadius: BorderRadius.all(Radius.circular(4)),
              ),
              child: InkWell(
                onTap: onTap,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GameCover(
                        title: game.title,
                        coverPath: game.coverPath,
                        coverUrl: game.coverUrl,
                        width: 84,
                        height: 116,
                        radius: 2,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Text(
                              game.title.toUpperCase(),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: tsDisplayBlack(cs.onSurface, 18),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Terakhir main ${FormattedService.lastPlayedLabel(game.lastPlayedAt)}',
                              style: tsBodyRegular(colors.muted, 12),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Text(
                                  progressLabel,
                                  style: tsOverline(colors.muted),
                                ),
                                const Spacer(),
                                Text(
                                  '${game.progress}%',
                                  style: tsHeadingExtraBold(
                                    context.accentText,
                                    13,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(1),
                              child: LinearProgressIndicator(
                                value: game.progress / 100,
                                minHeight: 7,
                                backgroundColor: colors.cardAlt,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  FormattedService.hoursNumber(
                                    game.totalMinutes,
                                  ),
                                  style: tsDisplayBlack(context.accentText, 24),
                                ),
                                const SizedBox(width: 4),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 3),
                                  child: Text(
                                    'JAM',
                                    style: tsHeadingExtraBold(cs.onSurface, 11),
                                  ),
                                ),
                                const Spacer(),
                                if (game.rating != null)
                                  StarRating(rating: game.rating, size: 14),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 8,
            top: 0,
            child: DecoratedBox(
              decoration: const ShapeDecoration(
                color: ColorsResources.statusRed,
                shape: ParallelogramBorder(skew: 6),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 5,
                ),
                child: Text(
                  'LANJUTKAN',
                  style: tsLabelBold(
                    ColorsResources.offWhite,
                    10.5,
                  ).copyWith(fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
