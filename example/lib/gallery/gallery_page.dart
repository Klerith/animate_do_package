import 'package:material_ui/material_ui.dart';

import '../widgets/square.dart';
import 'catalog.dart';

/// Shows every animation of the package, grouped by category.
///
/// Tap a tile to replay its animation, or use the app bar button to replay
/// every visible animation at once.
class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  /// Bumped to remount (and therefore replay) every tile.
  int _epoch = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('animate_do gallery'),
        actions: <Widget>[
          IconButton(
            tooltip: 'Replay all',
            icon: const Icon(Icons.replay),
            onPressed: () => setState(() => _epoch++),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: <Widget>[
          for (final AnimationCategory category in catalog) ...<Widget>[
            SliverToBoxAdapter(
              child: ListTile(
                leading: Icon(category.icon),
                title: Text(
                  category.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                trailing: Text('${category.entries.length}'),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 16),
              sliver: SliverGrid.extent(
                maxCrossAxisExtent: 140,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                children: <Widget>[
                  for (final AnimationEntry entry in category.entries)
                    AnimationTile(
                      key: ValueKey<String>('${entry.name}-$_epoch'),
                      entry: entry,
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Tile that plays one [AnimationEntry]. Tap it to replay the animation.
class AnimationTile extends StatefulWidget {
  const AnimationTile({super.key, required this.entry});

  final AnimationEntry entry;

  @override
  State<AnimationTile> createState() => _AnimationTileState();
}

class _AnimationTileState extends State<AnimationTile> {
  int _plays = 0;

  @override
  Widget build(BuildContext context) {
    return Card.outlined(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => setState(() => _plays++),
        child: Column(
          children: <Widget>[
            Expanded(
              child: ClipRect(
                child: Center(
                  child: KeyedSubtree(
                    key: ValueKey<int>(_plays),
                    child: widget.entry.builder(const Square(size: 40)),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(6),
              child: Text(
                widget.entry.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
