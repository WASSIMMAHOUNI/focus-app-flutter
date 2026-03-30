import 'package:flutter/material.dart';

class RainPainter extends CustomPainter {
  final double animValue;

  const RainPainter(this.animValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 1.0;

    for (int i = 0; i < 80; i++) {
      final x = (i * 37.3 + animValue * size.width * 0.1) % size.width;
      final y = (i * 17.7 * size.height / 100 + animValue * size.height) %
          size.height;
      final length = 10.0 + (i % 5) * 5;
      final opacity = 0.1 + (i % 4) * 0.08;

      paint.color = Colors.white.withOpacity(opacity);
      canvas.drawLine(
        Offset(x, y),
        Offset(x - length * 0.15, y + length),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(RainPainter old) => old.animValue != animValue;
}