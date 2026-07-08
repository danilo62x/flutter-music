# Flutter Music

[Read in English](./README.md)

[![Licença: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](./LICENSE) ![Grátis](https://img.shields.io/badge/price-free-brightgreen)

Flutter Music é um template gratuito de streaming de música construído com Flutter 3.44 e Material 3. São 8 telas com tema claro e escuro: tocando agora com capa e controles de reprodução, biblioteca com recomendações, página de playlist, busca por gêneros e moods, páginas de artista e álbum, fila de reprodução reordenável e perfil com configurações de qualidade de áudio e downloads. Um mini player persistente fica acima do shell de navegação de 3 abas, e as capas são geradas com gradientes, então não há assets de imagem para licenciar. Não há dependência de engine de áudio: o estado de reprodução (faixa atual, posição, fila) é simulado no view model do player, que é onde um pacote como o just_audio entraria. Todos os dados são mocks locais semeados por `lib/data/seed/seed_data.dart`. Faz parte da faixa gratuita do catálogo [template.dev.br](https://template.dev.br).

## Telas

8 telas mais um shell de 3 abas com mini player persistente (`lib/ui/features/shell/root_scaffold.dart`, `lib/ui/core/widgets/mini_player.dart`):

- Tocando agora (`now_playing_screen.dart`): capa, barra de progresso e controles de reprodução.
- Biblioteca (`home_screen.dart`): home com recomendações e tocadas recentemente.
- Playlist (`playlist_screen.dart`): página de playlist com lista de faixas.
- Buscar (`search_screen.dart`): busca no catálogo, com navegação por gêneros e moods.
- Artista (`artist_screen.dart`): página do artista com principais faixas e álbuns.
- Álbum (`album_screen.dart`): página do álbum com lista de faixas.
- Fila (`queue_screen.dart`): fila de reprodução reordenável.
- Perfil (`profile_screen.dart`): dados do usuário e configurações (qualidade de áudio, downloads).

### Capturas de tela

A pasta `screenshots/` tem 16 capturas. Uma amostra:

![Tocando agora](screenshots/music.png)
![Biblioteca](screenshots/music-2.png)
![Playlist](screenshots/music-3.png)
![Buscar](screenshots/music-4.png)
![Artista](screenshots/music-5.png)
![Álbum](screenshots/music-6.png)

## Stack

- Flutter 3.44, canal stable (fixado via FVM no `.fvmrc`)
- Dart SDK `^3.12.2`
- Material 3 (`useMaterial3: true`, `ColorScheme.fromSeed`)
- go_router `^17.3.0`: navegação declarativa (classe `AppRouter` construída em torno de um `TrackRepository` compartilhado)
- provider `^6.1.5+1`: gerenciamento de estado (view models MVVM)
- http `^1.6.0`: camada de serviços de API
- intl `^0.20.3`: formatação de números e durações
- cupertino_icons `^1.0.8`
- flutter_lints `^6.0.0` (dev)

As versões exatas resolvidas estão no `pubspec.lock`. Plataformas incluídas no repositório: Android, iOS, web e Windows.

## Requisitos

- Flutter SDK, canal stable. O lockfile exige Flutter 3.38 ou mais novo; o template foi construído com a 3.44.
- Dart 3.12.2 ou mais novo (vem junto com o Flutter SDK).
- Ferramentas da plataforma alvo: Android Studio e Android SDK, Xcode para iOS, Chrome para web, ou Visual Studio com o workload de C++ para Windows.
- Opcional: [FVM](https://fvm.app). O repositório tem um `.fvmrc` fixando o canal stable, então `fvm use` seleciona um SDK compatível.

## Como rodar

```bash
flutter pub get
flutter run
```

Escolha o dispositivo com `flutter run -d chrome` (web), `flutter run -d windows`, ou um id listado em `flutter devices`.

Builds de release:

```bash
flutter build apk       # Android
flutter build ipa       # iOS (exige macOS e Xcode)
flutter build web       # Web
flutter build windows   # Windows
```

Com FVM, prefixe os comandos: `fvm flutter pub get`, `fvm flutter run`. Rode os testes de widget com `flutter test`.

## Estrutura do projeto

```
lib/
  main.dart              # ponto de entrada
  app.dart               # MaterialApp.router, monta o AppRouter com TrackRepository
  core/
    router.dart          # tabela de rotas do go_router (classe AppRouter)
    theme.dart           # tema Material 3 (cor seed, temas de componentes)
  data/
    models/              # modelos de API com fromJson/toJson
    repositories/        # faixa, álbum, artista, playlist, biblioteca, busca, perfil
    seed/                # seed_data.dart: o catálogo mock
    services/            # stubs de serviço de API com http
  domain/
    models/              # Track, Album, Artist, Playlist, Genre, UserProfile
  ui/
    core/widgets/        # widgets compartilhados, mini player persistente
    features/<feature>/  # views/ (telas) e view_models/ por funcionalidade
```

## Tema e personalização

O tema fica em `lib/core/theme.dart`. Os esquemas claro e escuro são gerados a partir de uma única cor seed:

```dart
static const Color seed = Color(0xFF7C3AED); // roxo
```

Troque `seed` para mudar a cara do app inteiro: `ColorScheme.fromSeed` deriva todas as cores de superfície e destaque para os dois brilhos. A família de fonte é Roboto, definida no mesmo arquivo, junto com temas de componentes para app bar, botões preenchidos e cards (cantos arredondados, elevação zero). O `app.dart` passa `AppTheme.light()` e `AppTheme.dark()` para o `MaterialApp.router`, então o app segue o tema do sistema. As capas são desenhadas com gradientes derivados dos dados de cada item, então trocar por artes reais significa substituir os widgets de gradiente por widgets `Image`.

## Gerenciamento de estado

MVVM com provider. Cada tela tem um view model `ChangeNotifier` em `lib/ui/features/<feature>/view_models/`, provido via `ChangeNotifierProvider` em `lib/core/router.dart` e no root scaffold. O `AppRouter` é construído com um `TrackRepository` compartilhado (veja o `app.dart`), então o estado do player é o mesmo na tela de tocando agora, na fila e no mini player. Os repositórios retornam dados mock de `lib/data/seed/seed_data.dart` através dos serviços em `lib/data/services/`.

## Apoie o projeto

Este template é gratuito e tem licença MIT. As doações mantêm os templates gratuitos atualizados a cada versão nova do Flutter: https://template.dev.br/doar?template=flutter-music

## Mais templates

O catálogo completo, com templates grátis e premium, está em https://template.dev.br.

## Licença

[MIT](./LICENSE), © 2026 Danilo Quinelato.
