# animate_do

> A Flutter animation package inspired by [Animate.css](https://animate.style/), built with zero external dependencies.

[![Live demo](https://img.shields.io/badge/Live%20demo-Try%20it%20in%20your%20browser-67549B?logo=googlechrome&logoColor=white)](https://klerith.github.io/animate_do_package/)
[![pub version](https://img.shields.io/pub/v/animate_do)](https://pub.dev/packages/animate_do)
[![pub likes](https://img.shields.io/pub/likes/animate_do)](https://pub.dev/packages/animate_do/score)
[![pub points](https://img.shields.io/pub/points/animate_do)](https://pub.dev/packages/animate_do/score)
[![license](https://img.shields.io/github/license/Klerith/animate_do_package)](https://github.com/Klerith/animate_do_package/blob/master/LICENSE)
![Flutter](https://img.shields.io/badge/Flutter-%E2%89%A53.35-02569B?logo=flutter)
![Platforms](https://img.shields.io/badge/Platforms-iOS%20%7C%20Android%20%7C%20Web%20%7C%20Desktop-lightgrey)

### [▶ Try every animation live in your browser](https://klerith.github.io/animate_do_package/)

[![The example app: a gallery with every animation](https://raw.githubusercontent.com/Klerith/animate_do_package/master/screenshots/readme/gallery.gif 'Open the live gallery')](https://klerith.github.io/animate_do_package/)

---

## Getting Started

```bash
flutter pub add animate_do
```

```dart
import 'package:animate_do/animate_do.dart';

FadeInUp(child: const Text('Hello'));
// or
const Text('Hello').fadeInUp();
```

That's it: the text slides up while it fades in, as soon as it appears on screen.

Want to see every animation in action? Open the [live gallery](https://klerith.github.io/animate_do_package/) or run the [example app](#example-app).

---

## How It Works

Every animation is a widget that wraps a `child` and transforms it (opacity, translation, scale, rotation). The child is built once and never rebuilt by the animation, so you can wrap anything: a `Text`, an image, a whole card.

Each animation owns an `AnimationController` and runs this lifecycle:

```text
widget appears ── delay ──▶ plays forward ──▶ onFinish(forward)
                                 │
         animate: false ─────────┴──▶ plays backward ──▶ onFinish(backward)
         animate: true  ─────────────▶ plays forward again

infinite: true ──▶ forward ──▶ (loopDelay pause, onLoop) ──▶ forward ──▶ …
manualTrigger: true ──▶ nothing plays until you call controller.forward()
```

There are three families of animations:

- **Entrances** (`FadeIn*`, `BackIn*`, `BounceIn*`, `ElasticIn*`, `SlideIn*`, `FlipIn*`, `ZoomIn*`): the child starts hidden or off-place and ends in its normal position.
- **Exits** (`FadeOut*`, `BackOut*`, `ZoomOut`): the child starts visible and ends hidden.
- **Attention seekers** (`Bounce`, `Pulse`, `Swing`, `Tada`, …): the child starts and ends in its normal state; they can loop with `infinite`.

Every animation has two syntaxes that build the same widget:

![Class syntax and extension syntax](https://raw.githubusercontent.com/Klerith/animate_do_package/master/screenshots/readme/syntax.gif 'Two syntaxes')

```dart
// Class syntax
FadeInLeft(child: const Square())

// Extension (sugar) syntax
const Square().fadeInLeft()
```

---

## Common Properties

Every animation accepts these properties.

| Property        | Type                                 | Default         | Description                                                                                       |
| --------------- | ------------------------------------ | --------------- | ------------------------------------------------------------------------------------------------- |
| `key`           | `Key?`                               | `null`          | Optional widget key                                                                               |
| `child`         | `Widget`                             | **required**    | Widget to animate (only in the class syntax)                                                      |
| `duration`      | `Duration`                           | per animation   | Duration of one run (see the tables below)                                                        |
| `delay`         | `Duration`                           | `Duration.zero` | Delay before the animation starts                                                                 |
| `curve`         | `Curve`                              | per animation   | Easing curve                                                                                      |
| `animate`       | `bool`                               | `true`          | `true` plays forward, `false` plays backward; works with setState, Bloc, Provider, Riverpod, etc. |
| `manualTrigger` | `bool`                               | `false`         | Disables auto-play; requires the `controller` callback to drive the animation                     |
| `controller`    | `void Function(AnimationController)` | `null`          | Exposes the internal `AnimationController` for advanced control                                   |
| `onFinish`      | `void Function(AnimateDoDirection)`  | `null`          | Fired when a run completes, with the direction (`forward` / `backward`)                           |

Attention seekers also accept:

| Property    | Type              | Default         | Description                                                      |
| ----------- | ----------------- | --------------- | ---------------------------------------------------------------- |
| `infinite`  | `bool`            | `false`         | Loops the animation until the widget is disposed                 |
| `loopDelay` | `Duration`        | `Duration.zero` | Pause between iterations when `infinite` is `true`               |
| `onLoop`    | `void Function()` | `null`          | Fired on every iteration when `infinite` and `loopDelay` are set |

Properties can change after the first build, while the animation runs: new `from`, `curve`, `infinite`, `loopDelay` or callbacks are applied right away. See [Updating at runtime](#updating-at-runtime).

---

## Available Animations

Each table lists the class, its extension method, the default duration and the properties specific to that animation.

### Attention Seekers

![Attention seekers](https://raw.githubusercontent.com/Klerith/animate_do_package/master/screenshots/readme/attention_seekers.gif 'Attention seekers')

All of them support `infinite`, `loopDelay` and `onLoop`. `Breathe`, `Floating` and `Wave` start and end at rest with zero speed, so they loop seamlessly with `infinite: true`.

| Class         | Extension        | Duration | Specific properties        |
| ------------- | ---------------- | -------- | -------------------------- |
| `Bounce`      | `.bounce()`      | 1300 ms  | `from` (jump height in px) |
| `Breathe`     | `.breathe()`     | 2000 ms  | `to` (peak scale)          |
| `Dance`       | `.dance()`       | 1000 ms  |                            |
| `Flash`       | `.flash()`       | 1000 ms  |                            |
| `Floating`    | `.floating()`    | 2000 ms  | `from` (rise in px)        |
| `Glitch`      | `.glitch()`      | 400 ms   | `from` (max offset in px)  |
| `HeadShake`   | `.headShake()`   | 1000 ms  |                            |
| `HeartBeat`   | `.heartBeat()`   | 2500 ms  |                            |
| `Jello`       | `.jello()`       | 1200 ms  |                            |
| `JelloIn`     | `.jelloIn()`     | 800 ms   |                            |
| `Pulse`       | `.pulse()`       | 1000 ms  | `from`, `to` (scale)       |
| `Roulette`    | `.roulette()`    | 3500 ms  | `spins`                    |
| `RubberBand`  | `.rubberBand()`  | 2000 ms  |                            |
| `ShakeX`      | `.shakeX()`      | 1000 ms  | `from` (offset in px)      |
| `ShakeY`      | `.shakeY()`      | 1000 ms  | `from` (offset in px)      |
| `Spin`        | `.spin()`        | 1000 ms  | `spins`                    |
| `SpinPerfect` | `.spinPerfect()` | 1000 ms  | `spins`                    |
| `Swing`       | `.swing()`       | 1000 ms  |                            |
| `Tada`        | `.tada()`        | 1000 ms  |                            |
| `Wave`        | `.wave()`        | 1200 ms  | `angle` (radians)          |
| `Wobble`      | `.wobble()`      | 1000 ms  |                            |

### Fade In / Fade Out

![Fade in](https://raw.githubusercontent.com/Klerith/animate_do_package/master/screenshots/readme/fade_in.gif 'Fade in')

![Fade out](https://raw.githubusercontent.com/Klerith/animate_do_package/master/screenshots/readme/fade_out.gif 'Fade out')

`from` is the distance in pixels the child travels while fading. The `Big` variants travel much further.

| Class                                | Extension                                  | Duration |
| ------------------------------------ | ------------------------------------------ | -------- |
| `FadeIn` / `FadeOut`                 | `.fadeIn()` / `.fadeOut()`                 | 300 ms   |
| `FadeInDown` / `FadeOutDown`         | `.fadeInDown()` / `.fadeOutDown()`         | 800 ms   |
| `FadeInUp` / `FadeOutUp`             | `.fadeInUp()` / `.fadeOutUp()`             | 800 ms   |
| `FadeInLeft` / `FadeOutLeft`         | `.fadeInLeft()` / `.fadeOutLeft()`         | 800 ms   |
| `FadeInRight` / `FadeOutRight`       | `.fadeInRight()` / `.fadeOutRight()`       | 800 ms   |
| `FadeInDownBig` / `FadeOutDownBig`   | `.fadeInDownBig()` / `.fadeOutDownBig()`   | 1300 ms  |
| `FadeInUpBig` / `FadeOutUpBig`       | `.fadeInUpBig()` / `.fadeOutUpBig()`       | 1300 ms  |
| `FadeInLeftBig` / `FadeOutLeftBig`   | `.fadeInLeftBig()` / `.fadeOutLeftBig()`   | 1300 ms  |
| `FadeInRightBig` / `FadeOutRightBig` | `.fadeInRightBig()` / `.fadeOutRightBig()` | 1200 ms  |

### Back In / Back Out

![Back in and back out](https://raw.githubusercontent.com/Klerith/animate_do_package/master/screenshots/readme/back_in_out.gif 'Back in / Back out')

| Class                          | Extension                            | Duration | Specific properties      |
| ------------------------------ | ------------------------------------ | -------- | ------------------------ |
| `BackInDown` / `BackOutDown`   | `.backInDown()` / `.backOutDown()`   | 1200 ms  | `from` (in) / `to` (out) |
| `BackInUp` / `BackOutUp`       | `.backInUp()` / `.backOutUp()`       | 1200 ms  | `from` (in) / `to` (out) |
| `BackInLeft` / `BackOutLeft`   | `.backInLeft()` / `.backOutLeft()`   | 1200 ms  | `from`                   |
| `BackInRight` / `BackOutRight` | `.backInRight()` / `.backOutRight()` | 1200 ms  | `from` (in) / `to` (out) |

### Bounce / Elastic

![Bounce in and elastic in](https://raw.githubusercontent.com/Klerith/animate_do_package/master/screenshots/readme/bounce_elastic.gif 'Bounce in / Elastic in')

| Class                              | Extension                                | Duration (bounce / elastic) | Specific properties |
| ---------------------------------- | ---------------------------------------- | --------------------------- | ------------------- |
| `BounceIn` / `ElasticIn`           | `.bounceIn()` / `.elasticIn()`           | 750 ms / 1500 ms            |                     |
| `BounceInDown` / `ElasticInDown`   | `.bounceInDown()` / `.elasticInDown()`   | 1000 ms / 1500 ms           | `from`              |
| `BounceInUp` / `ElasticInUp`       | `.bounceInUp()` / `.elasticInUp()`       | 1000 ms / 1500 ms           | `from`              |
| `BounceInLeft` / `ElasticInLeft`   | `.bounceInLeft()` / `.elasticInLeft()`   | 1000 ms / 1500 ms           | `from`              |
| `BounceInRight` / `ElasticInRight` | `.bounceInRight()` / `.elasticInRight()` | 1000 ms / 1500 ms           | `from`              |

Exits, mirroring the bounce ins:

| Class            | Extension           | Duration | Specific properties |
| ---------------- | ------------------- | -------- | ------------------- |
| `BounceOut`      | `.bounceOut()`      | 750 ms   |                     |
| `BounceOutDown`  | `.bounceOutDown()`  | 1000 ms  | `from`              |
| `BounceOutUp`    | `.bounceOutUp()`    | 1000 ms  | `from`              |
| `BounceOutLeft`  | `.bounceOutLeft()`  | 1000 ms  | `from`              |
| `BounceOutRight` | `.bounceOutRight()` | 1000 ms  | `from`              |

### Slides, Flips and Zoom

![Slides, flips and zoom](https://raw.githubusercontent.com/Klerith/animate_do_package/master/screenshots/readme/slides_flips_zoom.gif 'Slides, flips and zoom')

Slides move the child without changing its opacity.

| Class           | Extension          | Duration | Specific properties                         |
| --------------- | ------------------ | -------- | ------------------------------------------- |
| `SlideInDown`   | `.slideDown()`     | 600 ms   | `from`                                      |
| `SlideInUp`     | `.slideUp()`       | 600 ms   | `from`                                      |
| `SlideInLeft`   | `.slideInLeft()`   | 600 ms   | `from`                                      |
| `SlideInRight`  | `.slideInRight()`  | 600 ms   | `from`                                      |
| `SlideOutDown`  | `.slideOutDown()`  | 600 ms   | `from` (distance)                           |
| `SlideOutUp`    | `.slideOutUp()`    | 600 ms   | `from` (distance)                           |
| `SlideOutLeft`  | `.slideOutLeft()`  | 600 ms   | `from` (distance)                           |
| `SlideOutRight` | `.slideOutRight()` | 600 ms   | `from` (distance)                           |
| `FlipInX`       | `.flipInX()`       | 800 ms   |                                             |
| `FlipInY`       | `.flipInY()`       | 800 ms   |                                             |
| `FlipOutX`      | `.flipOutX()`      | 800 ms   |                                             |
| `FlipOutY`      | `.flipOutY()`      | 800 ms   |                                             |
| `FlipX`         | `.flipX()`         | 800 ms   | `perspective`                               |
| `FlipY`         | `.flipY()`         | 800 ms   | `perspective`                               |
| `ZoomIn`        | `.zoomIn()`        | 800 ms   | `from` (scale reached at the end)           |
| `ZoomInDown`    | `.zoomInDown()`    | 1200 ms  | `from` (signed initial offset); fixed curve |
| `ZoomInUp`      | `.zoomInUp()`      | 1200 ms  | `from` (signed initial offset); fixed curve |
| `ZoomInLeft`    | `.zoomInLeft()`    | 1200 ms  | `from` (signed initial offset); fixed curve |
| `ZoomInRight`   | `.zoomInRight()`   | 1200 ms  | `from` (signed initial offset); fixed curve |
| `ZoomOut`       | `.zoomOut()`       | 800 ms   | `from` (scale reached at the end)           |
| `ZoomOutDown`   | `.zoomOutDown()`   | 1000 ms  | `from` (exit distance); fixed curve         |
| `ZoomOutUp`     | `.zoomOutUp()`     | 1000 ms  | `from` (exit distance); fixed curve         |
| `ZoomOutLeft`   | `.zoomOutLeft()`   | 1000 ms  | `from` (exit distance); fixed curve         |
| `ZoomOutRight`  | `.zoomOutRight()`  | 1000 ms  | `from` (exit distance); fixed curve         |

### Light Speed, Rotates and Specials

From Animate.css. Rotations pivot on the same corner Animate.css uses (center for `RotateIn` / `RotateOut`, bottom left for `*Left`, bottom right for `*Right`).

| Class                                      | Extension                                        | Duration | Specific properties |
| ------------------------------------------ | ------------------------------------------------ | -------- | ------------------- |
| `LightSpeedInLeft` / `LightSpeedInRight`   | `.lightSpeedInLeft()` / `.lightSpeedInRight()`   | 1000 ms  | `from` (distance)   |
| `LightSpeedOutLeft` / `LightSpeedOutRight` | `.lightSpeedOutLeft()` / `.lightSpeedOutRight()` | 800 ms   | `from` (distance)   |
| `RotateIn` / `RotateOut`                   | `.rotateIn()` / `.rotateOut()`                   | 1000 ms  |                     |
| `RotateInDownLeft` / `RotateOutDownLeft`   | `.rotateInDownLeft()` / `.rotateOutDownLeft()`   | 1000 ms  |                     |
| `RotateInDownRight` / `RotateOutDownRight` | `.rotateInDownRight()` / `.rotateOutDownRight()` | 1000 ms  |                     |
| `RotateInUpLeft` / `RotateOutUpLeft`       | `.rotateInUpLeft()` / `.rotateOutUpLeft()`       | 1000 ms  |                     |
| `RotateInUpRight` / `RotateOutUpRight`     | `.rotateInUpRight()` / `.rotateOutUpRight()`     | 1000 ms  |                     |
| `RollIn` / `RollOut`                       | `.rollIn()` / `.rollOut()`                       | 1000 ms  | `from` (distance)   |
| `Hinge`                                    | `.hinge()`                                       | 2000 ms  | `from` (fall in px) |
| `JackInTheBox`                             | `.jackInTheBox()`                                | 1000 ms  |                     |

### Modern

Effects beyond Animate.css, built only with Flutter widgets.

| Class                | Extension                  | Duration | Specific properties                                |
| -------------------- | -------------------------- | -------- | -------------------------------------------------- |
| `BlurIn` / `BlurOut` | `.blurIn()` / `.blurOut()` | 800 ms   | `blur` (sigma, default 10)                         |
| `PuffIn` / `PuffOut` | `.puffIn()` / `.puffOut()` | 800 ms   | `from` (scale, default 2), `blur` (default 4)      |
| `Pop`                | `.pop()`                   | 400 ms   | `overshoot` (peak scale, default 1.1)              |
| `TiltIn`             | `.tiltIn()`                | 800 ms   | `from` (X rotation in radians, default -60deg)     |
| `RevealIn`           | `.revealIn()`              | 700 ms   | `direction` (`AxisDirection`, default `right`)     |
| `CircularReveal`     | `.circularReveal()`        | 700 ms   | `center` (`Alignment`, default `center`)           |
| `Shimmer`            | `.shimmer()`               | 1500 ms  | `baseColor`, `highlightColor`; supports `infinite` |

`RevealIn` and `CircularReveal` only clip the child, so its layout size never changes. `Shimmer` paints over the child's own pixels: use `infinite: true` for a loading placeholder, or leave it off for a single shine.

### Text

`Typewriter` types the text of a `Text` child one character (grapheme) at a time. Characters not typed yet are laid out but transparent, so the size and line breaks stay the same during the animation.

| Class        | Extension (on `Text`) | Duration | Specific properties                      |
| ------------ | --------------------- | -------- | ---------------------------------------- |
| `Typewriter` | `.typewriter()`       | 1500 ms  | `cursor` (e.g. `'\|'`, empty by default) |

```dart
Typewriter(cursor: '|', child: const Text('Hello animate_do'))

// or
const Text('Hello animate_do').typewriter()
```

### Custom Animations

Move a widget relative to where it is laid out. Combine them with `delay` to build paths (see [Combining Animations](#combining-animations)).

| Class       | Extension      | Duration | Specific properties                        |
| ----------- | -------------- | -------- | ------------------------------------------ |
| `MoveTo`    | `.moveTo()`    | 300 ms   | `top`, `bottom`, `left`, `right`           |
| `MoveToArc` | `.moveToArc()` | 800 ms   | `top`, `bottom`, `left`, `right`, `upward` |

---

## Combining Animations

![Nested animations run together; delay sequences them](https://raw.githubusercontent.com/Klerith/animate_do_package/master/screenshots/readme/combining.gif 'Combining animations')

Each extension call wraps the previous widget, so nested animations **run at the same time**:

```dart
// Fades in while it bounces.
const Square().bounce().fadeIn()
```

To play them one after another, give the later ones a `delay`:

```dart
const Square()
  .moveTo(top: 90)
  .moveTo(right: 140, delay: const Duration(milliseconds: 600))
  .moveToArc(right: 140, bottom: 90, delay: const Duration(milliseconds: 1200))
  .fadeOut(delay: const Duration(milliseconds: 2300))
```

### Staggered lists

`staggered` wraps every widget of a list with an increasing `delay` (`initialDelay + index * interval`). It does not choose a layout, so use the result in a `Column`, `Row`, `Wrap`, `ListView`...

```dart
Column(
  children: <Widget>[a, b, c].staggered(
    (Widget child, Duration delay) => FadeInUp(delay: delay, child: child),
    interval: const Duration(milliseconds: 100),
  ),
)
```

---

## Triggering Animations

### Toggle with `animate`

![Toggling animate plays forward and backward](https://raw.githubusercontent.com/Klerith/animate_do_package/master/screenshots/readme/toggle.gif 'animate property')

Set `animate: true` to play forward, `animate: false` to play backward. Works with any state management solution. Keyframe-based attention seekers (`Bounce`, `Swing`, `Wobble`, `RubberBand`, `HeartBeat`, `Jello`) snap back to the start instead of playing their keyframes in reverse.

```dart
bool visible = true;

FadeInUp(animate: visible, child: const Square())
Swing(animate: visible, child: const Square())

// Later
setState(() => visible = !visible);
```

### Events: `onFinish` and staggered `delay`

![onFinish reports every run and its direction](https://raw.githubusercontent.com/Klerith/animate_do_package/master/screenshots/readme/on_finish.gif 'onFinish')

`onFinish` fires every time a run completes, with an `AnimateDoDirection` (`forward` or `backward`). Combine it with increasing delays to stagger a list.

```dart
for (int i = 0; i < 5; i++)
  FadeInUp(
    animate: visible,
    delay: Duration(milliseconds: 300 * i),
    onFinish: (direction) => debugPrint('item $i finished $direction'),
    child: const Square(),
  ),
```

### Loops: `infinite`, `loopDelay` and `onLoop`

![Loops with a pause between iterations](https://raw.githubusercontent.com/Klerith/animate_do_package/master/screenshots/readme/loops.gif 'infinite and loopDelay')

Attention seekers loop with `infinite: true`. Add `loopDelay` to pause between iterations; `onLoop` fires on every pause. Turning `infinite` off lets the current iteration finish and then stops.

```dart
HeartBeat(
  infinite: true,
  loopDelay: const Duration(milliseconds: 500),
  onLoop: () => debugPrint('beat'),
  child: const Icon(Icons.favorite),
)
```

### Manual Trigger

![Driving the controller from buttons](https://raw.githubusercontent.com/Klerith/animate_do_package/master/screenshots/readme/manual_trigger.gif 'Manual trigger')

Use `manualTrigger: true` together with the `controller` callback to drive the animation yourself: nothing plays until you call it.

```dart
class _MyWidgetState extends State<MyWidget> {
  late AnimationController bounceController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Bounce(
          manualTrigger: true,
          controller: (controller) => bounceController = controller,
          child: const Square(),
        ),
        FilledButton(
          onPressed: () => bounceController.forward(from: 0),
          child: const Text('Bounce'),
        ),
      ],
    );
  }
}
```

---

## Updating at runtime

When the parent rebuilds an animation with different values, the running animation adapts without restarting:

| Change                            | Behavior                                               |
| --------------------------------- | ------------------------------------------------------ |
| `from`, `to`, `curve`, `spins`, … | Applied right away, from the current progress          |
| `duration`                        | The current run continues with the new duration        |
| `onFinish`, `onLoop`              | The latest callback is the one invoked                 |
| `delay` (while waiting to start)  | The wait restarts with the new delay                   |
| `infinite: true → false`          | The current iteration finishes, then the animation stops |
| `infinite: false → true`          | The loop starts                                        |
| `loopDelay`                       | Applied from the next iteration (or the current pause) |

---

## Example App

The [`example`](https://github.com/Klerith/animate_do_package/tree/master/example) folder is a runnable Flutter app, deployed as the [live gallery](https://klerith.github.io/animate_do_package/), and every GIF in this README was recorded from it:

- **Gallery**: every animation grouped by category. Tap a tile to replay it.
- **Samples**: class vs sugar syntax, `animate` toggle, manual trigger, `onFinish` with staggered delays, and live-tunable loops.

```bash
cd example
flutter run                  # gallery app
flutter run -t example.dart  # minimal example
```

Every push to `master` that touches `lib/` or `example/` redeploys the live gallery (`.github/workflows/deploy-example.yml`).

The example app uses the standalone `material_ui` package and needs Flutter 3.47+. The package itself supports Flutter 3.35+.

To regenerate the GIFs after changing an animation (needs `ffmpeg`):

```bash
example/tool/readme_gifs/make_gifs.sh
```

---

If you find this package useful, consider leaving a like on [pub.dev](https://pub.dev/packages/animate_do). Feedback and suggestions are always welcome.
