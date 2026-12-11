import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/styles/colors/colors.dart';
import '../core/styles/typography/text_styles.dart';

class SlantClipper extends CustomClipper<Path> {
  const SlantClipper(this.slant);

  final double slant;

  @override
  Path getClip(Size size) {
    return Path()
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height - slant)
      ..lineTo(0, size.height)
      ..close();
  }

  @override
  bool shouldReclip(covariant SlantClipper old) => old.slant != slant;
}

class SlantedHeader extends StatelessWidget {
  const SlantedHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
    this.bottom,
    this.slant = 26,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Widget? bottom;
  final double slant;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: ClipPath(
        clipper: SlantClipper(slant),
        child: Container(
          width: double.infinity,
          color: ColorsResources.yellow,
          padding: EdgeInsets.fromLTRB(20, top + 16, 20, slant + 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: tsDisplayBlack(ColorsResources.black, 34),
                    ),
                  ),
                  ?trailing,
                ],
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 4),
                Text(subtitle!, style: tsBodyMedium(ColorsResources.black, 13)),
              ],
              if (bottom != null) ...[const SizedBox(height: 14), bottom!],
            ],
          ),
        ),
      ),
    );
  }
}
