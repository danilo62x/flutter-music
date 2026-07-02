import 'package:flutter/material.dart';

import '../../domain/models/album.dart';
import 'track_api_model.dart';

/// API-layer model for an album with manual JSON (de)serialization.
class AlbumApiModel {
  const AlbumApiModel({
    required this.id,
    required this.title,
    required this.artist,
    required this.year,
    required this.label,
    required this.gradientStart,
    required this.gradientEnd,
    required this.tracks,
  });

  final String id;
  final String title;
  final String artist;
  final int year;
  final String label;
  final int gradientStart;
  final int gradientEnd;
  final List<TrackApiModel> tracks;

  factory AlbumApiModel.fromJson(Map<String, dynamic> json) {
    return AlbumApiModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      artist: json['artist'] as String? ?? '',
      year: (json['year'] as num?)?.toInt() ?? 0,
      label: json['label'] as String? ?? '',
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
      'artist': artist,
      'year': year,
      'label': label,
      'gradient_start': gradientStart,
      'gradient_end': gradientEnd,
      'tracks': tracks.map((t) => t.toJson()).toList(),
    };
  }

  Album toDomain() {
    return Album(
      id: id,
      title: title,
      artist: artist,
      year: year,
      label: label,
      gradientStart: Color(gradientStart),
      gradientEnd: Color(gradientEnd),
      tracks: tracks.map((t) => t.toDomain()).toList(),
    );
  }
}
