import 'dart:math' as math;

import 'package:flutter/material.dart';

class DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashLength;
  final double gapLength;
  final BorderRadius borderRadius;
  final bool isCircle;
  final double inset;

  const DashedBorderPainter({
    required this.color,
    required this.strokeWidth,
    required this.dashLength,
    required this.gapLength,
    this.borderRadius = BorderRadius.zero,
    this.isCircle = false,
    this.inset = 0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final rect = Offset.zero & size;
    final totalInset = (strokeWidth / 2) + inset;
    final adjusted = rect.deflate(totalInset);
    if (adjusted.isEmpty) return;

    final path = isCircle ? _circlePath(adjusted) : _roundedRectPath(adjusted);
    final dashedPath = _dashPath(path, dashLength, gapLength);

    canvas.drawPath(dashedPath, paint);
  }

  Path _roundedRectPath(Rect rect) {
    return Path()..addRRect(borderRadius.toRRect(rect));
  }

  Path _circlePath(Rect rect) {
    final radius = math.min(rect.width, rect.height) / 2;
    if (radius <= 0) return Path();
    return Path()..addOval(Rect.fromCircle(center: rect.center, radius: radius));
  }

  Path _dashPath(Path source, double dash, double gap) {
    final dashed = Path();

    for (final metric in source.computeMetrics()) {
      var distance = 0.0;

      while (distance < metric.length) {
        final length = math.min(dash, metric.length - distance);
        dashed.addPath(metric.extractPath(distance, distance + length), Offset.zero);
        distance += dash + gap;
      }
    }

    return dashed;
  }

  @override
  bool shouldRepaint(covariant DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.dashLength != dashLength ||
        oldDelegate.gapLength != gapLength ||
        oldDelegate.borderRadius != borderRadius ||
        oldDelegate.isCircle != isCircle ||
        oldDelegate.inset != inset;
  }
}

class DashedBorder extends StatelessWidget {
  final Widget child;
  final Color color;
  final double strokeWidth;
  final double dashLength;
  final double gapLength;
  final BorderRadius borderRadius;
  final bool isCircle;
  final double inset;

  const DashedBorder({
    super.key,
    required this.child,
    required this.color,
    required this.strokeWidth,
    required this.dashLength,
    required this.gapLength,
    this.borderRadius = BorderRadius.zero,
    this.isCircle = false,
    this.inset = 0,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      foregroundPainter: DashedBorderPainter(
        color: color,
        strokeWidth: strokeWidth,
        dashLength: dashLength,
        gapLength: gapLength,
        borderRadius: borderRadius,
        isCircle: isCircle,
        inset: inset,
      ),
      child: child,
    );
  }
}
