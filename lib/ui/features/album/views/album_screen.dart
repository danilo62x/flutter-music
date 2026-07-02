import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../domain/models/album.dart';
import '../../../core/widgets/app_widgets.dart';
import '../view_models/album_view_model.dart';

/// Album detail: gradient cover, artist / year metadata and a numbered track
/// list with durations. Pushed as a full-screen route.
class AlbumScreen extends StatelessWidget {
  const AlbumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final vm = context.watch<AlbumViewModel>();
    final album = vm.album;

    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            pinned: true,
            expandedHeight: 330,
            foregroundColor: Colors.white,
            backgroundColor: album.gradientStart,
            leading: const BackButton(),
            actions: <Widget>[
              IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: _Header(album: album),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    album.title,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 10),
                  InkWell(
                    onTap: () => context.push('/artist/ar1'),
                    borderRadius: BorderRadius.circular(20),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        GradientCover(
                          start: album.gradientStart,
                          end: album.gradientEnd,
                          size: 26,
                          radius: 13,
                          icon: Icons.person,
                          iconSize: 15,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          album.artist,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Álbum · ${album.year} · ${album.trackCount} músicas · '
                    '${formatLongDuration(album.totalDuration)}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _ActionBar(vm: vm),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, i) {
                  final track = album.tracks[i];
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
                childCount: album.tracks.length,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    '${album.year} · ${album.label}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Direitos reservados ao selo e artista.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.album});

  final Album album;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[
            album.gradientStart,
            album.gradientEnd,
            scheme.surface,
          ],
          stops: const <double>[0, 0.55, 1],
        ),
      ),
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 20, bottom: 4),
            child: GradientCover(
              start: album.gradientStart,
              end: album.gradientEnd,
              size: 200,
              radius: 12,
              icon: Icons.album,
              iconSize: 70,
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

  final AlbumViewModel vm;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: <Widget>[
        IconButton(
          onPressed: vm.toggleSaved,
          icon: Icon(vm.isSaved ? Icons.check_circle : Icons.add_circle_outline),
          color: vm.isSaved ? scheme.primary : scheme.onSurfaceVariant,
          iconSize: 30,
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.download_outlined),
          color: scheme.onSurfaceVariant,
          iconSize: 28,
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.share_outlined),
          color: scheme.onSurfaceVariant,
          iconSize: 26,
        ),
        const Spacer(),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.shuffle),
          color: scheme.onSurfaceVariant,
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
