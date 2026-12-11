import 'package:flutter/material.dart';

import '../../../../../../common/shimmer_common.dart';

class BackupShimmer extends StatelessWidget {
  const BackupShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: size.height * 0.02),
          ShimmerCommon(
            width: size.width,
            height: size.height * 0.12,
            radius: 8,
          ),
          SizedBox(height: size.height * 0.025),
          for (var i = 0; i < 2; i++) ...[
            ShimmerCommon(
              width: size.width,
              height: size.height * 0.065,
              radius: 8,
            ),
            SizedBox(height: size.height * 0.018),
          ],
          ShimmerCommon(
            width: size.width,
            height: size.height * 0.06,
            radius: 8,
          ),
          SizedBox(height: size.height * 0.015),
          ShimmerCommon(
            width: size.width,
            height: size.height * 0.06,
            radius: 8,
          ),
        ],
      ),
    );
  }
}
