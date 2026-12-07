// Records the frames used to build the README GIFs.
//
// Not part of the regular test suite (it lives outside `test/`). Run it
// through `tool/readme_gifs/make_gifs.sh`, which also encodes the GIFs.
//
// Every frame is rendered by the real example widgets with a fake clock, so
// the output is deterministic and independent of the machine speed.

import 'dart:io';
import 'dart:ui' as ui;

// The base widget is not exported; the recorder only reads `duration`.
// ignore: implementation_imports
import 'package:animate_do/src/types/animate_do_base.dart';
import 'package:animate_do/animate_do.dart';
import 'package:animate_do_example/gallery/catalog.dart';
import 'package:animate_do_example/gallery/gallery_page.dart';
import 'package:animate_do_example/main.dart';
import 'package:animate_do_example/samples/basic_sample.dart';
import 'package:animate_do_example/samples/controller_sample.dart';
import 'package:animate_do_example/samples/loop_sample.dart';
import 'package:animate_do_example/samples/on_finish_sample.dart';
import 'package:animate_do_example/samples/toggle_sample.dart';
import 'package:animate_do_example/widgets/square.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// 25 fps.
const Duration _frame = Duration(milliseconds: 40);

/// Frames are rendered at 2x and downscaled by ffmpeg for crisp output.
const double _pixelRatio = 2;

const Size _phone = Size(390, 600);
const double _stripWidth = 760;
const double _tileSize = 112;
const double _tileGap = 8;
const double _stripPadding = 16;

final String _outDir =
    Platform.environment['GIF_FRAMES_DIR'] ?? 'build/readme_gif_frames';

final GlobalKey _captureKey = GlobalKey();
final ValueNotifier<Offset?> _touch = ValueNotifier<Offset?>(null);

Future<void> _loadFonts() async {
  final String? fontsDir = Platform.environment['FONTS_DIR'];
  if (fontsDir == null) {
    throw StateError('FONTS_DIR is not set. Use make_gifs.sh.');
  }
  Future<ByteData> font(String name) async =>
      ByteData.sublistView(File('$fontsDir/$name').readAsBytesSync());

  await (FontLoader('Roboto')
        ..addFont(font('Roboto-Regular.ttf'))
        ..addFont(font('Roboto-Medium.ttf'))
        ..addFont(font('Roboto-Bold.ttf')))
      .load();
  await (FontLoader(
    'MaterialIcons',
  )..addFont(font('MaterialIcons-Regular.otf'))).load();
}

/// Wraps [app] in the capture boundary plus the touch indicator overlay.
Widget _shell(Widget app) {
  return RepaintBoundary(
    key: _captureKey,
    child: Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        children: <Widget>[
          Positioned.fill(child: app),
          Positioned.fill(
            child: IgnorePointer(
              child: ValueListenableBuilder<Offset?>(
                valueListenable: _touch,
                builder: (BuildContext context, Offset? touch, _) {
                  if (touch == null) return const SizedBox.shrink();
                  return Stack(
                    children: <Widget>[
                      Positioned(
                        left: touch.dx - 22,
                        top: touch.dy - 22,
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: const Color(0x55000000),
                            border: Border.all(
                              color: const Color(0xccffffff),
                              width: 3,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _app(Widget home) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: buildTheme(),
    home: home,
  );
}

class _Recorder {
  _Recorder(this.tester, String name) : _dir = Directory('$_outDir/$name') {
    if (_dir.existsSync()) _dir.deleteSync(recursive: true);
    _dir.createSync(recursive: true);
  }

  final WidgetTester tester;
  final Directory _dir;
  int _count = 0;

  Future<void> _capture() async {
    final RenderRepaintBoundary boundary =
        _captureKey.currentContext!.findRenderObject()!
            as RenderRepaintBoundary;
    await tester.runAsync(() async {
      final ui.Image image = await boundary.toImage(pixelRatio: _pixelRatio);
      final ByteData? png = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );
      image.dispose();
      final String index = (_count++).toString().padLeft(5, '0');
      File('${_dir.path}/frame_$index.png')
          .writeAsBytesSync(png!.buffer.asUint8List());
    });
  }

  /// Advances the clock by [duration], capturing every frame.
  Future<void> play(Duration duration) async {
    final int frames = duration.inMilliseconds ~/ _frame.inMilliseconds;
    for (int i = 0; i < frames; i++) {
      await tester.pump(_frame);
      await _capture();
    }
  }

  /// Presses [finder] showing a touch indicator, like a screen recording.
  Future<void> tap(Finder finder) async {
    final Offset center = tester.getCenter(finder);
    _touch.value = center;
    await play(const Duration(milliseconds: 160));
    final TestGesture gesture = await tester.startGesture(center);
    await play(const Duration(milliseconds: 120));
    await gesture.up();
    await play(const Duration(milliseconds: 200));
    _touch.value = null;
  }

  /// Drags vertically by [dy] over [duration], showing the touch indicator.
  Future<void> drag(Offset from, double dy, Duration duration) async {
    final int frames = duration.inMilliseconds ~/ _frame.inMilliseconds;
    _touch.value = from;
    await play(const Duration(milliseconds: 120));
    final TestGesture gesture = await tester.startGesture(from);
    Offset position = from;
    for (int i = 0; i < frames; i++) {
      final Offset step = Offset(0, dy / frames);
      position += step;
      await gesture.moveBy(step);
      _touch.value = position;
      await tester.pump(_frame);
      await _capture();
    }
    await gesture.up();
    _touch.value = null;
  }
}

/// A titled grid of animation tiles, rendered as one GIF. Every tile
/// replays on its own as soon as its animation (plus a short pause) ends.
class _Strip {
  const _Strip(this.file, this.title, this.entries, this.length);

  final String file;
  final String title;
  final List<AnimationEntry> entries;

  /// Total length of the GIF.
  final Duration length;

  int get _perRow =>
      ((_stripWidth - 2 * _stripPadding + _tileGap) / (_tileSize + _tileGap))
          .floor();

  Size get size {
    final int rows = (entries.length / _perRow).ceil();
    final double height =
        _stripPadding * 2 + 40 + rows * _tileSize + (rows - 1) * _tileGap;
    return Size(_stripWidth, height);
  }

  Widget build(ValueListenable<Map<String, int>> epochs) {
    return _app(
      Builder(
        builder: (BuildContext context) {
          final ThemeData theme = Theme.of(context);
          return ColoredBox(
            color: theme.colorScheme.surface,
            child: Padding(
              padding: const EdgeInsets.all(_stripPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(
                    height: 40,
                    child: Text(title, style: theme.textTheme.titleLarge),
                  ),
                  ValueListenableBuilder<Map<String, int>>(
                    valueListenable: epochs,
                    builder: (_, Map<String, int> epoch, _) => Wrap(
                      spacing: _tileGap,
                      runSpacing: _tileGap,
                      children: <Widget>[
                        for (final AnimationEntry entry in entries)
                          SizedBox.square(
                            dimension: _tileSize,
                            child: AnimationTile(
                              key: ValueKey<String>(
                                '${entry.name}-${epoch[entry.name]}',
                              ),
                              entry: entry,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

List<AnimationEntry> _entries(List<String> categories) => <AnimationEntry>[
  for (final AnimationCategory c in catalog)
    if (categories.contains(c.title)) ...c.entries,
];

const Duration _short = Duration(milliseconds: 3200);

final List<_Strip> _strips = <_Strip>[
  _Strip(
    'attention_seekers',
    'Attention seekers',
    _entries(<String>['Attention seekers']),
    const Duration(milliseconds: 4800),
  ),
  _Strip('fade_in', 'Fade in', _entries(<String>['Fade in']), _short),
  _Strip('fade_out', 'Fade out', _entries(<String>['Fade out']), _short),
  _Strip(
    'back_in_out',
    'Back in / Back out',
    _entries(<String>['Back in', 'Back out']),
    _short,
  ),
  _Strip(
    'bounce_elastic',
    'Bounce in / Elastic in',
    _entries(<String>['Bounce in', 'Elastic in']),
    _short,
  ),
  _Strip(
    'slides_flips_zoom',
    'Slides, flips and zoom',
    _entries(<String>['Slides', 'Flips', 'Zoom']),
    _short,
  ),
];

/// Pause between two runs of the same tile.
const Duration _replayGap = Duration(milliseconds: 600);

/// Duration of the animation inside the tile with [key].
Duration _durationOf(WidgetTester tester, Key key) {
  final Finder animation = find.descendant(
    of: find.byKey(key),
    matching: find.byWidgetPredicate((Widget w) => w is AnimateDoBaseWidget),
  );
  return tester.widget<AnimateDoBaseWidget>(animation.first).duration;
}

/// Shows that nested animations run together and `delay` sequences them.
class _CombiningScene extends StatelessWidget {
  const _CombiningScene();

  static const Size size = Size(_stripWidth, 340);
  static const Duration length = Duration(milliseconds: 3400);

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return ColoredBox(
      color: theme.colorScheme.surface,
      child: Padding(
        padding: const EdgeInsets.all(_stripPadding),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Expanded(
              child: _Panel(
                title: 'Nested: same time',
                code: 'Square().bounce().fadeIn()\nSquare().spin().zoomIn()',
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    const Square(size: 44)
                        .bounce()
                        .fadeIn(duration: const Duration(milliseconds: 1200)),
                    const Square(size: 44).spin().zoomIn(),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _Panel(
                title: 'delay: one after another',
                code:
                    'Square()\n'
                    '  .moveTo(top: 90)\n'
                    '  .moveTo(right: 140, delay: 600ms)\n'
                    '  .moveToArc(right: 140, bottom: 90, delay: 1200ms)\n'
                    '  .fadeOut(delay: 2300ms)',
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Stack(
                    children: <Widget>[
                      Positioned(
                        left: 0,
                        bottom: 0,
                        child: const Square(size: 28)
                            .moveTo(
                              top: 90,
                              duration: const Duration(milliseconds: 500),
                            )
                            .moveTo(
                              right: 140,
                              delay: const Duration(milliseconds: 600),
                              duration: const Duration(milliseconds: 500),
                            )
                            .moveToArc(
                              right: 140,
                              bottom: 90,
                              delay: const Duration(milliseconds: 1200),
                            )
                            .fadeOut(delay: const Duration(milliseconds: 2300)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Panel extends StatelessWidget {
  const _Panel({required this.title, required this.code, required this.child});

  final String title;
  final String code;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Card.outlined(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(title, style: theme.textTheme.titleMedium),
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                code,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w500,
                  height: 1.4,
                ),
              ),
            ),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}

void _setSize(WidgetTester tester, Size size) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.reset);
}

/// Shadows are disabled by default in tests; enable them for nicer frames
/// and restore the flag before the test ends (the framework checks it).
Future<void> _withShadows(Future<void> Function() body) async {
  debugDisableShadows = false;
  try {
    await body();
  } finally {
    debugDisableShadows = true;
  }
}

void main() {
  setUpAll(_loadFonts);

  for (final _Strip strip in _strips) {
    testWidgets('strip: ${strip.file}', (WidgetTester tester) async {
      _setSize(tester, strip.size);
      await _withShadows(() async {
        final _Recorder rec = _Recorder(tester, strip.file);
        final ValueNotifier<Map<String, int>> epochs =
            ValueNotifier<Map<String, int>>(<String, int>{
              for (final AnimationEntry e in strip.entries) e.name: 0,
            });
        await tester.pumpWidget(_shell(strip.build(epochs)));

        // When each tile has to replay, measured from the start.
        final Map<String, Duration> next = <String, Duration>{
          for (final AnimationEntry e in strip.entries)
            e.name:
                _durationOf(tester, ValueKey<String>('${e.name}-0')) +
                _replayGap,
        };

        Duration elapsed = Duration.zero;
        while (elapsed < strip.length) {
          for (final AnimationEntry e in strip.entries) {
            if (elapsed >= next[e.name]!) {
              final int epoch = epochs.value[e.name]! + 1;
              epochs.value = <String, int>{...epochs.value, e.name: epoch};
              final Duration d = _durationOf(
                tester,
                ValueKey<String>('${e.name}-${epoch - 1}'),
              );
              next[e.name] = elapsed + d + _replayGap;
            }
          }
          await rec.play(_frame);
          elapsed += _frame;
        }
        await tester.pumpWidget(const SizedBox.shrink());
      });
    });
  }

  testWidgets('combining', (WidgetTester tester) async {
    _setSize(tester, _CombiningScene.size);
    await _withShadows(() async {
      final _Recorder rec = _Recorder(tester, 'combining');
      await tester.pumpWidget(_shell(_app(const _CombiningScene())));
      await rec.play(_CombiningScene.length);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  });

  testWidgets('gallery', (WidgetTester tester) async {
    _setSize(tester, const Size(390, 780));
    await _withShadows(() async {
      final _Recorder rec = _Recorder(tester, 'gallery');
      await tester.pumpWidget(_shell(const AnimateDoExampleApp()));
      await rec.play(const Duration(milliseconds: 2600));
      await rec.drag(
        const Offset(195, 600),
        -420,
        const Duration(milliseconds: 700),
      );
      await rec.play(const Duration(milliseconds: 1400));
      await rec.tap(find.byTooltip('Replay all'));
      await rec.play(const Duration(milliseconds: 1800));
      await tester.pumpWidget(const SizedBox.shrink());
    });
  });

  testWidgets('sample: syntax', (WidgetTester tester) async {
    _setSize(tester, _phone);
    await _withShadows(() async {
      final _Recorder rec = _Recorder(tester, 'syntax');
      await tester.pumpWidget(_shell(_app(const BasicSample())));
      await rec.play(const Duration(milliseconds: 1400));
      await rec.tap(find.text('child.fadeInUp()'));
      await rec.play(const Duration(milliseconds: 1400));
      await rec.tap(find.text('FadeInUp(child: …)'));
      await rec.play(const Duration(milliseconds: 1000));
    });
  });

  testWidgets('sample: toggle', (WidgetTester tester) async {
    _setSize(tester, _phone);
    await _withShadows(() async {
      final _Recorder rec = _Recorder(tester, 'toggle');
      await tester.pumpWidget(_shell(_app(const ToggleSample())));
      await rec.play(const Duration(milliseconds: 1400));
      await rec.tap(find.text('Toggle animation'));
      await rec.play(const Duration(milliseconds: 1400));
      await rec.tap(find.text('Toggle animation'));
      await rec.play(const Duration(milliseconds: 1400));
    });
  });

  testWidgets('sample: manual trigger', (WidgetTester tester) async {
    _setSize(tester, _phone);
    await _withShadows(() async {
      final _Recorder rec = _Recorder(tester, 'manual_trigger');
      await tester.pumpWidget(_shell(_app(const ControllerSample())));
      await rec.play(const Duration(milliseconds: 600));
      await rec.tap(find.text('Bounce'));
      await rec.play(const Duration(milliseconds: 1400));
      await rec.tap(find.text('Flip forward'));
      await rec.play(const Duration(milliseconds: 1000));
      await rec.tap(find.text('Flip reverse'));
      await rec.play(const Duration(milliseconds: 1000));
    });
  });

  testWidgets('sample: onFinish', (WidgetTester tester) async {
    _setSize(tester, _phone);
    await _withShadows(() async {
      final _Recorder rec = _Recorder(tester, 'on_finish');
      await tester.pumpWidget(_shell(_app(const OnFinishSample())));
      await rec.play(const Duration(milliseconds: 2400));
      await rec.tap(find.textContaining('animate:'));
      await rec.play(const Duration(milliseconds: 2400));
      await rec.play(const Duration(milliseconds: 600));
    });
  });

  testWidgets('sample: loops', (WidgetTester tester) async {
    _setSize(tester, _phone);
    await _withShadows(() async {
      final _Recorder rec = _Recorder(tester, 'loops');
      await tester.pumpWidget(_shell(_app(const LoopSample())));
      await rec.play(const Duration(milliseconds: 6000));
      await rec.tap(find.text('infinite'));
      await rec.play(const Duration(milliseconds: 2600));
      await tester.pumpWidget(const SizedBox.shrink());
    });
  });
}
