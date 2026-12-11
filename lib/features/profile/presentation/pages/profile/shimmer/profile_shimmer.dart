import 'package:flutter/material.dart';

import '../../../../../../common/shimmer_common.dart';

class ProfileShimmer extends StatelessWidget {
  const ProfileShimmer({super.key});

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
            Row(
              children: [
                ShimmerCommon(
                  width: size.width * 0.18,
                  height: size.width * 0.18,
                  radius: size.width * 0.09,
                ),
                SizedBox(width: size.width * 0.04),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ShimmerCommon(
                      width: size.width * 0.4,
                      height: size.height * 0.026,
                      radius: 5,
                    ),
                    SizedBox(height: size.height * 0.008),
                    ShimmerCommon(
                      width: size.width * 0.28,
                      height: size.height * 0.018,
                      radius: 5,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: size.height * 0.025),
            Row(
              children: [
                for (var i = 0; i < 3; i++) ...[
                  Expanded(
                    child: ShimmerCommon(height: size.height * 0.09, radius: 8),
                  ),
                  if (i < 2) SizedBox(width: size.width * 0.025),
                ],
              ],
            ),
            SizedBox(height: size.height * 0.03),
            ShimmerCommon(
              width: size.width * 0.35,
              height: size.height * 0.025,
              radius: 5,
            ),
            SizedBox(height: size.height * 0.015),
            for (var i = 0; i < 6; i++) ...[
              ShimmerCommon(
                width: size.width,
                height: size.height * 0.065,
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
