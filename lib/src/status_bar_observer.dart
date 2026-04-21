import 'package:auto_status_bar/src/auto_status_bar.dart';
import 'package:flutter/material.dart';

/// A [NavigatorObserver] that automatically refreshes the status bar style
/// whenever a route transition occurs.
///
/// It listens to push, pop, remove, and replace events. For [ModalRoute]s
/// it waits until the transition animation finishes before triggering a
/// refresh, so the analysis captures the final screen content rather than a
/// mid-animation frame.
///
/// Register this observer in your [MaterialApp]:
///
/// ```dart
/// MaterialApp(
///   navigatorObservers: [AutoStatusBar.instance.observer],
///   // ...
/// );
/// ```
class StatusBarObserver extends NavigatorObserver {
  final _instance = AutoStatusBar.instance;

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _handleRouteRemoved(route);
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _handleRouteAdded(route);
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    _handleRouteRemoved(route);
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    _handleRouteAdded(newRoute);
  }

  /// Handles a route being removed (pop / remove).
  ///
  /// If the route has an ongoing animation, waits for it to reach
  /// [AnimationStatus.dismissed] before refreshing.
  void _handleRouteRemoved(Route<dynamic>? route) {
    if (route is ModalRoute) {
      final status = route.animation!.status;

      if (status != AnimationStatus.dismissed) {
        // Ensure there are no duplicate listeners.
        route.animation!.removeStatusListener(_routeRemovedListener);
        route.animation!.addStatusListener(_routeRemovedListener);

        return;
      }
    }

    _instance.refresh();
  }

  /// Handles a route being added (push / replace).
  ///
  /// If the route has an ongoing animation, waits for it to reach
  /// [AnimationStatus.completed] before refreshing.
  void _handleRouteAdded(Route<dynamic>? route) {
    if (route is ModalRoute) {
      final status = route.animation!.status;

      if (status != AnimationStatus.completed) {
        // Ensure there are no duplicate listeners.
        route.animation!.removeStatusListener(_routeAddedListener);
        route.animation!.addStatusListener(_routeAddedListener);

        return;
      }
    }

    _instance.refresh();
  }

  void _routeRemovedListener(AnimationStatus status) {
    if (status == AnimationStatus.dismissed) {
      _instance.refresh();
    }
  }

  void _routeAddedListener(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      _instance.refresh();
    }
  }
}
