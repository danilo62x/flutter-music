import 'package:flutter/foundation.dart';

import '../../../../data/repositories/track_repository.dart';
import '../../../../domain/models/track.dart';

/// Drives the queue / up-next screen. Seeds the current track and the upcoming
/// list synchronously; supports reordering the queue.
class QueueViewModel extends ChangeNotifier {
  QueueViewModel(this._repository) {
    _current = _repository.seedCurrent();
    _upNext = _repository.seedQueue();
  }

  final TrackRepository _repository;

  late Track _current;
  late List<Track> _upNext;
  bool _isShuffle = false;
  bool _isRepeat = true;

  Track get current => _current;
  List<Track> get upNext => List.unmodifiable(_upNext);
  bool get isShuffle => _isShuffle;
  bool get isRepeat => _isRepeat;

  void toggleShuffle() {
    _isShuffle = !_isShuffle;
    notifyListeners();
  }

  void toggleRepeat() {
    _isRepeat = !_isRepeat;
    notifyListeners();
  }

  /// Reorders the up-next list. Called from [ReorderableListView.onReorderItem],
  /// which already adjusts [newIndex] for the item removed at [oldIndex].
  void reorder(int oldIndex, int newIndex) {
    final track = _upNext.removeAt(oldIndex);
    _upNext.insert(newIndex, track);
    notifyListeners();
  }

  void remove(String id) {
    _upNext.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}
