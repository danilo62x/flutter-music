import 'package:flutter/material.dart';

import '../../domain/models/artist.dart';
import 'album_api_model.dart';
import 'track_api_model.dart';

/// API-layer model for an artist with manual JSON (de)serialization.
class ArtistApiModel {
  const ArtistApiModel({
    required this.id,
    required this.name,
    required this.monthlyListeners,
    required this.bio,
    required this.gradientStart,
    required this.gradientEnd,
    required this.popular,
    required this.albums,
  });

  final String id;
  final String name;
  final String monthlyListeners;
  final String bio;
  final int gradientStart;
  final int gradientEnd;
  final List<TrackApiModel> popular;
  final List<AlbumApiModel> albums;

  factory ArtistApiModel.fromJson(Map<String, dynamic> json) {
    return ArtistApiModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      monthlyListeners: json['monthly_listeners'] as String? ?? '',
      bio: json['bio'] as String? ?? '',
      gradientStart: (json['gradient_start'] as num?)?.toInt() ?? 0xFF7C3AED,
      gradientEnd: (json['gradient_end'] as num?)?.toInt() ?? 0xFFDB2777,
      popular: (json['popular'] as List<dynamic>? ?? <dynamic>[])
          .cast<Map<String, dynamic>>()
          .map(TrackApiModel.fromJson)
          .toList(),
      albums: (json['albums'] as List<dynamic>? ?? <dynamic>[])
          .cast<Map<String, dynamic>>()
          .map(AlbumApiModel.fromJson)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'monthly_listeners': monthlyListeners,
      'bio': bio,
      'gradient_start': gradientStart,
      'gradient_end': gradientEnd,
      'popular': popular.map((t) => t.toJson()).toList(),
      'albums': albums.map((a) => a.toJson()).toList(),
    };
  }

  Artist toDomain() {
    return Artist(
      id: id,
      name: name,
      monthlyListeners: monthlyListeners,
      bio: bio,
      gradientStart: Color(gradientStart),
      gradientEnd: Color(gradientEnd),
      popular: popular.map((t) => t.toDomain()).toList(),
      albums: albums.map((a) => a.toDomain()).toList(),
    );
  }
}
