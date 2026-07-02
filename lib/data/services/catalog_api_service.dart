import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/playlist_api_model.dart';

/// Talks to a REST endpoint using package:http to load featured playlists.
/// Demonstrates the http skill; the UI is seeded synchronously for instant
/// content, while this method models the real production data path.
class CatalogApiService {
  CatalogApiService({http.Client? client, Uri? endpoint})
      : _client = client ?? http.Client(),
        _endpoint =
            endpoint ?? Uri.parse('https://jsonplaceholder.typicode.com/albums');

  final http.Client _client;
  final Uri _endpoint;

  /// Performs a real GET request and maps the demo payload into API models.
  Future<List<PlaylistApiModel>> fetchFeatured() async {
    final response = await _client.get(_endpoint);
    if (response.statusCode != 200) {
      throw Exception('Failed to load featured playlists: '
          '${response.statusCode}');
    }
    final decoded = json.decode(response.body) as List<dynamic>;
    return decoded
        .cast<Map<String, dynamic>>()
        .map(PlaylistApiModel.fromJson)
        .toList();
  }

  void dispose() => _client.close();
}
