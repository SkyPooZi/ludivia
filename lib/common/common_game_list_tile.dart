import 'package:flutter/material.dart';

import '../core/service/formatted_service.dart';
import '../core/styles/colors/colors.dart';
import '../core/styles/icons/icons.dart';
import '../core/styles/typography/text_styles.dart';
import '../features/game/domain/entities/game_entity.dart';
import '../features/game/domain/entities/game_status.dart';
import 'common_game_cover.dart';
import 'common_status_badge.dart';

class GameListTile extends StatelessWidget {
  const GameListTile({
    super.key,
    required this.game,
    this.onTap,
    this.onLongPress,
  });

  final GameEntity game;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = Theme.of(context).extension<AppColors>()!;
    final platform = FormattedService.platformShort(game.platform);
    final playtime = game.hasPlayed
        ? FormattedService.hoursLabel(game.totalMinutes)
        : 'belum dibuka';

    return InkWell(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: colors.line)),
        ),
        child: Row(
          children: [
            GameCover(
              title: game.title,
              coverPath: game.coverPath,
              coverUrl: game.coverUrl,
              width: 40,
              height: 52,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    game.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: tsBodySemiBold(cs.onSurface, 15),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          '$platform · $playtime',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: tsBodyRegular(colors.muted, 12),
                        ),
                      ),
                      if (game.rating != null) ...[
                        const SizedBox(width: 8),
                        Icon(
                          IconsThemes.star,
                          size: 13,
                          color: context.accentText,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          '${game.rating}',
                          style: tsBodySemiBold(cs.onSurface, 12),
                        ),
                      ],
                    ],
                  ),
                  if (game.status == GameStatus.sedangMain) ...[
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(1),
                      child: LinearProgressIndicator(
                        value: game.progress / 100,
                        minHeight: 3,
                        backgroundColor: colors.cardAlt,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 10),
            StatusBadge(status: game.status),
          ],
        ),
      ),
    );
  }
}
