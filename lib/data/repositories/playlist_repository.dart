import '../../domain/models/playlist.dart';
import '../seed/seed_data.dart';

/// Provides playlist detail data (seeded synchronously).
class PlaylistRepository {
  const PlaylistRepository();

  /// A single playlist by id, synchronously available for instant rendering.
  Playlist seedPlaylist(String id) => SeedData.playlistById(id);

  /// The featured playlist used when no id is provided.
  Playlist seedFeatured() => SeedData.focoProfundo;
}
