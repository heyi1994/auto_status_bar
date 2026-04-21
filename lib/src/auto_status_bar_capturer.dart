import 'package:auto_status_bar/src/auto_status_bar.dart';
import 'package:auto_status_bar/src/status_bar_theme.dart';
import 'package:flutter/material.dart';

/// A convenience widget that wraps its [child] in a [RepaintBoundary] keyed
/// with [AutoStatusBar.instance.key].
///
/// Place this at the root of your widget tree (e.g., in [MaterialApp.builder])
/// so that [AutoStatusBar] can capture screen content for luminance analysis.
///
/// An optional [theme] can be provided to override the default
/// [StatusBarTheme].
///
/// ```dart
/// MaterialApp(
///   navigatorObservers: [AutoStatusBar.instance.observer],
///   builder: (context, child) {
///     return AutoStatusBarCapturer(child: child!);
///   },
///   home: const HomePage(),
/// );
/// ```
class AutoStatusBarCapturer extends StatelessWidget {
  /// The widget below this widget in the tree.
  final Widget child;

  /// An optional custom [StatusBarTheme] to apply.
  ///
  /// If provided, it will be set on [AutoStatusBar.instance] when the widget
  /// is built.
  final StatusBarTheme? theme;

  /// Creates an [AutoStatusBarCapturer].
  const AutoStatusBarCapturer({super.key, this.theme, required this.child});

  @override
  Widget build(BuildContext context) {
    if (theme != null) {
      AutoStatusBar.instance.setTheme(theme!);
    }
    return RepaintBoundary(
      key: AutoStatusBar.instance.key,
      child: child,
    );
  }
}
