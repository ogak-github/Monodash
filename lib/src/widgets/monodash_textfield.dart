import 'package:flutter/material.dart';

import '../theme/monodash_theme.dart';
import 'monodash_surface.dart';

class MonodashTextField extends StatelessWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? hintText;
  final bool obscureText;
  final int? maxLines;
  final ValueChanged<String>? onChanged;
  final EdgeInsetsGeometry? padding;

  const MonodashTextField({
    super.key,
    this.controller,
    this.focusNode,
    this.hintText,
    this.obscureText = false,
    this.maxLines = 1,
    this.onChanged,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final theme = MonodashTheme.of(context);

    return MonodashSurface(
      padding:
          padding ?? const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        obscureText: obscureText,
        maxLines: maxLines,
        onChanged: onChanged,
        style: theme.textStyle.copyWith(color: theme.foreground),
        decoration: InputDecoration(
          isDense: true,
          border: InputBorder.none,
          hintText: hintText,
          hintStyle: theme.textStyle.copyWith(
            color: theme.foreground.withValues(alpha: 0.6),
          ),
        ),
      ),
    );
  }
}
