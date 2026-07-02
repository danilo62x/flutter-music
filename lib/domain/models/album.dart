import 'package:flutter/material.dart';

import 'track.dart';

/// A studio album by an artist.
@immutable
class Album {
  const Album({
    required this.id,
    required this.title,
    required this.artist,
    required this.year,
    required this.tracks,
    this.label = '',
    this.gradientStart = const Color(0xFF7C3AED),
    this.gradientEnd = const Color(0xFFDB2777),
  });

  final String id;
  final String title;
  final String artist;
  final int year;
  final List<Track> tracks;
  final String label;
  final Color gradientStart;
  final Color gradientEnd;

  int get trackCount => tracks.length;

  Duration get totalDuration => tracks.fold(
        Duration.zero,
        (sum, track) => sum + track.duration,
      );
}
