import 'dart:ui';

import 'package:auto_status_bar/src/status_bar_observer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

import 'status_bar_theme.dart';

/// The core singleton that manages automatic status bar theme switching.
///
/// [AutoStatusBar] captures a low-resolution screenshot of the current screen,
/// analyzes the average luminance of the status bar region, and applies the
/// appropriate light or dark overlay style.
///
/// ## Quick start
///
/// ```dart
/// MaterialApp(
///   navigatorObservers: [AutoStatusBar.instance.observer],
///   builder: (context, child) {
///     return RepaintBoundary(
///       key: AutoStatusBar.instance.key,
///       child: child!,
///     );
///   },
///   home: const HomePage(),
/// );
/// ```
class AutoStatusBar {
  AutoStatusBar._();

  static final AutoStatusBar _instance = AutoStatusBar._();

  static final GlobalKey _key = GlobalKey();
  static final StatusBarObserver _observer = StatusBarObserver();

  /// Returns the singleton instance of [AutoStatusBar].
  static AutoStatusBar get instance => _instance;

  /// The [NavigatorObserver] that triggers automatic status bar refreshes
  /// on route transitions.
  ///
  /// Pass this to [MaterialApp.navigatorObservers] or
  /// [WidgetsApp.navigatorObservers].
  StatusBarObserver get observer => _observer;

  /// The [GlobalKey] that must be attached to a [RepaintBoundary] wrapping
  /// the app content.
  ///
  /// This key is used internally to locate the render object for screen
  /// capture.
  GlobalKey get key => _key;

  /// Replaces the current [StatusBarTheme] with a custom one.
  void setTheme(StatusBarTheme theme) {
    _theme = theme;
  }

  /// The current [StatusBarTheme] in use.
  StatusBarTheme get theme => _theme;

  StatusBarTheme _theme = StatusBarTheme();

  /// The luminance threshold (0–255) that separates bright from dark content.
  ///
  /// When the average luminance of the status bar region exceeds this value
  /// the background is considered bright and dark icons are applied; otherwise
  /// light icons are applied. Defaults to `128`.
  double get threshold => _threshold;
  double _threshold = 128;

  /// Updates the luminance threshold used to decide between dark and light
  /// status bar icons.
  ///
  /// [value] must be in the range 0–255 (inclusive). Values outside this range
  /// are clamped automatically.
  void setThreshold(double value) {
    _threshold = value.clamp(0, 255);
  }

  /// Captures the current screen content, analyzes the luminance of the
  /// status bar region, and applies the matching overlay style.
  ///
  /// This method is called automatically by [StatusBarObserver] on route
  /// changes. You can also call it manually after programmatic UI updates
  /// (e.g., theme changes or scroll events).
  Future<void> refresh() async {
    final context = _key.currentContext;
    if (context == null) return;
    final boundary = context.findRenderObject() as RenderRepaintBoundary?;
    final mediaQuery = MediaQuery.of(context);
    final statusHeight = mediaQuery.padding.top.clamp(20.0, 150.0);

    await WidgetsBinding.instance.endOfFrame;

    // Use a low capture ratio (20%) for better performance.
    const captureRatio = 0.2;
    final size = boundary!.size;
    if (size.isEmpty ||
        (size.width * captureRatio).ceil() < 1 ||
        (size.height * captureRatio).ceil() < 1) {
      return;
    }
    final captureImage = await boundary.toImage(pixelRatio: captureRatio);
    final byteData = await captureImage.toByteData(
      format: ImageByteFormat.rawRgba,
    );
    final bytes = byteData!.buffer.asUint8List();
    final imageWidth = captureImage.width;

    // Calculate how many pixel rows correspond to the status bar area.
    final statusRowCount = (statusHeight / captureRatio).ceil().clamp(
      1,
      captureImage.height,
    );
    var luminance = 0.0;
    var pixels = 0;

    // Iterate over every pixel in the status bar region.
    for (var y = 0; y < statusRowCount; y++) {
      for (var x = 0; x < imageWidth; x++) {
        final offset = (y * imageWidth + x) * 4;
        final r = bytes[offset];
        final g = bytes[offset + 1];
        final b = bytes[offset + 2];
        // Standard relative luminance (ITU-R BT.601), result in 0-255 range.
        luminance += 0.299 * r + 0.587 * g + 0.114 * b;
        pixels++;
      }
    }

    // If average luminance exceeds the threshold the background is bright,
    // so use dark icons.
    final avgLuminance = luminance / pixels;
    if (avgLuminance > _threshold) {
      setDarkTheme();
    } else {
      setLightTheme();
    }
  }

  /// Applies the dark overlay style (dark icons on a bright background).
  void setDarkTheme() {
    SystemChrome.setSystemUIOverlayStyle(_theme.darkTheme);
  }

  /// Applies the light overlay style (light icons on a dark background).
  void setLightTheme() {
    SystemChrome.setSystemUIOverlayStyle(_theme.lightTheme);
  }
}
