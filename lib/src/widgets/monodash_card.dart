import 'package:flutter/material.dart';

import 'monodash_surface.dart';

class MonodashCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? height;

  const MonodashCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final card = SizedBox(
      width: width,
      height: height,
      child: MonodashSurface(
        padding: padding,
        child: child,
      ),
    );

    if (margin == null) return card;
    return Padding(padding: margin!, child: card);
  }
}
