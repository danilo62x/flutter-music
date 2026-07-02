import 'package:flutter/foundation.dart';

import '../../../../data/repositories/track_repository.dart';
import '../../../../domain/models/track.dart';

/// Holds the "now playing" state. Seeds synchronously in the constructor so the
/// view has content immediately (needed for the screenshot test).
class PlayerViewModel extends ChangeNotifier {
  PlayerViewModel(this._repository) {
    _current = _repository.seedCurrent();
    _queue = _repository.seedQueue();
    _position = const Duration(minutes: 1, seconds: 24);
    _isPlaying = true;
  }

  final TrackRepository _repository;

  late Track _current;
  late List<Track> _queue;
  late Duration _position;
  late bool _isPlaying;

  Track get current => _current;
  List<Track> get queue => List.unmodifiable(_queue);
  Duration get position => _position;
  Duration get duration => _current.duration;
  bool get isPlaying => _isPlaying;

  /// Progress in the 0.0..1.0 range for the progress bar.
  double get progress {
    final total = _current.duration.inMilliseconds;
    if (total <= 0) return 0;
    return (_position.inMilliseconds / total).clamp(0.0, 1.0);
  }

  void togglePlay() {
    _isPlaying = !_isPlaying;
    notifyListeners();
  }

  void toggleFavorite() {
    _current = _current.copyWith(isFavorite: !_current.isFavorite);
    notifyListeners();
  }

  void seek(double value) {
    final total = _current.duration.inMilliseconds;
    _position = Duration(milliseconds: (total * value.clamp(0.0, 1.0)).round());
    notifyListeners();
  }

  /// Real async load, kept for the production pattern (not used by the seed UI).
  Future<void> refreshQueue() async {
    _queue = await _repository.fetchQueue();
    notifyListeners();
  }
}
