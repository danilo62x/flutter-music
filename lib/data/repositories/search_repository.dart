import '../../domain/models/genre.dart';
import '../../domain/models/track.dart';
import '../seed/seed_data.dart';

/// Backs the search screen with browsable genres and result data.
class SearchRepository {
  const SearchRepository();

  /// Genre / mood tiles to browse, seeded synchronously.
  List<Genre> seedGenres() => List<Genre>.of(SeedData.genres);

  /// Recent search terms.
  List<String> seedRecentSearches() =>
      List<String>.of(SeedData.recentSearches);

  /// Seed results shown before the user types anything (top results).
  List<Track> seedResults() => SeedData.searchResults('');

  /// A real query would hit the network; here we filter the seed catalog.
  List<Track> search(String query) => SeedData.searchResults(query);
}
