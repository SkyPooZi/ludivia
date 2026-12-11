import '../styles/animations/animations.dart';

import 'package:lottie/lottie.dart';
import 'package:flutter/material.dart';

class ErrorWidgetCustom extends StatelessWidget {
  final String error;

  const ErrorWidgetCustom({super.key, required this.error});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: Lottie.asset(
            AnimationsThemes.animationPray,
            fit: BoxFit.cover,
            alignment: Alignment.center,
            width: screenWidth * 0.8,
          ),
        ),
        Text(
          'Oh no!',
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(fontWeight: FontWeight.w600),
          textAlign: TextAlign.center,
        ),
        Text(
          '$error\nSilahkan Refresh',
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(fontWeight: FontWeight.w400),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
