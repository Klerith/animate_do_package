// Minimal animate_do example. Run it with:
//   cd example && flutter run -t example.dart
//
// `package:flutter/material.dart` keeps this snippet working on every Flutter
// version supported by animate_do (3.35+). On Flutter 3.47+ you can import
// `package:material_ui/material_ui.dart` instead, like the gallery app in lib/.
// ignore_for_file: deprecated_member_use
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
