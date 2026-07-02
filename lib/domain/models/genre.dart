import 'package:flutter/material.dart';

/// A browsable genre or mood shown on the search screen.
@immutable
class Genre {
  const Genre({
    required this.id,
    required this.name,
    required this.icon,
    required this.gradientStart,
    required this.gradientEnd,
  });

  final String id;
  final String name;
  final IconData icon;
  final Color gradientStart;
  final Color gradientEnd;
}
