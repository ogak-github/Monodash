import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:monodash/monodash.dart';

void main() {
  testWidgets('MonodashTheme default light', (tester) async {
    await tester.pumpWidget(
       MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) {
              final theme = MonodashTheme.of(context);
              return Text(
                'theme',
                style: theme.textStyle,
              );
            },
          ),
        ),
      ),
    );

    final text = tester.widget<Text>(find.text('theme'));
    expect(text.style?.color, Colors.black);
  });

  testWidgets('MonodashTheme respects dark mode', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MonodashTheme(
          data: MonodashThemeData.dark(),
          child: Scaffold(
            body: Builder(
              builder: (context) {
                final theme = MonodashTheme.of(context);
                return Text(
                  'theme',
                  style: theme.textStyle,
                );
              },
            ),
          ),
        ),
      ),
    );

    final theme = MonodashTheme.of(
      tester.element(find.byType(Scaffold)),
    );
    expect(theme.background, Colors.black);
    expect(theme.foreground, Colors.white);
  });

  testWidgets('MonodashButton renders and taps', (tester) async {
    var tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MonodashButton(
            label: 'Tap',
            onPressed: () => tapped = true,
          ),
        ),
      ),
    );

    expect(find.text('Tap'), findsOneWidget);
    await tester.tap(find.text('Tap'));
    expect(tapped, isTrue);
  });

  testWidgets('MonodashSurface draws dashed border', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: MonodashSurface(
            child: Text('surface'),
          ),
        ),
      ),
    );

    final customPaint = find.byWidgetPredicate(
      (widget) =>
          widget is CustomPaint &&
          widget.foregroundPainter is DashedBorderPainter,
    );

    expect(customPaint, findsOneWidget);
  });
}
