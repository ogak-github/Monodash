import 'package:flutter/material.dart';

import '../theme/monodash_theme.dart';
import 'dashed_border.dart';

class MonodashSurface extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final Color? borderColor;
  final BorderRadius? borderRadius;
  final double? strokeWidth;
  final double? dashLength;
  final double? gapLength;

  const MonodashSurface({
    super.key,
    required this.child,
    this.padding,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.strokeWidth,
    this.dashLength,
    this.gapLength,
  });

  @override
  Widget build(BuildContext context) {
    final theme = MonodashTheme.of(context);
    final radius = borderRadius ?? theme.borderRadius;
    final bg = backgroundColor ?? theme.background;
    final border = borderColor ?? theme.border;

    return DashedBorder(
      color: border,
      strokeWidth: strokeWidth ?? theme.strokeWidth,
      dashLength: dashLength ?? theme.dashLength,
      gapLength: gapLength ?? theme.gapLength,
      borderRadius: radius,
      child: ClipRRect(
        borderRadius: radius,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: bg,
            borderRadius: radius,
          ),
          child: Padding(
            padding: padding ?? EdgeInsets.all(theme.padding),
            child: DefaultTextStyle(
              style: theme.textStyle,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}
