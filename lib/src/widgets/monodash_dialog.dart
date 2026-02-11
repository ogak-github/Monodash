import 'package:flutter/material.dart';

import '../theme/monodash_theme.dart';
import 'monodash_button.dart';
import 'monodash_surface.dart';

class MonodashDialog extends StatelessWidget {
  final Widget? title;
  final Widget? content;
  final List<Widget>? actions;
  final EdgeInsetsGeometry? padding;

  const MonodashDialog({
    super.key,
    this.title,
    this.content,
    this.actions,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final theme = MonodashTheme.of(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: MonodashSurface(
          padding: padding ?? const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (title != null)
                DefaultTextStyle(
                  style: theme.textStyle.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  child: title!,
                ),
              if (title != null && content != null) const SizedBox(height: 12),
              if (content != null)
                DefaultTextStyle(style: theme.textStyle, child: content!),
              if (actions != null && actions!.isNotEmpty) ...[
                const SizedBox(height: 16),
                Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 8,
                  runSpacing: 8,
                  children: actions!,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

Future<T?> showMonodashDialog<T>({
  required BuildContext context,
  Widget? title,
  Widget? content,
  List<Widget>? actions,
}) {
  return showDialog<T>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.4),
    builder: (context) {
      return MonodashDialog(
        title: title,
        content: content,
        actions:
            actions ??
            [
              MonodashButton(
                label: 'Close',
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
      );
    },
  );
}
