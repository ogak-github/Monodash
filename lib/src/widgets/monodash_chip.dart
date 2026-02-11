import 'package:flutter/material.dart';

import '../theme/monodash_theme.dart';
import 'monodash_surface.dart';

class MonodashChip extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final ValueChanged<bool>? onSelected;
  final bool selected;
  final EdgeInsetsGeometry? padding;

  const MonodashChip({
    super.key,
    required this.label,
    this.onTap,
    this.onSelected,
    this.selected = false,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final theme = MonodashTheme.of(context);
    final enabled = onTap != null || onSelected != null;
    final fgBase = selected ? theme.background : theme.foreground;
    final bgBase = selected ? theme.foreground : theme.background;
    final borderBase = selected ? theme.background : theme.border;

    final fg = enabled ? fgBase : fgBase.withValues(alpha: 0.4);
    final border = enabled ? borderBase : borderBase.withValues(alpha: 0.4);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: theme.borderRadius,
        onTap: onSelected != null ? () => onSelected!(!selected) : onTap,
        child: MonodashSurface(
          padding:
              padding ??
              const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          backgroundColor: bgBase,
          borderColor: border,
          child: DefaultTextStyle(
            style: theme.textStyle.copyWith(color: fg),
            child: Text(label),
          ),
        ),
      ),
    );
  }
}
