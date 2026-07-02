import 'package:flutter/material.dart';

import 'album.dart';
import 'track.dart';

/// A recording artist with popular tracks and a discography.
@immutable
class Artist {
  const Artist({
    required this.id,
    required this.name,
    required this.monthlyListeners,
    required this.bio,
    required this.popular,
    required this.albums,
    this.isVerified = true,
    this.gradientStart = const Color(0xFF7C3AED),
    this.gradientEnd = const Color(0xFFDB2777),
  });

  final String id;
  final String name;

  /// Human-friendly listener count (e.g. "8.2M").
  final String monthlyListeners;
  final String bio;
  final List<Track> popular;
  final List<Album> albums;
  final bool isVerified;
  final Color gradientStart;
  final Color gradientEnd;
}
