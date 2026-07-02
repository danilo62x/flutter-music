import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:music/core/theme.dart';
import 'package:music/data/repositories/track_repository.dart';
import 'package:music/ui/features/player/view_models/player_view_model.dart';
import 'package:music/ui/features/player/views/now_playing_screen.dart';

void main() {
  testWidgets('NowPlayingScreen shows current track and controls',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(500, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: ChangeNotifierProvider(
          create: (_) => PlayerViewModel(TrackRepository()),
          child: const NowPlayingScreen(),
        ),
      ),
    );
    await tester.pump();

    // Track title and artist are visible.
    expect(find.text('Meia-Noite'), findsOneWidget);
    expect(find.text('Luna Prado'), findsOneWidget);

    // The play/pause control toggles from pause to play on tap.
    expect(find.byIcon(Icons.pause), findsOneWidget);
    await tester.tap(find.byIcon(Icons.pause));
    await tester.pump();
    expect(find.byIcon(Icons.play_arrow), findsOneWidget);
  });
}
