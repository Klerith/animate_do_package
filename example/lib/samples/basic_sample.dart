import 'package:animate_do/animate_do.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/square.dart';

/// Every animation can be written with the class syntax
/// (`FadeInUp(child: ...)`) or the extension syntax (`child.fadeInUp()`).
/// Both produce the same widget.
class BasicSample extends StatefulWidget {
  const BasicSample({super.key});

  @override
  State<BasicSample> createState() => _BasicSampleState();
}

enum _Syntax { classes, extensions }

class _BasicSampleState extends State<BasicSample> {
  _Syntax _syntax = _Syntax.classes;

  @override
  Widget build(BuildContext context) {
    final bool classes = _syntax == _Syntax.classes;
    return Scaffold(
      appBar: AppBar(title: const Text('Basic usage')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SegmentedButton<_Syntax>(
              segments: const <ButtonSegment<_Syntax>>[
                ButtonSegment<_Syntax>(
                  value: _Syntax.classes,
                  label: Text('FadeInUp(child: …)'),
                ),
                ButtonSegment<_Syntax>(
                  value: _Syntax.extensions,
                  label: Text('child.fadeInUp()'),
                ),
              ],
              selected: <_Syntax>{_syntax},
              onSelectionChanged: (Set<_Syntax> s) =>
                  setState(() => _syntax = s.first),
            ),
            const SizedBox(height: 40),
            Row(
              // The key remounts the row so the animations replay.
              key: ValueKey<_Syntax>(_syntax),
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: classes
                  ? <Widget>[
                      const FadeInLeft(child: Square()),
                      const FadeInUp(child: Square()),
                      const FadeInDown(child: Square()),
                      const FadeInRight(child: Square()),
                    ]
                  : <Widget>[
                      const Square().fadeInLeft(),
                      const Square().fadeInUp(),
                      const Square().fadeInDown(),
                      const Square().fadeInRight(),
                    ],
            ),
          ],
        ),
      ),
    );
  }
}
