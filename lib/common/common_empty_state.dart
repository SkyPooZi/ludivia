import 'package:flutter/material.dart';

import '../core/styles/colors/colors.dart';
import '../core/styles/typography/text_styles.dart';
import 'common_button.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final muted = Theme.of(context).extension<AppColors>()!.muted;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: muted),
            const SizedBox(height: 14),
            Text(
              title.toUpperCase(),
              textAlign: TextAlign.center,
              style: tsHeadingExtraBold(cs.onSurface, 16),
            ),
            if (message != null) ...[
              const SizedBox(height: 6),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: tsBodyRegular(muted, 13),
              ),
            ],
            if (actionLabel != null) ...[
              const SizedBox(height: 18),
              SkewButton(label: actionLabel!, onPressed: onAction, height: 44),
            ],
          ],
        ),
      ),
    );
  }
}
