import 'package:flutter/material.dart';

import '../../../../../../core/styles/colors/colors.dart';
import '../../../../../../core/styles/typography/text_styles.dart';

class ProfileStatBox extends StatelessWidget {
  const ProfileStatBox({super.key, required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = Theme.of(context).extension<AppColors>()!;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: colors.card,
        border: Border.all(color: colors.line),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(value, style: tsDisplayBlack(cs.onSurface, 22)),
          ),
          const SizedBox(height: 2),
          Text(label, style: tsOverline(colors.muted)),
        ],
      ),
    );
  }
}
