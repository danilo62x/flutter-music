import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/widgets/app_widgets.dart';
import '../view_models/queue_view_model.dart';

/// Queue / up-next: the current track plus a reorderable list of upcoming
/// tracks. Pushed as a full-screen route.
class QueueScreen extends StatelessWidget {
  const QueueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final vm = context.watch<QueueViewModel>();
    final current = vm.current;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.keyboard_arrow_down),
        ),
        centerTitle: true,
        title: Column(
          children: <Widget>[
            Text(
              'FILA',
              style: theme.textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
                letterSpacing: 2,
              ),
            ),
            Text(
              current.album,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        actions: <Widget>[
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
            child: Text(
              'Tocando agora',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TrackTile(
              title: current.title,
              subtitle: current.artist,
              leadingStart: current.gradientStart,
              leadingEnd: current.gradientEnd,
              highlight: true,
              trailing: Icon(Icons.graphic_eq, color: scheme.primary),
            ),
          ),
          const Divider(height: 24, indent: 20, endIndent: 20),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 12, 4),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    'A seguir na fila',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: vm.toggleShuffle,
                  icon: const Icon(Icons.shuffle),
                  color:
                      vm.isShuffle ? scheme.primary : scheme.onSurfaceVariant,
                ),
                IconButton(
                  onPressed: vm.toggleRepeat,
                  icon: const Icon(Icons.repeat),
                  color: vm.isRepeat ? scheme.primary : scheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
          Expanded(
            child: ReorderableListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              buildDefaultDragHandles: false,
              itemCount: vm.upNext.length,
              onReorderItem: vm.reorder,
              itemBuilder: (context, i) {
                final track = vm.upNext[i];
                return Padding(
                  key: ValueKey<String>(track.id),
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: TrackTile(
                    title: track.title,
                    subtitle: '${track.artist} · ${track.album}',
                    leadingStart: track.gradientStart,
                    leadingEnd: track.gradientEnd,
                    isExplicit: track.isExplicit,
                    trailing: ReorderableDragStartListener(
                      index: i,
                      child: Icon(
                        Icons.drag_handle,
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
