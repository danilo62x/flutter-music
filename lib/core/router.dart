import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../data/repositories/album_repository.dart';
import '../data/repositories/artist_repository.dart';
import '../data/repositories/playlist_repository.dart';
import '../data/repositories/track_repository.dart';
import '../ui/features/album/view_models/album_view_model.dart';
import '../ui/features/album/views/album_screen.dart';
import '../ui/features/artist/view_models/artist_view_model.dart';
import '../ui/features/artist/views/artist_screen.dart';
import '../ui/features/playlist/view_models/playlist_view_model.dart';
import '../ui/features/playlist/views/playlist_screen.dart';
import '../ui/features/player/view_models/player_view_model.dart';
import '../ui/features/player/views/now_playing_screen.dart';
import '../ui/features/queue/view_models/queue_view_model.dart';
import '../ui/features/queue/views/queue_screen.dart';
import '../ui/features/shell/root_scaffold.dart';

/// Application routes. The root ('/') hosts the tabbed navigation shell
/// (mini-player + bottom navigation); detail screens are pushed on top.
class AppRouter {
  AppRouter(this._repository);

  final TrackRepository _repository;

  final PlaylistRepository _playlistRepository = const PlaylistRepository();
  final ArtistRepository _artistRepository = const ArtistRepository();
  final AlbumRepository _albumRepository = const AlbumRepository();

  late final GoRouter config = GoRouter(
    initialLocation: '/',
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (context, state) => const RootScaffold(),
      ),
      GoRoute(
        path: '/now-playing',
        builder: (context, state) => ChangeNotifierProvider<PlayerViewModel>(
          create: (_) => PlayerViewModel(_repository),
          child: const NowPlayingScreen(),
        ),
      ),
      GoRoute(
        path: '/queue',
        builder: (context, state) => ChangeNotifierProvider<QueueViewModel>(
          create: (_) => QueueViewModel(_repository),
          child: const QueueScreen(),
        ),
      ),
      GoRoute(
        path: '/playlist/:id',
        builder: (context, state) => ChangeNotifierProvider<PlaylistViewModel>(
          create: (_) => PlaylistViewModel(
            _playlistRepository,
            playlistId: state.pathParameters['id'],
          ),
          child: const PlaylistScreen(),
        ),
      ),
      GoRoute(
        path: '/artist/:id',
        builder: (context, state) => ChangeNotifierProvider<ArtistViewModel>(
          create: (_) => ArtistViewModel(
            _artistRepository,
            artistId: state.pathParameters['id'],
          ),
          child: const ArtistScreen(),
        ),
      ),
      GoRoute(
        path: '/album/:id',
        builder: (context, state) => ChangeNotifierProvider<AlbumViewModel>(
          create: (_) => AlbumViewModel(
            _albumRepository,
            albumId: state.pathParameters['id'],
          ),
          child: const AlbumScreen(),
        ),
      ),
    ],
  );
}
