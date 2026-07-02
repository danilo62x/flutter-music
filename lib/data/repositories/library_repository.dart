import '../../domain/models/album.dart';
import '../../domain/models/playlist.dart';
import '../../domain/models/track.dart';
import '../seed/seed_data.dart';
import '../services/catalog_api_service.dart';

/// Backs the home / library screen. Exposes SYNChronous seeds plus a real
/// async fetch backed by the http service (the production data path).
class LibraryRepository {
  LibraryRepository({CatalogApiService? service})
      : _service = service ?? CatalogApiService();

  final CatalogApiService _service;

  /// Recently played tiles (mix of playlists surfaced as a horizontal row).
  List<Playlist> seedRecent() => <Playlist>[
        SeedData.focoProfundo,
        SeedData.noiteNeon,
        SeedData.chuvaCafe,
        SeedData.classicosPop,
      ];

  /// The listener's own / followed playlists.
  List<Playlist> seedPlaylists() => List<Playlist>.of(SeedData.playlists);

  /// Personalised "made for you" mixes.
  List<Playlist> seedMadeForYou() => <Playlist>[
        SeedData.descobertas,
        SeedData.focoProfundo,
        SeedData.treinoEletrico,
      ];

  /// New releases surfaced as albums.
  List<Album> seedNewReleases() => List<Album>.of(SeedData.albums);

  /// A hero "jump back in" track.
  Track seedHeroTrack() => SeedData.current;

  /// Real async load of featured playlists via the http service.
  Future<List<Playlist>> fetchFeatured() async {
    final apiModels = await _service.fetchFeatured();
    return apiModels.map((m) => m.toDomain()).toList();
  }
}
