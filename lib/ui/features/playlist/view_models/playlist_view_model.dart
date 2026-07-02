import 'package:flutter/foundation.dart';

import '../../../../data/repositories/playlist_repository.dart';
import '../../../../domain/models/playlist.dart';

/// Drives the playlist detail screen. Seeds synchronously in the constructor.
class PlaylistViewModel extends ChangeNotifier {
  PlaylistViewModel(this._repository, {String? playlistId}) {
    _playlist = playlistId == null
        ? _repository.seedFeatured()
        : _repository.seedPlaylist(playlistId);
  }

  final PlaylistRepository _repository;

  late Playlist _playlist;
  bool _isShuffle = false;

  Playlist get playlist => _playlist;
  bool get isShuffle => _isShuffle;

  void toggleShuffle() {
    _isShuffle = !_isShuffle;
    notifyListeners();
  }
}
