import 'package:flutter/foundation.dart';

import '../../../../data/repositories/album_repository.dart';
import '../../../../domain/models/album.dart';

/// Drives the album detail screen. Seeds synchronously in the constructor.
class AlbumViewModel extends ChangeNotifier {
  AlbumViewModel(this._repository, {String? albumId}) {
    _album = _repository.seedAlbum(albumId ?? 'a1');
  }

  final AlbumRepository _repository;

  late final Album _album;
  bool _isSaved = true;

  Album get album => _album;
  bool get isSaved => _isSaved;

  void toggleSaved() {
    _isSaved = !_isSaved;
    notifyListeners();
  }
}
