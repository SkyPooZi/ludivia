import 'package:flutter/material.dart';

import '../../../../../../core/styles/colors/colors.dart';
import '../../../../../../core/styles/icons/icons.dart';
import '../../../../../../core/styles/typography/text_styles.dart';

class ProfileMenuTile extends StatelessWidget {
  const ProfileMenuTile({
    super.key,
    required this.icon,
    required this.title,
    this.value,
    this.onTap,
    this.trailing,
    this.loading = false,
  });

  final IconData icon;
  final String title;
  final String? value;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final colors = Theme.of(context).extension<AppColors>()!;
    return InkWell(
      onTap: loading ? null : onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: colors.cardAlt,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Icon(icon, size: 20, color: context.accentText),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: tsBodySemiBold(cs.onSurface, 14)),
                  if (value != null) ...[
                    const SizedBox(height: 2),
                    Text(value!, style: tsBodyRegular(colors.muted, 12)),
                  ],
                ],
              ),
            ),
            if (loading)
              const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            else
              trailing ??
                  Icon(IconsThemes.chevronRight, color: colors.muted, size: 22),
          ],
        ),
      ),
    );
  }
}
