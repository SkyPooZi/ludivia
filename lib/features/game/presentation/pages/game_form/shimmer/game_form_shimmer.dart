import 'package:flutter/material.dart';

import '../../../../../../common/shimmer_common.dart';

class GameFormShimmer extends StatelessWidget {
  const GameFormShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: size.height * 0.03),
          ShimmerCommon(
            width: size.width * 0.4,
            height: size.height * 0.035,
            radius: 5,
          ),
          SizedBox(height: size.height * 0.025),
          Center(
            child: ShimmerCommon(
              width: size.width * 0.32,
              height: size.width * 0.42,
              radius: 8,
            ),
          ),
          SizedBox(height: size.height * 0.025),
          for (var i = 0; i < 6; i++) ...[
            ShimmerCommon(
              width: size.width,
              height: size.height * 0.065,
              radius: 8,
            ),
            SizedBox(height: size.height * 0.018),
          ],
        ],
      ),
    );
  }
}
