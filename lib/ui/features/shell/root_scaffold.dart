import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/library_repository.dart';
import '../../../data/repositories/profile_repository.dart';
import '../../../data/repositories/search_repository.dart';
import '../../../data/repositories/track_repository.dart';
import '../../core/widgets/mini_player.dart';
import '../home/view_models/home_view_model.dart';
import '../home/views/home_screen.dart';
import '../player/view_models/player_view_model.dart';
import '../profile/view_models/profile_view_model.dart';
import '../profile/views/profile_screen.dart';
import '../search/view_models/search_view_model.dart';
import '../search/views/search_screen.dart';

/// The app's navigation shell: an [IndexedStack] of the three primary tabs
/// (Início, Buscar, Biblioteca) with a persistent mini-player above a
/// [NavigationBar]. Detail screens are pushed on top of this shell.
class RootScaffold extends StatefulWidget {
  const RootScaffold({super.key, this.initialIndex = 0});

  final int initialIndex;

  @override
  State<RootScaffold> createState() => _RootScaffoldState();
}

class _RootScaffoldState extends State<RootScaffold> {
  late int _index = widget.initialIndex;

  final LibraryRepository _libraryRepo = LibraryRepository();
  final SearchRepository _searchRepo = const SearchRepository();
  final ProfileRepository _profileRepo = const ProfileRepository();
  final TrackRepository _trackRepo = TrackRepository();

  late final HomeViewModel _home = HomeViewModel(_libraryRepo);
  late final SearchViewModel _search = SearchViewModel(_searchRepo);
  late final ProfileViewModel _profile = ProfileViewModel(_profileRepo);
  late final PlayerViewModel _player = PlayerViewModel(_trackRepo);

  @override
  void dispose() {
    _home.dispose();
    _search.dispose();
    _profile.dispose();
    _player.dispose();
    super.dispose();
  }

  void _onDestinationSelected(int index) {
    setState(() => _index = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: <Widget>[
          ChangeNotifierProvider<HomeViewModel>.value(
            value: _home,
            child: const HomeScreen(),
          ),
          ChangeNotifierProvider<SearchViewModel>.value(
            value: _search,
            child: const SearchScreen(),
          ),
          ChangeNotifierProvider<ProfileViewModel>.value(
            value: _profile,
            child: const ProfileScreen(),
          ),
        ],
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          ListenableBuilder(
            listenable: _player,
            builder: (context, _) => MiniPlayerBar(
              track: _player.current,
              isPlaying: _player.isPlaying,
              progress: _player.progress,
              onTap: () => context.push('/now-playing'),
              onPlayPause: _player.togglePlay,
            ),
          ),
          NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: _onDestinationSelected,
            destinations: const <NavigationDestination>[
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Início',
              ),
              NavigationDestination(
                icon: Icon(Icons.search_outlined),
                selectedIcon: Icon(Icons.search),
                label: 'Buscar',
              ),
              NavigationDestination(
                icon: Icon(Icons.library_music_outlined),
                selectedIcon: Icon(Icons.library_music),
                label: 'Biblioteca',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
