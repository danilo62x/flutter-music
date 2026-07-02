import 'package:flutter/foundation.dart';

import '../../../../data/repositories/library_repository.dart';
import '../../../../domain/models/album.dart';
import '../../../../domain/models/playlist.dart';
import '../../../../domain/models/track.dart';

/// Drives the home / library screen. Seeds synchronously in the constructor so
/// the view has content immediately (needed for the screenshot test).
class HomeViewModel extends ChangeNotifier {
  HomeViewModel(this._repository) {
    _recent = _repository.seedRecent();
    _playlists = _repository.seedPlaylists();
    _madeForYou = _repository.seedMadeForYou();
    _newReleases = _repository.seedNewReleases();
    _hero = _repository.seedHeroTrack();
    _greeting = _computeGreeting();
  }

  final LibraryRepository _repository;

  late List<Playlist> _recent;
  late List<Playlist> _playlists;
  late List<Playlist> _madeForYou;
  late List<Album> _newReleases;
  late Track _hero;
  late String _greeting;

  List<Playlist> get recent => List.unmodifiable(_recent);
  List<Playlist> get playlists => List.unmodifiable(_playlists);
  List<Playlist> get madeForYou => List.unmodifiable(_madeForYou);
  List<Album> get newReleases => List.unmodifiable(_newReleases);
  Track get hero => _hero;
  String get greeting => _greeting;

  String _computeGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Bom dia';
    if (hour < 18) return 'Boa tarde';
    return 'Boa noite';
  }

  /// Real async refresh via the http-backed repository (production pattern).
  Future<void> refresh() async {
    _playlists = await _repository.fetchFeatured();
    notifyListeners();
  }
}
