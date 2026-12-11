import 'package:flutter/material.dart';

class ScanlinePainter extends CustomPainter {
  const ScanlinePainter({
    required this.color,
    this.spacing = 4,
    this.thickness = 1,
  });

  final Color color;
  final double spacing;
  final double thickness;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = thickness;
    for (double y = 0.5; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant ScanlinePainter old) =>
      old.color != color ||
      old.spacing != spacing ||
      old.thickness != thickness;
}

class ScanlineOverlay extends StatelessWidget {
  const ScanlineOverlay({
    super.key,
    this.color = const Color(0x26111111),
    this.spacing = 4,
  });

  final Color color;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        painter: ScanlinePainter(color: color, spacing: spacing),
        size: Size.infinite,
      ),
    );
  }
}
