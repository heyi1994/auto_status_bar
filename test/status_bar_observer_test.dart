import 'package:auto_status_bar/auto_status_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('StatusBarObserver', () {
    test('is a NavigatorObserver', () {
      final observer = StatusBarObserver();
      expect(observer, isA<NavigatorObserver>());
    });

    testWidgets('triggers refresh on push and pop', (tester) async {
      final observer = AutoStatusBar.instance.observer;

      await tester.pumpWidget(
        MaterialApp(
          navigatorObservers: [observer],
          builder: (context, child) {
            return AutoStatusBarCapturer(child: child!);
          },
          home: Builder(
            builder: (context) {
              return ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const Scaffold(
                        body: Text('Second Page'),
                      ),
                    ),
                  );
                },
                child: const Text('Go'),
              );
            },
          ),
        ),
      );

      // Push a new route.
      await tester.tap(find.text('Go'));
      await tester.pumpAndSettle();

      expect(find.text('Second Page'), findsOneWidget);

      // Pop the route.
      Navigator.of(tester.element(find.text('Second Page'))).pop();
      await tester.pumpAndSettle();

      expect(find.text('Go'), findsOneWidget);
    });
  });
}
