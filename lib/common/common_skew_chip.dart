import 'package:flutter/material.dart';

import '../core/styles/colors/colors.dart';
import '../core/styles/typography/text_styles.dart';
import 'common_parallelogram_border.dart';

enum SkewChipStyle { filled, outlined }

class SkewChip extends StatelessWidget {
  const SkewChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.count,
    this.style = SkewChipStyle.filled,
    this.selectedColor = ColorsResources.yellow,
    this.onYellow = false,
    this.fontSize = 11,
    this.padding = const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
  });

  final String label;
  final int? count;
  final bool selected;
  final VoidCallback? onTap;
  final SkewChipStyle style;
  final Color selectedColor;

  final bool onYellow;
  final double fontSize;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final Color fill;
    final Color fg;
    BorderSide side = BorderSide.none;

    if (style == SkewChipStyle.outlined) {
      fill = selected
          ? (onYellow ? ColorsResources.black : selectedColor)
          : Colors.transparent;
      fg = selected
          ? (onYellow ? ColorsResources.yellow : ColorsResources.black)
          : (onYellow || !isDark
                ? ColorsResources.black
                : ColorsResources.offWhite);
      side = BorderSide(
        color: onYellow || !isDark
            ? ColorsResources.black
            : ColorsResources.offWhite,
        width: 1.5,
      );
    } else {
      fill = selected
          ? selectedColor
          : (isDark
                ? ColorsResources.darkCardAlt
                : ColorsResources.lightCardAlt);
      fg = selected
          ? ColorsResources.black
          : (isDark ? ColorsResources.offWhite : ColorsResources.black);
    }

    final text = label.toUpperCase() + (count != null ? '  $count' : '');
    return Material(
      color: Colors.transparent,
      shape: ParallelogramBorder(skew: 8, side: side),
      child: InkWell(
        customBorder: const ParallelogramBorder(skew: 8),
        onTap: onTap,
        child: Ink(
          decoration: ShapeDecoration(
            color: fill,
            shape: ParallelogramBorder(skew: 8, side: side),
          ),
          padding: padding,
          child: Text(
            text,
            style: tsLabelBold(
              fg,
              fontSize,
            ).copyWith(fontWeight: FontWeight.w800),
          ),
        ),
      ),
    );
  }
}
