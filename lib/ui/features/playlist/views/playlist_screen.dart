import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../domain/models/playlist.dart';
import '../../../core/widgets/app_widgets.dart';
import '../view_models/playlist_view_model.dart';

/// Playlist detail: large gradient cover, metadata, play / shuffle controls and
/// a numbered track list. Pushed as a full-screen route.
class PlaylistScreen extends StatelessWidget {
  const PlaylistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final vm = context.watch<PlaylistViewModel>();
    final playlist = vm.playlist;

    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            pinned: true,
            expandedHeight: 340,
            foregroundColor: Colors.white,
            backgroundColor: playlist.gradientStart,
            leading: const BackButton(),
            actions: <Widget>[
              IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: _Header(playlist: playlist),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    playlist.title,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    playlist.description,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: <Widget>[
                      GradientCover(
                        start: scheme.primary,
                        end: scheme.tertiary,
                        size: 24,
                        radius: 12,
                        icon: Icons.verified,
                        iconSize: 14,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        playlist.curator,
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${playlist.followers} seguidores · '
                    '${playlist.trackCount} músicas · '
                    '${formatLongDuration(playlist.totalDuration)}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _ActionBar(vm: vm),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, i) {
                  final track = playlist.tracks[i];
                  return TrackTile(
                    index: i + 1,
                    title: track.title,
                    subtitle: track.artist,
                    duration: track.duration,
                    isExplicit: track.isExplicit,
                    isFavorite: track.isFavorite,
                    onTap: () {},
                  );
                },
                childCount: playlist.tracks.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.playlist});

  final Playlist playlist;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[
            playlist.gradientStart,
            playlist.gradientEnd,
            scheme.surface,
          ],
          stops: const <double>[0, 0.6, 1],
        ),
      ),
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 24, bottom: 8),
            child: GradientCover(
              start: playlist.gradientStart,
              end: playlist.gradientEnd,
              size: 190,
              radius: 20,
              icon: Icons.queue_music,
              iconSize: 64,
              shadow: true,
            ),
          ),
        ),
      ),
    );
  }
}

class _ActionBar extends StatelessWidget {
  const _ActionBar({required this.vm});

  final PlaylistViewModel vm;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: <Widget>[
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.favorite_border),
          color: scheme.onSurfaceVariant,
          iconSize: 28,
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.download_outlined),
          color: scheme.onSurfaceVariant,
          iconSize: 28,
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.person_add_alt),
          color: scheme.onSurfaceVariant,
          iconSize: 26,
        ),
        const Spacer(),
        IconButton(
          onPressed: vm.toggleShuffle,
          icon: const Icon(Icons.shuffle),
          color: vm.isShuffle ? scheme.primary : scheme.onSurfaceVariant,
          iconSize: 28,
        ),
        const SizedBox(width: 6),
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: scheme.primary,
            shape: BoxShape.circle,
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: scheme.primary.withValues(alpha: 0.4),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.play_arrow),
            color: scheme.onPrimary,
            iconSize: 34,
          ),
        ),
      ],
    );
  }
}
