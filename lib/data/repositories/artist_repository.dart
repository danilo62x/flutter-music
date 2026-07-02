import '../../domain/models/artist.dart';
import '../seed/seed_data.dart';

/// Provides artist detail data (seeded synchronously).
class ArtistRepository {
  const ArtistRepository();

  /// An artist by id, synchronously available for instant rendering.
  Artist seedArtist(String id) => SeedData.artistById(id);
}
