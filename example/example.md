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

The same works with the extension syntax: `const Square().fadeInUp()`.

## More

- **Live gallery** with every animation: <https://klerith.github.io/animate_do_package/>
- **Full example app** (gallery + samples) to download and run:
  [`example/`](https://github.com/Klerith/animate_do_package/tree/master/example)
