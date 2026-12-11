import 'package:animate_do/animate_do.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/harness.dart';

void main() {
  group('staggered', () {
    final List<Widget> items = <Widget>[
      const SizedBox(key: Key('a')),
      const SizedBox(key: Key('b')),
      const SizedBox(key: Key('c')),
    ];

    test('passes each child with an increasing delay', () {
      final List<(Widget, Duration)> calls = <(Widget, Duration)>[];
      final List<Widget> result = items.staggered(
        (Widget child, Duration delay) {
          calls.add((child, delay));
          return child;
        },
        interval: const Duration(milliseconds: 50),
        initialDelay: const Duration(milliseconds: 200),
      );

      expect(result, items);
      expect(calls.map(((Widget, Duration) c) => c.$1), items);
      expect(calls.map(((Widget, Duration) c) => c.$2), const <Duration>[
        Duration(milliseconds: 200),
        Duration(milliseconds: 250),
        Duration(milliseconds: 300),
      ]);
    });

    test('defaults to a 100ms interval starting at zero', () {
      final List<Duration> delays = <Duration>[];
      items.staggered((Widget child, Duration delay) {
        delays.add(delay);
        return child;
      });
      expect(delays, const <Duration>[
        Duration.zero,
        Duration(milliseconds: 100),
        Duration(milliseconds: 200),
      ]);
    });

    test('returns a new list and leaves the original untouched', () {
      final List<Widget> result = items.staggered(
        (Widget child, Duration delay) => FadeIn(delay: delay, child: child),
      );
      expect(result, isNot(same(items)));
      expect(result.length, 3);
      expect(result.every((Widget w) => w is FadeIn), isTrue);
      expect(items.every((Widget w) => w is SizedBox), isTrue);
    });

    test('an empty list stays empty', () {
      expect(<Widget>[].staggered((Widget c, Duration d) => c), isEmpty);
    });

    testWidgets('items start one after another', (WidgetTester tester) async {
      await tester.pumpWidget(
        wrap(
          Column(
            children: items.staggered(
              (Widget child, Duration delay) =>
                  FadeIn(duration: testDuration, delay: delay, child: child),
              interval: testDuration,
            ),
          ),
        ),
      );

      List<double> opacities() => tester
          .widgetList<FadeTransition>(find.byType(FadeTransition))
          .map((FadeTransition f) => f.opacity.value)
          .toList();

      await tester.pump(const Duration(milliseconds: 1));
      await tester.pump(testDuration);
      expect(opacities()[0], 1);
      expect(opacities()[1], lessThan(1));
      expect(opacities()[2], 0);

      await tester.pumpAndSettle();
      expect(opacities(), <double>[1, 1, 1]);
    });
  });
}
