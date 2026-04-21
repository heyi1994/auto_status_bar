import 'package:auto_status_bar/auto_status_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('StatusBarTheme', () {
    test('default darkTheme has dark status bar icons', () {
      const theme = StatusBarTheme();
      expect(theme.darkTheme.statusBarIconBrightness, Brightness.dark);
    });

    test('default lightTheme has light status bar icons', () {
      const theme = StatusBarTheme();
      expect(theme.lightTheme.statusBarIconBrightness, Brightness.light);
    });

    test('default darkTheme has transparent status bar color', () {
      const theme = StatusBarTheme();
      expect(theme.darkTheme.statusBarColor, Colors.transparent);
    });

    test('default lightTheme has transparent status bar color', () {
      const theme = StatusBarTheme();
      expect(theme.lightTheme.statusBarColor, Colors.transparent);
    });

    test('accepts custom overlay styles', () {
      const customDark = SystemUiOverlayStyle(
        statusBarColor: Colors.red,
        statusBarIconBrightness: Brightness.dark,
      );
      const customLight = SystemUiOverlayStyle(
        statusBarColor: Colors.blue,
        statusBarIconBrightness: Brightness.light,
      );

      const theme = StatusBarTheme(
        darkTheme: customDark,
        lightTheme: customLight,
      );

      expect(theme.darkTheme.statusBarColor, Colors.red);
      expect(theme.lightTheme.statusBarColor, Colors.blue);
    });

    test('default darkTheme navigation bar is white', () {
      const theme = StatusBarTheme();
      expect(theme.darkTheme.systemNavigationBarColor, Colors.white);
    });

    test('default lightTheme navigation bar is black', () {
      const theme = StatusBarTheme();
      expect(theme.lightTheme.systemNavigationBarColor, Colors.black);
    });
  });
}
