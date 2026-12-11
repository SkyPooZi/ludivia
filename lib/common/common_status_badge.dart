import 'package:flutter/material.dart';

import 'common_parallelogram_border.dart';
import '../core/styles/colors/colors.dart';
import '../core/styles/typography/text_styles.dart';
import '../features/game/domain/entities/game_status.dart';

class StatusColors {
  static Color fill(GameStatus status) {
    switch (status) {
      case GameStatus.belumMain:
        return ColorsResources.offWhite;
      case GameStatus.sedangMain:
        return ColorsResources.yellow;
      case GameStatus.tamat:
        return ColorsResources.statusGreen;
      case GameStatus.ditinggalkan:
        return ColorsResources.statusRed;
    }
  }
}

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status, this.fontSize = 10});

  final GameStatus status;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    Color? fill;
    Color fg;
    BorderSide side = BorderSide.none;

    switch (status) {
      case GameStatus.belumMain:
        final outline = isDark
            ? ColorsResources.offWhite
            : ColorsResources.black;
        fill = null;
        fg = outline;
        side = BorderSide(color: outline, width: 1.5);
      case GameStatus.sedangMain:
        fill = ColorsResources.yellow;
        fg = ColorsResources.black;
      case GameStatus.tamat:
        fill = ColorsResources.statusGreen;
        fg = ColorsResources.black;
      case GameStatus.ditinggalkan:
        fill = ColorsResources.statusRed;
        fg = ColorsResources.offWhite;
    }

    return DecoratedBox(
      decoration: ShapeDecoration(
        color: fill,
        shape: ParallelogramBorder(skew: 6, side: side),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        child: Text(
          status.label.toUpperCase(),
          style: tsLabelBold(
            fg,
            fontSize,
          ).copyWith(fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}
