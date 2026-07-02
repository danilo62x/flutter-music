import '../../domain/models/album.dart';
import '../seed/seed_data.dart';

/// Provides album detail data (seeded synchronously).
class AlbumRepository {
  const AlbumRepository();

  /// An album by id, synchronously available for instant rendering.
  Album seedAlbum(String id) => SeedData.albumById(id);
}
