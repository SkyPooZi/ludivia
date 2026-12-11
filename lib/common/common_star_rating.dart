import 'package:flutter/material.dart';

import '../core/styles/colors/colors.dart';
import '../core/styles/icons/icons.dart';

class StarRating extends StatelessWidget {
  const StarRating({
    super.key,
    required this.rating,
    this.size = 16,
    this.onChanged,
  });

  final int? rating;
  final double size;

  final ValueChanged<int>? onChanged;

  @override
  Widget build(BuildContext context) {
    final empty = Theme.of(context).extension<AppColors>()!.line;
    final value = rating ?? 0;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final filled = i < value;
        final star = Icon(
          IconsThemes.star,
          size: size,
          color: filled ? ColorsResources.yellow : empty,
        );
        if (onChanged == null) return star;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => onChanged!(i + 1),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: star,
          ),
        );
      }),
    );
  }
}
