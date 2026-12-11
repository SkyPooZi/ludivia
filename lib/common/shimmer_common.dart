import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../core/styles/colors/colors.dart';

class ShimmerCommon extends StatelessWidget {
  final double? height, width, radius;

  const ShimmerCommon({super.key, this.height, this.width, this.radius = 1});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Shimmer.fromColors(
      baseColor: isDark
          ? ColorsResources.shimmerBase
          : ColorsResources.lightCardAlt,
      highlightColor: isDark
          ? ColorsResources.shimmerHighlight
          : ColorsResources.lightCard,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: ColorsResources.colorsWhite,
          borderRadius: BorderRadius.all(Radius.circular(radius ?? 0)),
        ),
      ),
    );
  }
}
