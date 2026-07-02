import 'package:flutter/foundation.dart';

import '../../../../data/repositories/search_repository.dart';
import '../../../../domain/models/genre.dart';
import '../../../../domain/models/track.dart';

/// Drives the search screen. Seeds browsable genres and top results
/// synchronously so the view has content immediately.
class SearchViewModel extends ChangeNotifier {
  SearchViewModel(this._repository) {
    _genres = _repository.seedGenres();
    _recentSearches = _repository.seedRecentSearches();
    _results = _repository.seedResults();
  }

  final SearchRepository _repository;

  late List<Genre> _genres;
  late List<String> _recentSearches;
  late List<Track> _results;
  String _query = '';

  List<Genre> get genres => List.unmodifiable(_genres);
  List<String> get recentSearches => List.unmodifiable(_recentSearches);
  List<Track> get results => List.unmodifiable(_results);
  String get query => _query;
  bool get hasQuery => _query.isNotEmpty;

  void updateQuery(String value) {
    _query = value;
    _results = _repository.search(value);
    notifyListeners();
  }

  void clear() {
    _query = '';
    _results = _repository.seedResults();
    notifyListeners();
  }
}
