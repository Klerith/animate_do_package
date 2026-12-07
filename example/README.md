# animate_do example

**Try every animation live in your browser: <https://klerith.github.io/animate_do_package/>**

## Minimal example

```dart
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      theme: ThemeData.light(useMaterial3: true),
      home: const Scaffold(
        body: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              FadeInLeft(child: Square()),
              FadeInUp(child: Square()),
              FadeInDown(child: Square()),
              FadeInRight(child: Square()),
            ],
          ),
        ),
      ),
    );
  }
}

class Square extends StatelessWidget {
  const Square({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      color: Colors.blueAccent,
    );
  }
}
```

Source: [`example.dart`](https://github.com/Klerith/animate_do_package/blob/master/example/example.dart).
Run it with `flutter run -t example.dart` from this folder.

## Gallery app

The rest of this folder is a full app with every animation of
[animate_do](https://pub.dev/packages/animate_do) (the one deployed to the
live demo above):

- **Gallery**: every animation in the package, grouped by category. Tap a tile
  to replay it, or use the replay button in the app bar to replay all of them.
- **Samples**: focused screens for the most common use cases:
  - Basic usage: class syntax vs extension syntax.
  - Toggle with `animate`.
  - Manual trigger with the `AnimationController`.
  - `onFinish` + staggered `delay`.
  - `infinite` + `loopDelay` + `onLoop`, changed while running.

## Run

```bash
cd example
flutter run                  # gallery app, any device
flutter run -d chrome        # gallery app, web
flutter run -t example.dart  # minimal example
```

The example uses the standalone `material_ui` package, so it needs
Flutter 3.47+. The `animate_do` package itself supports Flutter 3.35+.

## README GIFs

Every GIF in the package README is recorded from this app by
`tool/readme_gifs/record_test.dart`: it pumps the real widgets frame by frame
with a fake clock (deterministic output) and `make_gifs.sh` encodes the frames
with ffmpeg into `../screenshots/readme/`.

```bash
tool/readme_gifs/make_gifs.sh            # record and encode every GIF
tool/readme_gifs/make_gifs.sh toggle     # re-encode only some of them
```
