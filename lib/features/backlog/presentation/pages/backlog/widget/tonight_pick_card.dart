import 'package:flutter/material.dart';

import '../../../../../../common/common_button.dart';
import '../../../../../../common/common_scanline_overlay.dart';
import '../../../../../../core/service/formatted_service.dart';
import '../../../../../../core/styles/colors/colors.dart';
import '../../../../../../core/styles/icons/icons.dart';
import '../../../../../../core/styles/typography/text_styles.dart';
import '../../../../../game/domain/entities/game_entity.dart';

class TonightPickCard extends StatelessWidget {
  const TonightPickCard({
    super.key,
    required this.game,
    required this.onStart,
    required this.onShuffle,
  });

  final GameEntity game;
  final VoidCallback onStart;
  final VoidCallback onShuffle;

  String _description() {
    final since = game.purchaseDate ?? game.createdAt;
    final parts = <String>[
      game.purchaseDate != null
          ? 'Dibeli ${FormattedService.ageSentence(since)}${game.boughtOnSale ? ' saat diskon' : ''}.'
          : 'Masuk koleksi ${FormattedService.ageSentence(since)}.',
      'Belum pernah dibuka.',
    ];
    final note = game.note?.trim();
    if (note != null && note.isNotEmpty) parts.add('"$note"');
    return parts.join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColors>()!;
    final channel = ((game.id ?? 0) % 99 + 1).toString().padLeft(2, '0');

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.line),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: double.infinity,
              color: ColorsResources.yellow,
              child: Stack(
                children: [
                  const Positioned.fill(child: ScanlineOverlay(spacing: 4)),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            'CH $channel',
                            style: tsHeadingExtraBold(
                              ColorsResources.black,
                              11,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            game.title.toUpperCase(),
                            maxLines: 1,
                            style: tsDisplayBlack(ColorsResources.black, 34),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _description(),
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          style: tsBodyMedium(ColorsResources.black, 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                flex: 5,
                child: SkewButton(
                  label: 'Mulai main',
                  onPressed: onStart,
                  height: 46,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 4,
                child: SkewButton(
                  label: 'Acak lagi',
                  icon: IconsThemes.shuffle,
                  variant: SkewButtonVariant.outlined,
                  onPressed: onShuffle,
                  height: 46,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
