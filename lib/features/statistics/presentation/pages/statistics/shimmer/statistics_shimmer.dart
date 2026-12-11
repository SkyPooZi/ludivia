import 'package:flutter/material.dart';

import '../../../../../../common/shimmer_common.dart';

class StatisticsShimmer extends StatelessWidget {
  const StatisticsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: size.height * 0.02),
            ShimmerCommon(
              width: size.width * 0.4,
              height: size.height * 0.065,
              radius: 5,
            ),
            SizedBox(height: size.height * 0.01),
            ShimmerCommon(
              width: size.width * 0.55,
              height: size.height * 0.018,
              radius: 5,
            ),
            SizedBox(height: size.height * 0.025),
            ShimmerCommon(
              width: size.width,
              height: size.height * 0.25,
              radius: 8,
            ),
            SizedBox(height: size.height * 0.03),
            ShimmerCommon(
              width: size.width * 0.4,
              height: size.height * 0.025,
              radius: 5,
            ),
            SizedBox(height: size.height * 0.015),
            ShimmerCommon(
              width: size.width,
              height: size.height * 0.16,
              radius: 8,
            ),
            SizedBox(height: size.height * 0.03),
            for (var i = 0; i < 3; i++) ...[
              ShimmerCommon(
                width: size.width,
                height: size.height * 0.06,
                radius: 8,
              ),
              SizedBox(height: size.height * 0.012),
            ],
          ],
        ),
      ),
    );
  }
}
