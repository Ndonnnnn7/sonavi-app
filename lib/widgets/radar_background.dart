import 'dart:math';
import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';

class RadarBackground extends StatelessWidget {
  const RadarBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: CustomPaint(
        painter: RadarPainter(),
        size: Size.infinite,
      ),
    );
  }
}

class RadarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.46;

    final linePaint = Paint()
      ..color = AppColors.lineColor.withOpacity(0.75)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    const sides = 8;

    for (int layer = 1; layer <= 4; layer++) {
      final r = radius * (layer / 4);
      final path = Path();

      for (int i = 0; i < sides; i++) {
        final angle = (-pi / 2) + (2 * pi * i / sides);
        final x = center.dx + r * cos(angle);
        final y = center.dy + r * sin(angle);

        if (i == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      path.close();
      canvas.drawPath(path, linePaint);
    }

    for (int i = 0; i < sides; i++) {
      final angle = (-pi / 2) + (2 * pi * i / sides);
      final x = center.dx + radius * cos(angle);
      final y = center.dy + radius * sin(angle);
      canvas.drawLine(center, Offset(x, y), linePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}