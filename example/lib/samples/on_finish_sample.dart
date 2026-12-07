import 'package:animate_do/animate_do.dart';
import 'package:material_ui/material_ui.dart';

import '../widgets/square.dart';

/// Staggers several animations with `delay` and logs every `onFinish`
/// callback, including the direction it finished in.
class OnFinishSample extends StatefulWidget {
  const OnFinishSample({super.key});

  @override
  State<OnFinishSample> createState() => _OnFinishSampleState();
}

class _OnFinishSampleState extends State<OnFinishSample> {
  static const List<String> _names = <String>[
    'FadeIn',
    'FadeInUp',
    'FadeInDown',
    'FadeInLeft',
    'FadeInRight',
  ];

  bool _animate = true;
  final List<String> _log = <String>[];

  void _onFinish(String name, AnimateDoDirection direction) {
    setState(() => _log.insert(0, '$name finished ${direction.name}'));
  }

  Widget _square(int index) {
    final String name = _names[index];
    final Duration delay = Duration(milliseconds: 300 * index);
    void onFinish(AnimateDoDirection d) => _onFinish(name, d);
    const Widget child = Square();
    return switch (index) {
      0 => FadeIn(
        animate: _animate,
        delay: delay,
        onFinish: onFinish,
        child: child,
      ),
      1 => FadeInUp(
        animate: _animate,
        delay: delay,
        onFinish: onFinish,
        child: child,
      ),
      2 => FadeInDown(
        animate: _animate,
        delay: delay,
        onFinish: onFinish,
        child: child,
      ),
      3 => FadeInLeft(
        animate: _animate,
        delay: delay,
        onFinish: onFinish,
        child: child,
      ),
      _ => FadeInRight(
        animate: _animate,
        delay: delay,
        onFinish: onFinish,
        child: child,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('onFinish + delay')),
      body: Column(
        children: <Widget>[
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              for (int i = 0; i < _names.length; i++) _square(i),
            ],
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () => setState(() => _animate = !_animate),
            icon: const Icon(Icons.swap_vert),
            label: Text('animate: $_animate'),
          ),
          const Divider(height: 32),
          Expanded(
            child: ListView.builder(
              itemCount: _log.length,
              itemBuilder: (BuildContext context, int i) => ListTile(
                dense: true,
                leading: const Icon(Icons.check_circle_outline),
                title: Text(_log[i]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
