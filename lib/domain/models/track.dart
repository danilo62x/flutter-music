import 'package:flutter/material.dart';

/// Clean domain model representing a single music track.
@immutable
class Track {
  const Track({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.duration,
    this.gradientStart = const Color(0xFF7C3AED),
    this.gradientEnd = const Color(0xFFDB2777),
    this.isFavorite = false,
    this.playCount = '',
    this.isExplicit = false,
  });

  final String id;
  final String title;
  final String artist;
  final String album;
  final Duration duration;
  final Color gradientStart;
  final Color gradientEnd;
  final bool isFavorite;

  /// Human-friendly play count (e.g. "12.4M"). Empty when unknown.
  final String playCount;
  final bool isExplicit;

  Track copyWith({
    String? id,
    String? title,
    String? artist,
    String? album,
    Duration? duration,
    Color? gradientStart,
    Color? gradientEnd,
    bool? isFavorite,
    String? playCount,
    bool? isExplicit,
  }) {
    return Track(
      id: id ?? this.id,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      album: album ?? this.album,
      duration: duration ?? this.duration,
      gradientStart: gradientStart ?? this.gradientStart,
      gradientEnd: gradientEnd ?? this.gradientEnd,
      isFavorite: isFavorite ?? this.isFavorite,
      playCount: playCount ?? this.playCount,
      isExplicit: isExplicit ?? this.isExplicit,
    );
  }
}
