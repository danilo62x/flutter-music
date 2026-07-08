# Flutter Music

[Leia em português](./README.pt-BR.md)

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE) ![Free](https://img.shields.io/badge/price-free-brightgreen)

Flutter Music is a free music streaming UI template built with Flutter 3.44 and Material 3. It has 8 screens with light and dark themes: a now playing screen with cover art and playback controls, a library home with recommendations, a playlist page, search by genres and moods, artist and album pages, a reorderable play queue, and a profile with settings for audio quality and downloads. A persistent mini player sits above the 3-tab navigation shell, and the cover art is generated with gradients, so there are no image assets to license. There is no audio engine dependency: playback state (current track, position, queue) is simulated in the player view model, which is where a package such as just_audio would plug in. All data is local mock data seeded from `lib/data/seed/seed_data.dart`. It is part of the free tier of the [template.dev.br](https://template.dev.br) catalog.

## Screens

8 screens plus a 3-tab shell with a persistent mini player (`lib/ui/features/shell/root_scaffold.dart`, `lib/ui/core/widgets/mini_player.dart`):

- Now playing (`now_playing_screen.dart`): cover art, progress bar and playback controls.
- Library (`home_screen.dart`): home with recommendations and recently played.
- Playlist (`playlist_screen.dart`): playlist page with track list.
- Search (`search_screen.dart`): search across the catalog, browsing by genres and moods.
- Artist (`artist_screen.dart`): artist page with top tracks and albums.
- Album (`album_screen.dart`): album page with track list.
- Queue (`queue_screen.dart`): reorderable play queue.
- Profile (`profile_screen.dart`): user data and settings (audio quality, downloads).

### Screenshots

The `screenshots/` folder has 16 captures. A sample:

![Now playing](screenshots/music.png)
![Library](screenshots/music-2.png)
![Playlist](screenshots/music-3.png)
![Search](screenshots/music-4.png)
![Artist](screenshots/music-5.png)
![Album](screenshots/music-6.png)

## Tech stack

- Flutter 3.44, stable channel (pinned through FVM in `.fvmrc`)
- Dart SDK `^3.12.2`
- Material 3 (`useMaterial3: true`, `ColorScheme.fromSeed`)
- go_router `^17.3.0`: declarative routing (`AppRouter` class built around a shared `TrackRepository`)
- provider `^6.1.5+1`: state management (MVVM view models)
- http `^1.6.0`: API service layer
- intl `^0.20.3`: number and duration formatting
- cupertino_icons `^1.0.8`
- flutter_lints `^6.0.0` (dev)

Exact resolved versions are in `pubspec.lock`. Target platforms included in the repo: Android, iOS, web and Windows.

## Requirements

- Flutter SDK, stable channel. The lockfile requires Flutter 3.38 or newer; the template was built against 3.44.
- Dart 3.12.2 or newer (bundled with the Flutter SDK).
- Platform tooling for your target: Android Studio and the Android SDK, Xcode for iOS, Chrome for web, or Visual Studio with the C++ workload for Windows.
- Optional: [FVM](https://fvm.app). The repo has a `.fvmrc` pinning the stable channel, so `fvm use` selects a matching SDK.

## How to run

```bash
flutter pub get
flutter run
```

Pick a device with `flutter run -d chrome` (web), `flutter run -d windows`, or a device id from `flutter devices`.

Release builds:

```bash
flutter build apk       # Android
flutter build ipa       # iOS (requires macOS and Xcode)
flutter build web       # Web
flutter build windows   # Windows
```

With FVM, prefix the commands: `fvm flutter pub get`, `fvm flutter run`. Run the widget tests with `flutter test`.

## Project structure

```
lib/
  main.dart              # entry point
  app.dart               # MaterialApp.router, builds AppRouter with TrackRepository
  core/
    router.dart          # go_router route table (AppRouter class)
    theme.dart           # Material 3 theme (seed color, component themes)
  data/
    models/              # API models with fromJson/toJson
    repositories/        # track, album, artist, playlist, library, search, profile
    seed/                # seed_data.dart: the mock catalog
    services/            # http-based API service stubs
  domain/
    models/              # Track, Album, Artist, Playlist, Genre, UserProfile
  ui/
    core/widgets/        # shared widgets, persistent mini player
    features/<feature>/  # views/ (screens) and view_models/ per feature
```

## Theming and customization

The theme lives in `lib/core/theme.dart`. Light and dark schemes are generated from a single seed color:

```dart
static const Color seed = Color(0xFF7C3AED); // purple
```

Change `seed` to re-skin the app: `ColorScheme.fromSeed` derives every surface and accent color for both brightnesses. The font family is Roboto, set in the same file, along with component themes for the app bar, filled buttons and cards (rounded corners, flat elevation). `app.dart` passes `AppTheme.light()` and `AppTheme.dark()` to `MaterialApp.router`, so the app follows the system theme mode. Cover art is drawn with gradients derived from each item's data, so replacing it with real artwork means swapping the gradient widgets for `Image` widgets.

## State management

MVVM with provider. Each screen has a `ChangeNotifier` view model under `lib/ui/features/<feature>/view_models/`, provided through `ChangeNotifierProvider` in `lib/core/router.dart` and the root scaffold. `AppRouter` is constructed with a shared `TrackRepository` (see `app.dart`), so the player state is the same across the now playing screen, the queue and the mini player. Repositories return mock data from `lib/data/seed/seed_data.dart` through the API-shaped services in `lib/data/services/`.

## Support this project

This template is free and MIT licensed. Donations keep the free templates maintained and updated to new Flutter releases: https://template.dev.br/doar?template=flutter-music

## More templates

The full catalog, free and premium, is at https://template.dev.br.

## License

[MIT](./LICENSE), © 2026 Danilo Quinelato.
