import 'package:flutter/material.dart';

import 'core/router.dart';
import 'core/theme.dart';
import 'data/repositories/track_repository.dart';

class MusicApp extends StatelessWidget {
  MusicApp({super.key}) : _router = AppRouter(TrackRepository());

  final AppRouter _router;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Music',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      routerConfig: _router.config,
    );
  }
}
