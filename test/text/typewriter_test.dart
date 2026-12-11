import 'package:animate_do/animate_do.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/harness.dart';

const Key _textKey = Key('typed-text');
const TextStyle _style = TextStyle(fontSize: 20, color: Color(0xFF112233));

Text _text([String data = 'Hello']) =>
    Text(data, key: _textKey, style: _style, textAlign: TextAlign.center);

/// Spans rendered by the typewriter: typed part, optional cursor, hidden rest.
List<TextSpan> _spans(WidgetTester tester) {
  final Text text = tester.widget<Text>(find.byKey(_textKey));
  return (text.textSpan! as TextSpan).children!.cast<TextSpan>();
}

String _typed(WidgetTester tester) => _spans(tester).first.text!;

Future<AnimationController> _pumpAt(
  WidgetTester tester,
  double value, {
  String data = 'Hello',
  String cursor = '',
  Curve curve = Curves.linear,
}) =>
    pumpAtValue(
      tester,
      (AnimateDoControllerCallback c) => Typewriter(
        manualTrigger: true,
        controller: c,
        curve: curve,
        cursor: cursor,
        child: _text(data),
      ),
      value,
    );

void main() {
  group('Typewriter', () {
    test('defaults', () {
      final Typewriter w = Typewriter(child: _text());
      expect(w.duration, const Duration(milliseconds: 1500));
      expect(w.curve, Curves.linear);
      expect(w.cursor, '');
      expect(w.animate, isTrue);
    });

    test('sugar syntax on Text builds the same widget', () {
      void noop(AnimationController c) {}
      final Text child = _text();
      final Widget a = Typewriter(
        key: const Key('k'),
        duration: testDuration,
        delay: const Duration(milliseconds: 5),
        curve: Curves.easeIn,
        animate: false,
        manualTrigger: true,
        controller: noop,
        cursor: '|',
        child: child,
      );
      final Widget b = child.typewriter(
        key: const Key('k'),
        duration: testDuration,
        delay: const Duration(milliseconds: 5),
        curve: Curves.easeIn,
        animate: false,
        manualTrigger: true,
        controller: noop,
        cursor: '|',
      );
      expect(b, isA<Typewriter>());
      final Typewriter x = a as Typewriter;
      final Typewriter y = b as Typewriter;
      expect(y.key, x.key);
      expect(y.duration, x.duration);
      expect(y.delay, x.delay);
      expect(y.curve, x.curve);
      expect(y.animate, x.animate);
      expect(y.manualTrigger, x.manualTrigger);
      expect(y.controller, x.controller);
      expect(y.cursor, x.cursor);
      expect(y.child, same(child));
    });

    test('rejects Text.rich', () {
      expect(
        () => Typewriter(child: const Text.rich(TextSpan(text: 'x'))),
        throwsAssertionError,
      );
    });

    testWidgets('types nothing at 0, everything at 1', (WidgetTester tester) async {
      final AnimationController controller = await _pumpAt(tester, 0);
      expect(_typed(tester), '');
      expect(_spans(tester).last.text, 'Hello');
      controller.value = 1;
      await tester.pump();
      expect(_typed(tester), 'Hello');
      expect(_spans(tester).last.text, '');
    });

    testWidgets('reveals characters proportionally', (WidgetTester tester) async {
      await _pumpAt(tester, 0.4);
      expect(_typed(tester), 'He');
      expect(_spans(tester).last.text, 'llo');
    });

    testWidgets('pending characters are transparent but laid out', (WidgetTester tester) async {
      await _pumpAt(tester, 0.4);
      expect(_spans(tester).last.style!.color, const Color(0x00000000));
      final Size partial = tester.getSize(find.byKey(_textKey));
      await _pumpAt(tester, 1);
      expect(tester.getSize(find.byKey(_textKey)), partial);
    });

    testWidgets('keeps the Text properties and its key', (WidgetTester tester) async {
      await _pumpAt(tester, 0.5);
      final Text text = tester.widget<Text>(find.byKey(_textKey));
      expect(text.style, _style);
      expect(text.textAlign, TextAlign.center);
      expect(text.semanticsLabel, 'Hello');
    });

    testWidgets('counts grapheme clusters, not code units', (WidgetTester tester) async {
      await _pumpAt(tester, 0.5, data: '👍🏽ab👨‍👩‍👧z');
      expect(_typed(tester), '👍🏽ab');
    });

    testWidgets('shows the cursor only while typing', (WidgetTester tester) async {
      final AnimationController controller = await _pumpAt(tester, 0, cursor: '|');
      expect(_spans(tester).length, 2, reason: 'no cursor before starting');
      controller.value = 0.4;
      await tester.pump();
      expect(_spans(tester).map((TextSpan s) => s.text), <String>['He', '|', 'llo']);
      controller.value = 1;
      await tester.pump();
      expect(_spans(tester).length, 2, reason: 'no cursor once finished');
    });

    testWidgets('plays automatically and fires onFinish', (WidgetTester tester) async {
      AnimateDoDirection? finished;
      await tester.pumpWidget(
        wrap(
          Typewriter(
            duration: testDuration,
            onFinish: (AnimateDoDirection d) => finished = d,
            child: _text(),
          ),
        ),
      );
      expect(_typed(tester), '');
      await tester.pumpAndSettle();
      expect(_typed(tester), 'Hello');
      expect(finished, AnimateDoDirection.forward);
    });

    testWidgets('animate: false -> true types, true -> false erases', (WidgetTester tester) async {
      Widget build(bool animate) => wrap(
            Typewriter(duration: testDuration, animate: animate, child: _text()),
          );
      await tester.pumpWidget(build(false));
      await tester.pumpAndSettle();
      expect(_typed(tester), '');
      await tester.pumpWidget(build(true));
      await tester.pumpAndSettle();
      expect(_typed(tester), 'Hello');
      await tester.pumpWidget(build(false));
      await tester.pumpAndSettle();
      expect(_typed(tester), '');
    });

    testWidgets('picks up a new text on rebuild', (WidgetTester tester) async {
      final AnimationController controller = await _pumpAt(tester, 1);
      await tester.pumpWidget(
        wrap(
          Typewriter(
            manualTrigger: true,
            controller: (AnimationController c) {},
            child: _text('Bye'),
          ),
        ),
      );
      expect(controller.value, 1);
      expect(_typed(tester), 'Bye');
    });
  });
}
