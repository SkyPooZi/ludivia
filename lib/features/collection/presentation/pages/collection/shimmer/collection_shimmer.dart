import 'package:flutter/material.dart';

import '../../../../../../common/shimmer_common.dart';

class CollectionShimmer extends StatelessWidget {
  const CollectionShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              left: size.width * 0.05,
              top: size.height * 0.005,
              bottom: size.height * 0.02,
            ),
            child: Row(
              children: [
                for (var i = 0; i < 4; i++) ...[
                  ShimmerCommon(
                    width: size.width * 0.2,
                    height: size.height * 0.04,
                    radius: 5,
                  ),
                  SizedBox(width: size.width * 0.02),
                ],
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
            child: ShimmerCommon(
              width: size.width,
              height: size.height * 0.2,
              radius: 8,
            ),
          ),
          SizedBox(height: size.height * 0.025),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
            child: ShimmerCommon(
              width: size.width * 0.35,
              height: size.height * 0.025,
              radius: 5,
            ),
          ),
          SizedBox(height: size.height * 0.015),
          for (var i = 0; i < 5; i++)
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: size.width * 0.05,
                vertical: size.height * 0.008,
              ),
              child: Row(
                children: [
                  ShimmerCommon(
                    width: size.width * 0.14,
                    height: size.width * 0.18,
                    radius: 4,
                  ),
                  SizedBox(width: size.width * 0.04),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ShimmerCommon(
                          width: size.width * 0.4,
                          height: size.height * 0.022,
                          radius: 5,
                        ),
                        SizedBox(height: size.height * 0.008),
                        ShimmerCommon(
                          width: size.width * 0.25,
                          height: size.height * 0.016,
                          radius: 5,
                        ),
                      ],
                    ),
                  ),
                  ShimmerCommon(
                    width: size.width * 0.2,
                    height: size.height * 0.03,
                    radius: 5,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
