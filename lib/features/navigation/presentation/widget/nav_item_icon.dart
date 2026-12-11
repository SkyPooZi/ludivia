import 'package:flutter/material.dart';

import '../../../../core/styles/colors/colors.dart';
import '../../../../core/styles/typography/text_styles.dart';

class NavItemIcon extends StatelessWidget {
  const NavItemIcon({
    super.key,
    required this.icon,
    required this.label,
    required this.selected,
    this.inactiveColor = ColorsResources.darkMuted,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final Color inactiveColor;

  @override
  Widget build(BuildContext context) {
    final label0 = label.toUpperCase();
    if (!selected) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 24, color: inactiveColor),
          const SizedBox(height: 3),
          Text(
            label0,
            maxLines: 1,
            softWrap: false,
            style: tsOverline(inactiveColor),
          ),
        ],
      );
    }
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Transform(
        transform: Matrix4.skewX(-0.2),
        alignment: Alignment.center,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          color: ColorsResources.yellow,
          child: Transform(
            transform: Matrix4.skewX(0.2),
            alignment: Alignment.center,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 24, color: ColorsResources.black),
                const SizedBox(height: 3),
                Text(
                  label0,
                  maxLines: 1,
                  softWrap: false,
                  style: tsOverline(ColorsResources.black).copyWith(
                    fontWeight: FontWeight.w800,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
