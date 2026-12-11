import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:animate_do/animate_do.dart';
import 'package:animate_do/src/types/animate_do_base.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Key placed on the child used in every test, so it can be located easily.
const Key childKey = Key('animated-child');

/// Short duration used by tests so animations complete quickly.
const Duration testDuration = Duration(milliseconds: 100);

/// Default numeric tolerance used when comparing animation values.
const double tolerance = 1e-3;

/// Simple, deterministic child for every animation under test.
Widget testChild() => const SizedBox(key: childKey, width: 10, height: 10);

/// Wraps [child] in a minimal `Directionality`.
Widget wrap(Widget child) {
  return Directionality(textDirection: TextDirection.ltr, child: child);
}

/// Every common parameter accepted by the animations (class and sugar
/// syntax). Specs map these into the concrete constructor / extension call.
class AnimParams {
  const AnimParams({
    this.key,
    this.duration = testDuration,
    this.delay = Duration.zero,
    this.curve = Curves.linear,
    this.animate = true,
    this.manualTrigger = false,
    this.infinite = false,
    this.loopDelay = Duration.zero,
    this.controller,
    this.onFinish,
    this.onLoop,
  });

  final Key? key;
  final Duration duration;
  final Duration delay;
  final Curve curve;
  final bool animate;
  final bool manualTrigger;
  final bool infinite;
  final Duration loopDelay;
  final AnimateDoControllerCallback? controller;
  final AnimateDoFinishCallback? onFinish;
  final AnimateDoLoopCallback? onLoop;
}

typedef SpecBuilder = Widget Function(Widget child, AnimParams p);
typedef DefaultBuilder = Widget Function(Widget child);
typedef VisualCheck = void Function(WidgetTester tester);
typedef PropsReader = Map<String, Object?> Function(Widget widget);

Map<String, Object?> _noProps(Widget widget) => const <String, Object?>{};

/// Describes one animation widget so the shared test runner can exercise it.
///
/// [build] and [extension] must produce equivalent widgets for the same
/// [AnimParams] (including the same animation-specific values such as
/// `from`), and [atStart] / [atEnd] must describe the visual state for the
/// widget produced by [build] when the controller is at `0` / `1` with a
/// linear curve.
class AnimationSpec {
  const AnimationSpec({
    required this.name,
    required this.type,
    required this.defaultDuration,
    required this.defaultCurve,
    required this.build,
    required this.buildDefault,
    required this.extension,
    required this.extensionDefault,
    required this.atStart,
    required this.atEnd,
    this.props = _noProps,
    this.hasCurve = true,
    this.supportsLoop = false,
    this.resetsOnReverse = false,
  });

  final String name;
  final Type type;
  final Duration defaultDuration;
  final Curve defaultCurve;
  final SpecBuilder build;
  final DefaultBuilder buildDefault;
  final SpecBuilder extension;
  final DefaultBuilder extensionDefault;
  final VisualCheck atStart;
  final VisualCheck atEnd;

  /// Reads the animation-specific properties (`from`, `to`, `spins`, ...).
  final PropsReader props;

  /// `false` for widgets whose curve is fixed (e.g. `ZoomInDown`).
  final bool hasCurve;

  /// `true` for widgets that accept `infinite`, `loopDelay` and `onLoop`.
  final bool supportsLoop;

  /// `true` for widgets whose state mixes in `ResetOnReverseAnimation`.
  final bool resetsOnReverse;
}

/// Finds the innermost stateful animation widget (works for both base
/// widgets and stateless convenience wrappers such as `FadeInDownBig`).
Finder findAnimateDoWidget() =>
    find.byWidgetPredicate((Widget w) => w is AnimateDoBaseWidget);

/// Returns the state of the animation currently on screen.
AnimateDoBaseState<AnimateDoBaseWidget> animateDoState(WidgetTester tester) {
  return tester.state<AnimateDoBaseState<AnimateDoBaseWidget>>(
    findAnimateDoWidget(),
  );
}

/// Returns the [AnimationController] of the animation currently on screen.
AnimationController controllerOf(WidgetTester tester) =>
    animateDoState(tester).controller;

/// Multiplies every `Transform` in the tree (outermost first).
Matrix4 combinedTransform(WidgetTester tester) {
  final Matrix4 result = Matrix4.identity();
  for (final Transform t in tester.widgetList<Transform>(find.byType(Transform))) {
    result.multiply(t.transform);
  }
  return result;
}

/// Multiplies the opacity of every `Opacity` and `FadeTransition` in the
/// tree (1 when none).
double combinedOpacity(WidgetTester tester) {
  double result = 1;
  for (final Opacity o in tester.widgetList<Opacity>(find.byType(Opacity))) {
    result *= o.opacity;
  }
  for (final FadeTransition f
      in tester.widgetList<FadeTransition>(find.byType(FadeTransition))) {
    result *= f.opacity.value;
  }
  return result;
}

/// Asserts the rendered visual state. Only the provided values are checked.
///
/// - [dx] / [dy]: translation of the combined transform.
/// - [scale]: uniform scale (`scaleX == scaleY`).
/// - [rotation]: rotation around Z, in radians (for un-scaled matrices).
/// - [identity]: the combined transform equals the identity matrix.
void expectVisual(
  WidgetTester tester, {
  double? opacity,
  double? dx,
  double? dy,
  double? scale,
  double? scaleX,
  double? scaleY,
  double? rotation,
  bool identity = false,
  double tol = tolerance,
}) {
  final Matrix4 m = combinedTransform(tester);
  if (opacity != null) {
    expect(combinedOpacity(tester), closeTo(opacity, tol), reason: 'opacity');
  }
  if (dx != null) {
    expect(m.entry(0, 3), closeTo(dx, tol), reason: 'translation x');
  }
  if (dy != null) {
    expect(m.entry(1, 3), closeTo(dy, tol), reason: 'translation y');
  }
  final double? sx = scaleX ?? scale;
  final double? sy = scaleY ?? scale;
  if (sx != null) {
    expect(m.entry(0, 0), closeTo(sx, tol), reason: 'scale x');
  }
  if (sy != null) {
    expect(m.entry(1, 1), closeTo(sy, tol), reason: 'scale y');
  }
  if (rotation != null) {
    expect(m.entry(0, 0), closeTo(math.cos(rotation), tol), reason: 'cos');
    expect(m.entry(1, 0), closeTo(math.sin(rotation), tol), reason: 'sin');
  }
  if (identity) {
    expectMatrixClose(m, Matrix4.identity(), tol: tol);
  }
}

/// Asserts that every entry of [actual] is close to [expected].
void expectMatrixClose(
  Matrix4 actual,
  Matrix4 expected, {
  double tol = tolerance,
}) {
  for (int row = 0; row < 4; row++) {
    for (int col = 0; col < 4; col++) {
      expect(
        actual.entry(row, col),
        closeTo(expected.entry(row, col), tol),
        reason: 'matrix entry ($row, $col)',
      );
    }
  }
}

/// Pumps [widget] driven manually, sets the controller to [value] and
/// returns the controller.
Future<AnimationController> pumpAtValue(
  WidgetTester tester,
  Widget Function(AnimateDoControllerCallback controller) builder,
  double value,
) async {
  AnimationController? controller;
  await tester.pumpWidget(
    wrap(builder((AnimationController c) => controller = c)),
  );
  controller!.value = value;
  await tester.pump();
  return controller!;
}

/// Asserts the blur sigma applied by the `ImageFiltered` on screen. A sigma
/// of `0` means the filter must be disabled.
void expectBlur(WidgetTester tester, double sigma) {
  final ImageFiltered filtered =
      tester.widget<ImageFiltered>(find.byType(ImageFiltered));
  if (sigma == 0) {
    expect(filtered.enabled, isFalse, reason: 'blur disabled');
    return;
  }
  expect(filtered.enabled, isTrue, reason: 'blur enabled');
  expect(
    filtered.imageFilter,
    ui.ImageFilter.blur(sigmaX: sigma, sigmaY: sigma, tileMode: TileMode.decal),
    reason: 'blur sigma',
  );
}

/// Size of [testChild], used to resolve clippers.
const Size testChildSize = Size(10, 10);

/// Visible rect of the `ClipRect` on screen, resolved for [testChildSize].
Rect revealedRect(WidgetTester tester) => tester
    .widget<ClipRect>(find.byType(ClipRect))
    .clipper!
    .getClip(testChildSize);

/// Bounds of the `ClipPath` on screen, resolved for [testChildSize].
Rect revealedPathBounds(WidgetTester tester) => tester
    .widget<ClipPath>(find.byType(ClipPath))
    .clipper!
    .getClip(testChildSize)
    .getBounds();

/// Asserts that every edge of [actual] is close to [expected].
void expectRectClose(Rect actual, Rect expected, {double tol = tolerance}) {
  expect(actual.left, closeTo(expected.left, tol), reason: 'left');
  expect(actual.top, closeTo(expected.top, tol), reason: 'top');
  expect(actual.right, closeTo(expected.right, tol), reason: 'right');
  expect(actual.bottom, closeTo(expected.bottom, tol), reason: 'bottom');
}
