import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../domain/models/genre.dart';
import '../../../core/widgets/app_widgets.dart';
import '../view_models/search_view_model.dart';

/// Search tab: a search field, recent searches, a colourful genre/mood grid and
/// trending results. Rendered as the body of the navigation shell.
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final vm = context.watch<SearchViewModel>();

    return CustomScrollView(
      slivers: <Widget>[
        SliverAppBar(
          pinned: true,
          titleSpacing: 20,
          title: Text(
            'Buscar',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          actions: <Widget>[
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.photo_camera_outlined),
            ),
            const SizedBox(width: 8),
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          sliver: SliverList(
            delegate: SliverChildListDelegate(<Widget>[
              SearchBar(
                hintText: 'O que quer ouvir?',
                leading: const Icon(Icons.search),
                elevation: const WidgetStatePropertyAll<double>(0),
                backgroundColor: WidgetStatePropertyAll<Color>(
                  scheme.surfaceContainerHighest,
                ),
                padding: const WidgetStatePropertyAll<EdgeInsets>(
                  EdgeInsets.symmetric(horizontal: 16),
                ),
                onChanged: vm.updateQuery,
              ),
              const SizedBox(height: 20),
              Text(
                'Buscas recentes',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  for (final term in vm.recentSearches)
                    ActionChip(
                      avatar: const Icon(Icons.history, size: 18),
                      label: Text(term),
                      onPressed: () {},
                    ),
                ],
              ),
              const SizedBox(height: 26),
              Text(
                'Explorar por gênero e humor',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 14),
              _GenreGrid(genres: vm.genres),
              const SizedBox(height: 28),
              const SectionHeader(title: 'Em alta agora'),
              const SizedBox(height: 6),
              for (final track in vm.results.take(3))
                TrackTile(
                  title: track.title,
                  subtitle: '${track.artist} · ${track.album}',
                  leadingStart: track.gradientStart,
                  leadingEnd: track.gradientEnd,
                  isExplicit: track.isExplicit,
                  onTap: () {},
                ),
            ]),
          ),
        ),
      ],
    );
  }
}

class _GenreGrid extends StatelessWidget {
  const _GenreGrid({required this.genres});

  final List<Genre> genres;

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
            for (final genre in genres)
              SizedBox(
                width: tileWidth,
                height: 100,
                child: _GenreCard(genre: genre),
              ),
          ],
        );
      },
    );
  }
}

class _GenreCard extends StatelessWidget {
  const _GenreCard({required this.genre});

  final Genre genre;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {},
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[genre.gradientStart, genre.gradientEnd],
            ),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  genre.name,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Positioned(
                right: -6,
                bottom: -6,
                child: Transform.rotate(
                  angle: 0.4,
                  child: Icon(
                    genre.icon,
                    size: 46,
                    color: Colors.black.withValues(alpha: 0.18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
