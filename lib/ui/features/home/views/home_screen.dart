import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../domain/models/album.dart';
import '../../../../domain/models/playlist.dart';
import '../../../core/widgets/app_widgets.dart';
import '../view_models/home_view_model.dart';

/// Home / library tab: greeting, quick tiles, recently played, made-for-you
/// and new releases. Rendered as the body of the navigation shell.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final vm = context.watch<HomeViewModel>();

    return CustomScrollView(
      slivers: <Widget>[
        SliverAppBar(
          pinned: true,
          titleSpacing: 20,
          title: Row(
            children: <Widget>[
              GradientCover(
                start: scheme.primary,
                end: scheme.tertiary,
                size: 36,
                radius: 18,
                icon: Icons.person,
                iconSize: 20,
              ),
              const SizedBox(width: 12),
              Text(
                vm.greeting,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          actions: <Widget>[
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.history),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.settings_outlined),
            ),
            const SizedBox(width: 8),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          sliver: SliverList(
            delegate: SliverChildListDelegate(<Widget>[
              const _FilterChips(),
              const SizedBox(height: 16),
              _QuickGrid(playlists: vm.recent),
              const SizedBox(height: 28),
              SectionHeader(
                title: 'Feito para você',
                actionLabel: 'Ver tudo',
                onAction: () {},
              ),
              const SizedBox(height: 12),
              _PlaylistRow(playlists: vm.madeForYou),
              const SizedBox(height: 28),
              SectionHeader(
                title: 'Tocadas recentemente',
                actionLabel: 'Ver tudo',
                onAction: () {},
              ),
              const SizedBox(height: 12),
              _PlaylistRow(playlists: vm.recent),
              const SizedBox(height: 28),
              SectionHeader(
                title: 'Novos lançamentos',
                actionLabel: 'Ver tudo',
                onAction: () {},
              ),
              const SizedBox(height: 12),
              _AlbumRow(albums: vm.newReleases),
            ]),
          ),
        ),
      ],
    );
  }
}

class _FilterChips extends StatelessWidget {
  const _FilterChips();

  @override
  Widget build(BuildContext context) {
    final labels = <String>['Tudo', 'Música', 'Podcasts', 'Ao vivo'];
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: labels.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, i) => ChoiceChip(
          label: Text(labels[i]),
          selected: i == 0,
          onSelected: (_) {},
        ),
      ),
    );
  }
}

class _QuickGrid extends StatelessWidget {
  const _QuickGrid({required this.playlists});

  final List<Playlist> playlists;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth > 640 ? 3 : 2;
        const spacing = 12.0;
        final tileWidth =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: <Widget>[
            for (final p in playlists)
              SizedBox(
                width: tileWidth,
                child: _QuickTile(playlist: p),
              ),
          ],
        );
      },
    );
  }
}

class _QuickTile extends StatelessWidget {
  const _QuickTile({required this.playlist});

  final Playlist playlist;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Material(
      color: scheme.surfaceContainerHighest.withValues(alpha: 0.6),
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/playlist/${playlist.id}'),
        child: Row(
          children: <Widget>[
            GradientCover(
              start: playlist.gradientStart,
              end: playlist.gradientEnd,
              size: 56,
              radius: 0,
              iconSize: 24,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                playlist.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(width: 6),
          ],
        ),
      ),
    );
  }
}

class _PlaylistRow extends StatelessWidget {
  const _PlaylistRow({required this.playlists});

  final List<Playlist> playlists;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 238,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: playlists.length,
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (context, i) => _MediaCard(
          title: playlists[i].title,
          subtitle: playlists[i].description,
          start: playlists[i].gradientStart,
          end: playlists[i].gradientEnd,
          icon: Icons.queue_music,
          onTap: () => context.push('/playlist/${playlists[i].id}'),
        ),
      ),
    );
  }
}

class _AlbumRow extends StatelessWidget {
  const _AlbumRow({required this.albums});

  final List<Album> albums;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 238,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: albums.length,
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (context, i) => _MediaCard(
          title: albums[i].title,
          subtitle: '${albums[i].artist} · ${albums[i].year}',
          start: albums[i].gradientStart,
          end: albums[i].gradientEnd,
          icon: Icons.album,
          onTap: () => context.push('/album/${albums[i].id}'),
        ),
      ),
    );
  }
}

class _MediaCard extends StatelessWidget {
  const _MediaCard({
    required this.title,
    required this.subtitle,
    required this.start,
    required this.end,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final Color start;
  final Color end;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return SizedBox(
      width: 150,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            GradientCover(
              start: start,
              end: end,
              size: 150,
              radius: 16,
              icon: icon,
              iconSize: 34,
              shadow: true,
            ),
            const SizedBox(height: 10),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
