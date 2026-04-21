import 'package:auto_status_bar/auto_status_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AutoStatusBar', () {
    test('instance returns a singleton', () {
      final a = AutoStatusBar.instance;
      final b = AutoStatusBar.instance;
      expect(identical(a, b), isTrue);
    });

    test('key is a GlobalKey', () {
      expect(AutoStatusBar.instance.key, isA<GlobalKey>());
    });

    test('observer is a StatusBarObserver', () {
      expect(AutoStatusBar.instance.observer, isA<StatusBarObserver>());
    });

    test('default theme is a StatusBarTheme', () {
      expect(AutoStatusBar.instance.theme, isA<StatusBarTheme>());
    });

    test('setTheme replaces the current theme', () {
      final original = AutoStatusBar.instance.theme;

      const customDark = SystemUiOverlayStyle(
        statusBarColor: Colors.red,
      );
      const customLight = SystemUiOverlayStyle(
        statusBarColor: Colors.blue,
      );
      final custom = StatusBarTheme(
        darkTheme: customDark,
        lightTheme: customLight,
      );

      AutoStatusBar.instance.setTheme(custom);
      expect(AutoStatusBar.instance.theme, same(custom));
      expect(AutoStatusBar.instance.theme.darkTheme.statusBarColor, Colors.red);

      // Restore original theme for other tests.
      AutoStatusBar.instance.setTheme(original);
    });

    test('refresh returns without error when key has no context', () async {
      // When no RepaintBoundary is attached, refresh should be a no-op.
      await AutoStatusBar.instance.refresh();
    });
  });

  group('AutoStatusBarCapturer', () {
    testWidgets('renders child inside a RepaintBoundary', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: AutoStatusBarCapturer(
            child: Text('Hello'),
          ),
        ),
      );

      expect(find.text('Hello'), findsOneWidget);
      expect(find.byType(RepaintBoundary), findsWidgets);
    });

    testWidgets('applies custom theme when provided', (tester) async {
      const customTheme = StatusBarTheme(
        darkTheme: SystemUiOverlayStyle(
          statusBarColor: Colors.orange,
        ),
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: AutoStatusBarCapturer(
            theme: customTheme,
            child: Text('Themed'),
          ),
        ),
      );

      expect(
        AutoStatusBar.instance.theme.darkTheme.statusBarColor,
        Colors.orange,
      );

      // Restore default theme.
      AutoStatusBar.instance.setTheme(StatusBarTheme());
    });
  });
}
