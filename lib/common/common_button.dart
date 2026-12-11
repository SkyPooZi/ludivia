import 'package:flutter/material.dart';

import '../core/styles/colors/colors.dart';
import '../core/styles/typography/text_styles.dart';
import 'common_parallelogram_border.dart';

enum SkewButtonVariant { primary, outlined, text }

class SkewButton extends StatelessWidget {
  const SkewButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = SkewButtonVariant.primary,
    this.height = 48,
    this.fontSize = 14,
    this.loading = false,
    this.skew = 12,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final SkewButtonVariant variant;
  final double height;
  final double fontSize;
  final bool loading;
  final double skew;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final outlineColor = isDark
        ? ColorsResources.offWhite
        : ColorsResources.black;
    final Color? fill;
    final Color fg;
    BorderSide side = BorderSide.none;

    switch (variant) {
      case SkewButtonVariant.primary:
        fill = ColorsResources.yellow;
        fg = ColorsResources.black;
      case SkewButtonVariant.outlined:
        fill = null;
        fg = outlineColor;
        side = BorderSide(color: outlineColor, width: 1.5);
      case SkewButtonVariant.text:
        fill = null;
        fg = outlineColor;
    }

    final disabled = onPressed == null || loading;
    return Opacity(
      opacity: onPressed == null && !loading ? 0.45 : 1,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          customBorder: ParallelogramBorder(skew: skew),
          onTap: disabled ? null : onPressed,
          child: Ink(
            height: height,
            decoration: ShapeDecoration(
              color: fill,
              shape: ParallelogramBorder(skew: skew, side: side),
            ),
            child: Center(
              child: loading
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        color: fg,
                      ),
                    )
                  : FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (icon != null) ...[
                              Icon(icon, size: fontSize + 8, color: fg),
                              const SizedBox(width: 8),
                            ],
                            Text(
                              label.toUpperCase(),
                              style: tsLabelBold(
                                fg,
                                fontSize,
                              ).copyWith(fontWeight: FontWeight.w800),
                            ),
                          ],
                        ),
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
