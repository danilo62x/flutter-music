import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:music/core/theme.dart';
import 'package:music/data/repositories/album_repository.dart';
import 'package:music/data/repositories/artist_repository.dart';
import 'package:music/data/repositories/playlist_repository.dart';
import 'package:music/data/repositories/track_repository.dart';
import 'package:music/ui/features/album/view_models/album_view_model.dart';
import 'package:music/ui/features/album/views/album_screen.dart';
import 'package:music/ui/features/artist/view_models/artist_view_model.dart';
import 'package:music/ui/features/artist/views/artist_screen.dart';
import 'package:music/ui/features/player/view_models/player_view_model.dart';
import 'package:music/ui/features/player/views/now_playing_screen.dart';
import 'package:music/ui/features/playlist/view_models/playlist_view_model.dart';
import 'package:music/ui/features/playlist/views/playlist_screen.dart';
import 'package:music/ui/features/queue/view_models/queue_view_model.dart';
import 'package:music/ui/features/queue/views/queue_screen.dart';
import 'package:music/ui/features/shell/root_scaffold.dart';

import 'golden_utils.dart';

typedef PageBuilder = Widget Function();

void main() {
  final pages = <(String, PageBuilder)>[
    (
      'NowPlaying',
      () => ChangeNotifierProvider<PlayerViewModel>(
            create: (_) => PlayerViewModel(TrackRepository()),
            child: const NowPlayingScreen(),
          ),
    ),
    ('Home', () => const RootScaffold(initialIndex: 0)),
    (
      'Playlist',
      () => ChangeNotifierProvider<PlaylistViewModel>(
            create: (_) =>
                PlaylistViewModel(const PlaylistRepository(), playlistId: 'p1'),
            child: const PlaylistScreen(),
          ),
    ),
    ('Search', () => const RootScaffold(initialIndex: 1)),
    (
      'Artist',
      () => ChangeNotifierProvider<ArtistViewModel>(
            create: (_) =>
                ArtistViewModel(const ArtistRepository(), artistId: 'ar1'),
            child: const ArtistScreen(),
          ),
    ),
    (
      'Album',
      () => ChangeNotifierProvider<AlbumViewModel>(
            create: (_) => AlbumViewModel(const AlbumRepository(), albumId: 'a1'),
            child: const AlbumScreen(),
          ),
    ),
    (
      'Queue',
      () => ChangeNotifierProvider<QueueViewModel>(
            create: (_) => QueueViewModel(TrackRepository()),
            child: const QueueScreen(),
          ),
    ),
    ('Profile', () => const RootScaffold(initialIndex: 2)),
  ];

  testWidgets('music screenshots (claro+escuro)', (tester) async {
    await loadGoldenFonts();
    tester.binding.focusManager.highlightStrategy =
        FocusHighlightStrategy.alwaysTouch;
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);

    var idx = 0; // 0 -> music.png, 1 -> music-2.png, ...
    for (final theme in <ThemeData>[AppTheme.light(), AppTheme.dark()]) {
      for (final page in pages) {
        final key = GlobalKey();
        await tester.pumpWidget(
          RepaintBoundary(
            key: key,
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: theme,
              home: page.$2(),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 600));

        await tester.runAsync(() async {
          final boundary =
              key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
          final image = await boundary.toImage(pixelRatio: 3.0);
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          final suffix = idx == 0 ? '' : '-${idx + 1}';
          final file = File('screenshots/music$suffix.png');
          await file.create(recursive: true);
          await file.writeAsBytes(bytes!.buffer.asUint8List());
        });
        idx++;
      }
    }
  });
}
