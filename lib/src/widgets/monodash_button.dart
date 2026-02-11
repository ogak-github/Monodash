import 'package:flutter/material.dart';

import '../theme/monodash_theme.dart';
import 'dashed_border.dart';

enum MonodashButtonVariant {
  primary,
  inverted,
  tertiary,
  warning,
  error,
}

class MonodashButtonColors {
  static const warning = Color(0xFFF5A524);
  static const error = Color(0xFFE5484D);
}

class MonodashButton extends StatelessWidget {
  final String? label;
  final Widget? child;
  final VoidCallback? onPressed;
  final EdgeInsetsGeometry? padding;
  final bool inverted;
  final MonodashButtonVariant? variant;

  const MonodashButton({
    super.key,
    this.label,
    this.child,
    this.onPressed,
    this.padding,
    this.inverted = false,
    this.variant,
  }) : assert(label != null || child != null, 'Provide label or child.');

  @override
  Widget build(BuildContext context) {
    final theme = MonodashTheme.of(context);
    final enabled = onPressed != null;

    final resolvedVariant = variant ??
        (inverted
            ? MonodashButtonVariant.inverted
            : MonodashButtonVariant.primary);

    final borderInset = resolvedVariant == MonodashButtonVariant.inverted
        ? 1.5
        : 0.0;

    final (fg, bg, border) = switch (resolvedVariant) {
      MonodashButtonVariant.primary => (
          theme.foreground,
          theme.background,
          theme.border,
        ),
      MonodashButtonVariant.inverted => (
          theme.background,
          theme.foreground,
          theme.background,
        ),
      MonodashButtonVariant.tertiary => (
          theme.foreground,
          Colors.transparent,
          theme.border,
        ),
      MonodashButtonVariant.warning => (
          MonodashButtonColors.warning,
          theme.background,
          MonodashButtonColors.warning,
        ),
      MonodashButtonVariant.error => (
          MonodashButtonColors.error,
          theme.background,
          MonodashButtonColors.error,
        ),
    };

    final effectiveFg = enabled ? fg : fg.withValues(alpha: 0.4);
    final effectiveBorder = enabled ? border : border.withValues(alpha: 0.4);

    return Semantics(
      button: true,
      enabled: enabled,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: theme.borderRadius,
          onTap: onPressed,
          splashColor: effectiveFg.withValues(alpha: 0.12),
          highlightColor: effectiveFg.withValues(alpha: 0.08),
          child: CustomPaint(
            foregroundPainter: DashedBorderPainter(
              color: effectiveBorder,
              strokeWidth: theme.strokeWidth,
              dashLength: theme.dashLength,
              gapLength: theme.gapLength,
              borderRadius: theme.borderRadius,
              inset: borderInset,
            ),
            child: Ink(
              decoration: BoxDecoration(
                color: bg,
                borderRadius: theme.borderRadius,
              ),
              padding:
                  padding ??
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Center(
                child: DefaultTextStyle(
                  style: theme.textStyle.copyWith(color: effectiveFg),
                  child: child ?? Text(label ?? ''),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
