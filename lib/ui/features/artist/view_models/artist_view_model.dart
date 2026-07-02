import 'package:flutter/foundation.dart';

import '../../../../data/repositories/artist_repository.dart';
import '../../../../domain/models/artist.dart';

/// Drives the artist detail screen. Seeds synchronously in the constructor.
class ArtistViewModel extends ChangeNotifier {
  ArtistViewModel(this._repository, {String? artistId}) {
    _artist = _repository.seedArtist(artistId ?? 'ar1');
  }

  final ArtistRepository _repository;

  late final Artist _artist;
  bool _isFollowing = false;

  Artist get artist => _artist;
  bool get isFollowing => _isFollowing;

  void toggleFollow() {
    _isFollowing = !_isFollowing;
    notifyListeners();
  }
}
