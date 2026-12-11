import 'package:flutter/material.dart';

import '../../../../../../common/shimmer_common.dart';

class GameDetailShimmer extends StatelessWidget {
  const GameDetailShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ShimmerCommon(
            width: size.width,
            height: size.height * 0.3,
            radius: 0,
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.05,
              vertical: size.height * 0.02,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerCommon(
                  width: size.width * 0.6,
                  height: size.height * 0.04,
                  radius: 5,
                ),
                SizedBox(height: size.height * 0.012),
                Row(
                  children: [
                    ShimmerCommon(
                      width: size.width * 0.25,
                      height: size.height * 0.032,
                      radius: 5,
                    ),
                    SizedBox(width: size.width * 0.03),
                    ShimmerCommon(
                      width: size.width * 0.25,
                      height: size.height * 0.032,
                      radius: 5,
                    ),
                  ],
                ),
                SizedBox(height: size.height * 0.025),
                ShimmerCommon(
                  width: size.width,
                  height: size.height * 0.012,
                  radius: 5,
                ),
                SizedBox(height: size.height * 0.025),
                Row(
                  children: [
                    for (var i = 0; i < 3; i++) ...[
                      Expanded(
                        child: ShimmerCommon(
                          height: size.height * 0.09,
                          radius: 8,
                        ),
                      ),
                      if (i < 2) SizedBox(width: size.width * 0.03),
                    ],
                  ],
                ),
                SizedBox(height: size.height * 0.025),
                for (var i = 0; i < 4; i++) ...[
                  ShimmerCommon(
                    width: size.width,
                    height: size.height * 0.07,
                    radius: 8,
                  ),
                  SizedBox(height: size.height * 0.012),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
