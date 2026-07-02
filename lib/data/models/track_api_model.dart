import 'package:flutter/material.dart';

import '../../domain/models/track.dart';

/// API-layer model with manual JSON (de)serialization and mapping to domain.
class TrackApiModel {
  const TrackApiModel({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.durationSeconds,
    required this.gradientStart,
    required this.gradientEnd,
    required this.isFavorite,
  });

  final String id;
  final String title;
  final String artist;
  final String album;
  final int durationSeconds;
  final int gradientStart;
  final int gradientEnd;
  final bool isFavorite;

  factory TrackApiModel.fromJson(Map<String, dynamic> json) {
    return TrackApiModel(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      artist: json['artist'] as String? ?? '',
      album: json['album'] as String? ?? '',
      durationSeconds: (json['duration_seconds'] as num?)?.toInt() ?? 0,
      gradientStart: (json['gradient_start'] as num?)?.toInt() ?? 0xFF7C3AED,
      gradientEnd: (json['gradient_end'] as num?)?.toInt() ?? 0xFFDB2777,
      isFavorite: json['is_favorite'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'artist': artist,
      'album': album,
      'duration_seconds': durationSeconds,
      'gradient_start': gradientStart,
      'gradient_end': gradientEnd,
      'is_favorite': isFavorite,
    };
  }

  Track toDomain() {
    return Track(
      id: id,
      title: title,
      artist: artist,
      album: album,
      duration: Duration(seconds: durationSeconds),
      gradientStart: Color(gradientStart),
      gradientEnd: Color(gradientEnd),
      isFavorite: isFavorite,
    );
  }
}
