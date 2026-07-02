import '../../domain/models/track.dart';
import '../seed/seed_data.dart';
import '../services/track_api_service.dart';

/// Repository exposing a SYNChronous seed (for instant UI) plus a real async
/// fetch backed by the API service.
class TrackRepository {
  TrackRepository({TrackApiService? service})
      : _service = service ?? TrackApiService();

  final TrackApiService _service;

  /// The track that is currently playing. Available synchronously so the
  /// screen has content on first frame (important for the screenshot test).
  Track seedCurrent() => SeedData.current;

  /// The up-next queue, seeded synchronously.
  List<Track> seedQueue() => List<Track>.of(SeedData.queue);

  /// Real async fetch using the API service, mapping API models to domain.
  Future<List<Track>> fetchQueue() async {
    final apiModels = await _service.fetchQueue();
    return apiModels.map((m) => m.toDomain()).toList();
  }
}
