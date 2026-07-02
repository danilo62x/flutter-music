import 'package:flutter/material.dart';

import '../../domain/models/playlist.dart';
import 'track_api_model.dart';

/// API-layer model for a playlist with manual JSON (de)serialization.
class PlaylistApiModel {
  const PlaylistApiModel({
    required this.id,
    required this.title,
    required this.description,
    required this.curator,
    required this.followers,
    required this.gradientStart,
    required this.gradientEnd,
    required this.tracks,
  });

  final String id;
  final String title;
  final String description;
  final String curator;
  final String followers;
  final int gradientStart;
  final int gradientEnd;
  final List<TrackApiModel> tracks;

  factory PlaylistApiModel.fromJson(Map<String, dynamic> json) {
    return PlaylistApiModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      curator: json['curator'] as String? ?? '',
      followers: json['followers'] as String? ?? '',
      gradientStart: (json['gradient_start'] as num?)?.toInt() ?? 0xFF7C3AED,
      gradientEnd: (json['gradient_end'] as num?)?.toInt() ?? 0xFFDB2777,
      tracks: (json['tracks'] as List<dynamic>? ?? <dynamic>[])
          .cast<Map<String, dynamic>>()
          .map(TrackApiModel.fromJson)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'description': description,
      'curator': curator,
      'followers': followers,
      'gradient_start': gradientStart,
      'gradient_end': gradientEnd,
      'tracks': tracks.map((t) => t.toJson()).toList(),
    };
  }

  Playlist toDomain() {
    return Playlist(
      id: id,
      title: title,
      description: description,
      curator: curator,
      followers: followers,
      gradientStart: Color(gradientStart),
      gradientEnd: Color(gradientEnd),
      tracks: tracks.map((t) => t.toDomain()).toList(),
    );
  }
}
