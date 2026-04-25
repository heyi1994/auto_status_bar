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

  /// An optional luminance threshold (0–255) for switching between dark and
  /// light status bar icons.
  ///
  /// Defaults to `128`. Increase the value to bias towards light icons;
  /// decrease to bias towards dark icons.
  final double? threshold;

  /// Creates an [AutoStatusBarCapturer].
  const AutoStatusBarCapturer({
    super.key,
    this.theme,
    this.threshold,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    if (theme != null) {
      AutoStatusBar.instance.setTheme(theme!);
    }
    if (threshold != null) {
      AutoStatusBar.instance.setThreshold(threshold!);
    }
    return RepaintBoundary(
      key: AutoStatusBar.instance.key,
      child: child,
    );
  }
}
