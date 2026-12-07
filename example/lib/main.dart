import 'package:material_ui/material_ui.dart';

import 'gallery/gallery_page.dart';
import 'samples/samples_page.dart';

void main() => runApp(const AnimateDoExampleApp());

const Color _seed = Color(0xff67549B);

/// Theme shared by the app (and the README GIF recorder in `tool/`).
ThemeData buildTheme([Brightness brightness = Brightness.light]) {
  return ThemeData(colorSchemeSeed: _seed, brightness: brightness);
}

class AnimateDoExampleApp extends StatelessWidget {
  const AnimateDoExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'animate_do',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      darkTheme: buildTheme(Brightness.dark),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _tab,
        children: const <Widget>[GalleryPage(), SamplesPage()],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (int i) => setState(() => _tab = i),
        destinations: const <Widget>[
          NavigationDestination(icon: Icon(Icons.grid_view), label: 'Gallery'),
          NavigationDestination(icon: Icon(Icons.list), label: 'Samples'),
        ],
      ),
    );
  }
}
