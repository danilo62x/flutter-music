import 'package:flutter/material.dart';

import 'track.dart';

/// A curated collection of tracks.
@immutable
class Playlist {
  const Playlist({
    required this.id,
    required this.title,
    required this.description,
    required this.curator,
    required this.followers,
    required this.tracks,
    this.gradientStart = const Color(0xFF7C3AED),
    this.gradientEnd = const Color(0xFFDB2777),
  });

  final String id;
  final String title;
  final String description;
  final String curator;
  final String followers;
  final List<Track> tracks;
  final Color gradientStart;
  final Color gradientEnd;

  int get trackCount => tracks.length;

  /// Total running time of every track in the playlist.
  Duration get totalDuration => tracks.fold(
        Duration.zero,
        (sum, track) => sum + track.duration,
      );
}
