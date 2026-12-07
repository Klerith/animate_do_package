import 'package:animate_do_example/gallery/catalog.dart';
import 'package:animate_do_example/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('gallery renders and every sample opens', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const AnimateDoExampleApp());
    await tester.pumpAndSettle();
    expect(find.text('animate_do gallery'), findsOneWidget);
    expect(find.text(catalog.first.entries.first.name), findsOneWidget);

    await tester.tap(find.text('Samples'));
    await tester.pumpAndSettle();

    for (final String title in <String>[
      'Basic usage',
      'Toggle with animate',
      'Manual trigger',
      'onFinish + delay',
    ]) {
      await tester.tap(find.text(title));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: title);
      await tester.pageBack();
      await tester.pumpAndSettle();
    }

    // The loop sample never settles (infinite animations), so pump a while.
    await tester.tap(find.text('infinite + loopDelay'));
    for (int i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(tester.takeException(), isNull);
    expect(find.text('infinite'), findsOneWidget);

    // Turning `infinite` off lets every loop finish, so the screen settles.
    await tester.tap(find.text('infinite'));
    await tester.pumpAndSettle();
    expect(find.textContaining('onLoop calls:'), findsOneWidget);
  });

  test('catalog has no duplicated names', () {
    final List<String> names = <String>[
      for (final AnimationCategory c in catalog)
        for (final AnimationEntry e in c.entries) e.name,
    ];
    expect(names.toSet().length, names.length);
  });
}
