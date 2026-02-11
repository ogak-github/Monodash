import 'package:flutter/material.dart';

class MonodashThemeData {
  final Color background;
  final Color foreground;
  final Color border;
  final double strokeWidth;
  final double dashLength;
  final double gapLength;
  final BorderRadius borderRadius;
  final double padding;
  final TextStyle textStyle;

  const MonodashThemeData({
    required this.background,
    required this.foreground,
    required this.border,
    required this.strokeWidth,
    required this.dashLength,
    required this.gapLength,
    required this.borderRadius,
    required this.padding,
    required this.textStyle,
  });

  factory MonodashThemeData.light() {
    return MonodashThemeData(
      background: Colors.white,
      foreground: Colors.black,
      border: Colors.black,
      strokeWidth: 1.5,
      dashLength: 6,
      gapLength: 4,
      borderRadius: BorderRadius.circular(12),
      padding: 12,
      textStyle: const TextStyle(
        color: Colors.black,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  factory MonodashThemeData.dark() {
    return MonodashThemeData(
      background: Colors.black,
      foreground: Colors.white,
      border: Colors.white,
      strokeWidth: 1.5,
      dashLength: 6,
      gapLength: 4,
      borderRadius: BorderRadius.circular(12),
      padding: 12,
      textStyle: const TextStyle(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  MonodashThemeData copyWith({
    Color? background,
    Color? foreground,
    Color? border,
    double? strokeWidth,
    double? dashLength,
    double? gapLength,
    BorderRadius? borderRadius,
    double? padding,
    TextStyle? textStyle,
  }) {
    return MonodashThemeData(
      background: background ?? this.background,
      foreground: foreground ?? this.foreground,
      border: border ?? this.border,
      strokeWidth: strokeWidth ?? this.strokeWidth,
      dashLength: dashLength ?? this.dashLength,
      gapLength: gapLength ?? this.gapLength,
      borderRadius: borderRadius ?? this.borderRadius,
      padding: padding ?? this.padding,
      textStyle: textStyle ?? this.textStyle,
    );
  }
}

class MonodashTheme extends InheritedWidget {
  final MonodashThemeData data;

  const MonodashTheme({
    super.key,
    required this.data,
    required super.child,
  });

  static MonodashThemeData of(BuildContext context) {
    final theme = context.dependOnInheritedWidgetOfExactType<MonodashTheme>();
    return theme?.data ?? MonodashThemeData.light();
  }

  @override
  bool updateShouldNotify(MonodashTheme oldWidget) {
    return data != oldWidget.data;
  }
}
