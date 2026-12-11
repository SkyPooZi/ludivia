import 'package:flutter/material.dart';

import '../../../../../../common/shimmer_common.dart';

class BacklogShimmer extends StatelessWidget {
  const BacklogShimmer({super.key});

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
              width: size.width * 0.5,
              height: size.height * 0.025,
              radius: 5,
            ),
            SizedBox(height: size.height * 0.015),
            ShimmerCommon(
              width: size.width,
              height: size.height * 0.3,
              radius: 8,
            ),
            SizedBox(height: size.height * 0.03),
            ShimmerCommon(
              width: size.width * 0.45,
              height: size.height * 0.025,
              radius: 5,
            ),
            SizedBox(height: size.height * 0.015),
            for (var i = 0; i < 4; i++)
              Padding(
                padding: EdgeInsets.only(bottom: size.height * 0.015),
                child: Row(
                  children: [
                    ShimmerCommon(
                      width: size.width * 0.11,
                      height: size.width * 0.14,
                      radius: 4,
                    ),
                    SizedBox(width: size.width * 0.04),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ShimmerCommon(
                            width: size.width * 0.4,
                            height: size.height * 0.02,
                            radius: 5,
                          ),
                          SizedBox(height: size.height * 0.008),
                          ShimmerCommon(
                            width: size.width * 0.3,
                            height: size.height * 0.015,
                            radius: 5,
                          ),
                        ],
                      ),
                    ),
                    ShimmerCommon(
                      width: size.width * 0.12,
                      height: size.height * 0.022,
                      radius: 5,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
