import 'package:flutter/material.dart';

class ParallelogramBorder extends ShapeBorder {
  const ParallelogramBorder({this.skew = 10, this.side = BorderSide.none});

  final double skew;
  final BorderSide side;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(side.width);

  Path _path(Rect r) {
    final s = skew.clamp(0, r.width / 2).toDouble();
    return Path()
      ..moveTo(r.left + s, r.top)
      ..lineTo(r.right, r.top)
      ..lineTo(r.right - s, r.bottom)
      ..lineTo(r.left, r.bottom)
      ..close();
  }

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      _path(rect.deflate(side.width));

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) => _path(rect);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (side.style == BorderStyle.none || side.width == 0) return;
    final paint = side.toPaint()..style = PaintingStyle.stroke;
    canvas.drawPath(_path(rect.deflate(side.width / 2)), paint);
  }

  @override
  ShapeBorder scale(double t) =>
      ParallelogramBorder(skew: skew * t, side: side.scale(t));
}
