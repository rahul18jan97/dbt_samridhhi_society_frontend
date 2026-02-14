import 'dart:math';
import 'package:flutter/material.dart';

class SemiCirclePainter extends CustomPainter {
  final double percent;
  final Color color;

  SemiCirclePainter({required this.percent, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final strokeWidth = 14.0;

    // 🔒 LOCK radius growth
    final safeWidth = size.width;
    final safeHeight = size.height;

    final radius = min(safeWidth / 2, safeHeight) - strokeWidth * 1.2;

    // 🔧 Position center correctly
    final center = Offset(safeWidth / 2, safeHeight);

    final rect = Rect.fromCircle(center: center, radius: radius);

    // Background track
    final trackPaint = Paint()
      ..color = Colors.grey.withOpacity(0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Glow
    final glowPaint = Paint()
      ..color = color.withOpacity(0.22)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth + 6
      ..strokeCap = StrokeCap.round;

    // Progress
    final progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Track arc
    canvas.drawArc(rect, pi, pi, false, trackPaint);

    // Glow arc
    if (percent > 0) {
      canvas.drawArc(rect, pi, pi * percent, false, glowPaint);
    }

    // Progress arc
    canvas.drawArc(rect, pi, pi * percent, false, progressPaint);
  }

  @override
  bool shouldRepaint(covariant SemiCirclePainter oldDelegate) {
    return oldDelegate.percent != percent || oldDelegate.color != color;
  }
}
