import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Defines the pair of [SystemUiOverlayStyle] themes used by [AutoStatusBar].
///
/// [darkTheme] is applied when the content behind the status bar is bright
/// (light background), so the status bar icons are drawn in dark color.
///
/// [lightTheme] is applied when the content behind the status bar is dark
/// (dark background), so the status bar icons are drawn in light color.
class StatusBarTheme {
  /// The overlay style used when the screen content is bright.
  ///
  /// Defaults to dark status bar icons on a transparent status bar,
  /// with a white navigation bar.
  final SystemUiOverlayStyle darkTheme;

  /// The overlay style used when the screen content is dark.
  ///
  /// Defaults to light status bar icons on a transparent status bar,
  /// with a black navigation bar.
  final SystemUiOverlayStyle lightTheme;

  /// Creates a [StatusBarTheme] with optional custom overlay styles.
  ///
  /// Both [darkTheme] and [lightTheme] have sensible defaults that cover
  /// the most common use cases.
  const StatusBarTheme({
    this.darkTheme = const SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
      statusBarColor: Colors.transparent,
      statusBarBrightness: Brightness.light,
      statusBarIconBrightness: Brightness.dark,
    ),
    this.lightTheme = const SystemUiOverlayStyle(
      systemNavigationBarColor: Colors.black,
      systemNavigationBarIconBrightness: Brightness.light,
      statusBarColor: Colors.transparent,
      statusBarBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.light,
    ),
  });
}
