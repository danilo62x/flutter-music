import 'package:flutter/material.dart';

/// The signed-in listener's public profile.
@immutable
class UserProfile {
  const UserProfile({
    required this.name,
    required this.handle,
    required this.plan,
    required this.playlists,
    required this.followers,
    required this.following,
    this.gradientStart = const Color(0xFF7C3AED),
    this.gradientEnd = const Color(0xFF2563EB),
  });

  final String name;
  final String handle;
  final String plan;
  final int playlists;
  final int followers;
  final int following;
  final Color gradientStart;
  final Color gradientEnd;

  /// The listener's initials for the gradient avatar.
  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '';
    if (parts.length == 1) return parts.first.characters.first.toUpperCase();
    return (parts.first.characters.first + parts.last.characters.first)
        .toUpperCase();
  }
}
