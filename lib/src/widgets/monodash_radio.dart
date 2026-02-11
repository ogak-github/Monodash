import 'package:flutter/material.dart';

import '../theme/monodash_theme.dart';
import 'dashed_border.dart';

class MonodashRadio<T> extends StatelessWidget {
  final T value;
  final T? groupValue;
  final ValueChanged<T>? onChanged;
  final String? label;
  final double size;

  const MonodashRadio({
    super.key,
    required this.value,
    required this.groupValue,
    this.onChanged,
    this.label,
    this.size = 20,
  });

  bool get _selected => value == groupValue;

  @override
  Widget build(BuildContext context) {
    final theme = MonodashTheme.of(context);
    final enabled = onChanged != null;

    final border = enabled ? theme.border : theme.border.withValues(alpha: 0.4);
    final dot = enabled ? theme.foreground : theme.foreground.withValues(alpha: 0.4);

    final radio = SizedBox(
      width: size,
      height: size,
      child: DashedBorder(
        color: border,
        strokeWidth: theme.strokeWidth,
        dashLength: theme.dashLength,
        gapLength: theme.gapLength,
        isCircle: true,
        child: Center(
          child: AnimatedScale(
            scale: _selected ? 1 : 0,
            duration: const Duration(milliseconds: 120),
            child: Container(
              width: size * 0.45,
              height: size * 0.45,
              decoration: BoxDecoration(
                color: dot,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ),
    );

    final content = label == null
        ? radio
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              radio,
              const SizedBox(width: 8),
              Text(
                label!,
                style: theme.textStyle.copyWith(color: theme.foreground),
              ),
            ],
          );

    return GestureDetector(
      onTap: enabled ? () => onChanged?.call(value) : null,
      child: content,
    );
  }
}
