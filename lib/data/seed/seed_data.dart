import 'package:flutter/material.dart';

import '../../domain/models/album.dart';
import '../../domain/models/artist.dart';
import '../../domain/models/genre.dart';
import '../../domain/models/playlist.dart';
import '../../domain/models/track.dart';
import '../../domain/models/user_profile.dart';

/// A single, cohesive in-memory catalog shared by every repository so the
/// screens reference the same artists, albums and tracks. All content is
/// synchronous so screenshots render with real data on the first frame.
class SeedData {
  const SeedData._();

  // Reusable gradient pairs (purple-forward palette, no network images).
  static const List<List<Color>> gradients = <List<Color>>[
    <Color>[Color(0xFF7C3AED), Color(0xFFDB2777)],
    <Color>[Color(0xFF4F46E5), Color(0xFF06B6D4)],
    <Color>[Color(0xFFEA580C), Color(0xFFDB2777)],
    <Color>[Color(0xFF059669), Color(0xFF7C3AED)],
    <Color>[Color(0xFF6D28D9), Color(0xFF2563EB)],
    <Color>[Color(0xFFE11D48), Color(0xFF7C3AED)],
    <Color>[Color(0xFF0D9488), Color(0xFF4F46E5)],
    <Color>[Color(0xFFC026D3), Color(0xFF6366F1)],
    <Color>[Color(0xFF0EA5E9), Color(0xFF8B5CF6)],
    <Color>[Color(0xFFF59E0B), Color(0xFFEF4444)],
  ];

  // ----- Tracks -------------------------------------------------------------

  static const Track current = Track(
    id: 't1',
    title: 'Meia-Noite',
    artist: 'Luna Prado',
    album: 'Horizonte Violeta',
    duration: Duration(minutes: 3, seconds: 45),
    gradientStart: Color(0xFF7C3AED),
    gradientEnd: Color(0xFFDB2777),
    isFavorite: true,
    playCount: '18.4M',
  );

  static const List<Track> queue = <Track>[
    Track(
      id: 't2',
      title: 'Cidade Cinza',
      artist: 'Luna Prado',
      album: 'Horizonte Violeta',
      duration: Duration(minutes: 4, seconds: 12),
      gradientStart: Color(0xFF4F46E5),
      gradientEnd: Color(0xFF06B6D4),
      playCount: '9.1M',
    ),
    Track(
      id: 't3',
      title: 'Aurora',
      artist: 'Marés',
      album: 'Primeira Luz',
      duration: Duration(minutes: 3, seconds: 8),
      gradientStart: Color(0xFFEA580C),
      gradientEnd: Color(0xFFDB2777),
      playCount: '6.7M',
    ),
    Track(
      id: 't4',
      title: 'Ondas',
      artist: 'Sol de Inverno',
      album: 'Reflexo',
      duration: Duration(minutes: 5, seconds: 1),
      gradientStart: Color(0xFF059669),
      gradientEnd: Color(0xFF7C3AED),
      playCount: '4.2M',
    ),
    Track(
      id: 't5',
      title: 'Néon',
      artist: 'Neon Cais',
      album: 'Alta Voltagem',
      duration: Duration(minutes: 3, seconds: 33),
      gradientStart: Color(0xFFC026D3),
      gradientEnd: Color(0xFF6366F1),
      playCount: '11.9M',
      isExplicit: true,
    ),
    Track(
      id: 't6',
      title: 'Verão Sem Fim',
      artist: 'Aurora Vale',
      album: 'Litoral',
      duration: Duration(minutes: 3, seconds: 52),
      gradientStart: Color(0xFF0EA5E9),
      gradientEnd: Color(0xFF8B5CF6),
      playCount: '3.5M',
    ),
  ];

  // ----- Albums -------------------------------------------------------------

  static const Album horizonteVioleta = Album(
    id: 'a1',
    title: 'Horizonte Violeta',
    artist: 'Luna Prado',
    year: 2024,
    label: 'Prisma Records',
    gradientStart: Color(0xFF7C3AED),
    gradientEnd: Color(0xFFDB2777),
    tracks: <Track>[
      Track(
        id: 'hv1',
        title: 'Abertura',
        artist: 'Luna Prado',
        album: 'Horizonte Violeta',
        duration: Duration(minutes: 1, seconds: 58),
        gradientStart: Color(0xFF7C3AED),
        gradientEnd: Color(0xFFDB2777),
      ),
      Track(
        id: 't1',
        title: 'Meia-Noite',
        artist: 'Luna Prado',
        album: 'Horizonte Violeta',
        duration: Duration(minutes: 3, seconds: 45),
        gradientStart: Color(0xFF7C3AED),
        gradientEnd: Color(0xFFDB2777),
        isFavorite: true,
        playCount: '18.4M',
      ),
      Track(
        id: 't2',
        title: 'Cidade Cinza',
        artist: 'Luna Prado',
        album: 'Horizonte Violeta',
        duration: Duration(minutes: 4, seconds: 12),
        gradientStart: Color(0xFF4F46E5),
        gradientEnd: Color(0xFF06B6D4),
        playCount: '9.1M',
      ),
      Track(
        id: 'hv4',
        title: 'Vitrais',
        artist: 'Luna Prado',
        album: 'Horizonte Violeta',
        duration: Duration(minutes: 3, seconds: 27),
        gradientStart: Color(0xFF6D28D9),
        gradientEnd: Color(0xFF2563EB),
        isExplicit: true,
      ),
      Track(
        id: 'hv5',
        title: 'Constelação',
        artist: 'Luna Prado',
        album: 'Horizonte Violeta',
        duration: Duration(minutes: 4, seconds: 40),
        gradientStart: Color(0xFFE11D48),
        gradientEnd: Color(0xFF7C3AED),
      ),
      Track(
        id: 'hv6',
        title: 'Último Trem',
        artist: 'Luna Prado',
        album: 'Horizonte Violeta',
        duration: Duration(minutes: 5, seconds: 14),
        gradientStart: Color(0xFF0D9488),
        gradientEnd: Color(0xFF4F46E5),
      ),
    ],
  );

  static const Album primeiraLuz = Album(
    id: 'a2',
    title: 'Primeira Luz',
    artist: 'Marés',
    year: 2023,
    label: 'Maré Alta',
    gradientStart: Color(0xFFEA580C),
    gradientEnd: Color(0xFFDB2777),
    tracks: <Track>[
      Track(
        id: 't3',
        title: 'Aurora',
        artist: 'Marés',
        album: 'Primeira Luz',
        duration: Duration(minutes: 3, seconds: 8),
        gradientStart: Color(0xFFEA580C),
        gradientEnd: Color(0xFFDB2777),
        playCount: '6.7M',
      ),
      Track(
        id: 'pl2',
        title: 'Correnteza',
        artist: 'Marés',
        album: 'Primeira Luz',
        duration: Duration(minutes: 3, seconds: 51),
        gradientStart: Color(0xFFF59E0B),
        gradientEnd: Color(0xFFEF4444),
      ),
      Track(
        id: 'pl3',
        title: 'Sal',
        artist: 'Marés',
        album: 'Primeira Luz',
        duration: Duration(minutes: 2, seconds: 59),
        gradientStart: Color(0xFF0EA5E9),
        gradientEnd: Color(0xFF8B5CF6),
      ),
      Track(
        id: 'pl4',
        title: 'Farol',
        artist: 'Marés',
        album: 'Primeira Luz',
        duration: Duration(minutes: 4, seconds: 22),
        gradientStart: Color(0xFF059669),
        gradientEnd: Color(0xFF7C3AED),
      ),
    ],
  );

  static const Album altaVoltagem = Album(
    id: 'a3',
    title: 'Alta Voltagem',
    artist: 'Neon Cais',
    year: 2025,
    label: 'Voltz',
    gradientStart: Color(0xFFC026D3),
    gradientEnd: Color(0xFF6366F1),
    tracks: <Track>[
      Track(
        id: 't5',
        title: 'Néon',
        artist: 'Neon Cais',
        album: 'Alta Voltagem',
        duration: Duration(minutes: 3, seconds: 33),
        gradientStart: Color(0xFFC026D3),
        gradientEnd: Color(0xFF6366F1),
        playCount: '11.9M',
        isExplicit: true,
      ),
      Track(
        id: 'av2',
        title: 'Circuito',
        artist: 'Neon Cais',
        album: 'Alta Voltagem',
        duration: Duration(minutes: 3, seconds: 12),
        gradientStart: Color(0xFF4F46E5),
        gradientEnd: Color(0xFF06B6D4),
      ),
      Track(
        id: 'av3',
        title: 'Pulso',
        artist: 'Neon Cais',
        album: 'Alta Voltagem',
        duration: Duration(minutes: 4, seconds: 5),
        gradientStart: Color(0xFF7C3AED),
        gradientEnd: Color(0xFFDB2777),
      ),
    ],
  );

  static const List<Album> albums = <Album>[
    horizonteVioleta,
    altaVoltagem,
    primeiraLuz,
  ];

  // ----- Artists ------------------------------------------------------------

  static const Artist lunaPrado = Artist(
    id: 'ar1',
    name: 'Luna Prado',
    monthlyListeners: '8.2M',
    bio: 'Cantora e compositora paulistana que mistura synth-pop e MPB em '
        'paisagens sonoras noturnas. "Horizonte Violeta" é seu terceiro álbum.',
    gradientStart: Color(0xFF7C3AED),
    gradientEnd: Color(0xFFDB2777),
    popular: <Track>[
      Track(
        id: 't1',
        title: 'Meia-Noite',
        artist: 'Luna Prado',
        album: 'Horizonte Violeta',
        duration: Duration(minutes: 3, seconds: 45),
        gradientStart: Color(0xFF7C3AED),
        gradientEnd: Color(0xFFDB2777),
        isFavorite: true,
        playCount: '18.4M',
      ),
      Track(
        id: 't2',
        title: 'Cidade Cinza',
        artist: 'Luna Prado',
        album: 'Horizonte Violeta',
        duration: Duration(minutes: 4, seconds: 12),
        gradientStart: Color(0xFF4F46E5),
        gradientEnd: Color(0xFF06B6D4),
        playCount: '9.1M',
      ),
      Track(
        id: 'hv4',
        title: 'Vitrais',
        artist: 'Luna Prado',
        album: 'Horizonte Violeta',
        duration: Duration(minutes: 3, seconds: 27),
        gradientStart: Color(0xFF6D28D9),
        gradientEnd: Color(0xFF2563EB),
        playCount: '7.3M',
        isExplicit: true,
      ),
      Track(
        id: 'hv5',
        title: 'Constelação',
        artist: 'Luna Prado',
        album: 'Horizonte Violeta',
        duration: Duration(minutes: 4, seconds: 40),
        gradientStart: Color(0xFFE11D48),
        gradientEnd: Color(0xFF7C3AED),
        playCount: '5.0M',
      ),
    ],
    albums: <Album>[horizonteVioleta],
  );

  // ----- Playlists ----------------------------------------------------------

  static const Playlist focoProfundo = Playlist(
    id: 'p1',
    title: 'Foco Profundo',
    description:
        'Batidas suaves e instrumentais para entrar no fluxo e não sair mais.',
    curator: 'Editorial Music',
    followers: '1.2M',
    gradientStart: Color(0xFF4F46E5),
    gradientEnd: Color(0xFF06B6D4),
    tracks: <Track>[
      Track(
        id: 'fp1',
        title: 'Fluxo',
        artist: 'Sol de Inverno',
        album: 'Reflexo',
        duration: Duration(minutes: 4, seconds: 30),
        gradientStart: Color(0xFF4F46E5),
        gradientEnd: Color(0xFF06B6D4),
      ),
      Track(
        id: 't4',
        title: 'Ondas',
        artist: 'Sol de Inverno',
        album: 'Reflexo',
        duration: Duration(minutes: 5, seconds: 1),
        gradientStart: Color(0xFF059669),
        gradientEnd: Color(0xFF7C3AED),
      ),
      Track(
        id: 'fp3',
        title: 'Névoa',
        artist: 'Aurora Vale',
        album: 'Litoral',
        duration: Duration(minutes: 3, seconds: 44),
        gradientStart: Color(0xFF0EA5E9),
        gradientEnd: Color(0xFF8B5CF6),
      ),
      Track(
        id: 'fp4',
        title: 'Respiro',
        artist: 'Marés',
        album: 'Primeira Luz',
        duration: Duration(minutes: 4, seconds: 8),
        gradientStart: Color(0xFF0D9488),
        gradientEnd: Color(0xFF4F46E5),
      ),
      Track(
        id: 'fp5',
        title: 'Horizonte',
        artist: 'Luna Prado',
        album: 'Horizonte Violeta',
        duration: Duration(minutes: 3, seconds: 20),
        gradientStart: Color(0xFF7C3AED),
        gradientEnd: Color(0xFFDB2777),
      ),
    ],
  );

  static const Playlist noiteNeon = Playlist(
    id: 'p2',
    title: 'Noite Neon',
    description: 'Synthwave e pop elétrico para acender a madrugada.',
    curator: 'Editorial Music',
    followers: '842K',
    gradientStart: Color(0xFFC026D3),
    gradientEnd: Color(0xFF6366F1),
    tracks: <Track>[
      Track(
        id: 't5',
        title: 'Néon',
        artist: 'Neon Cais',
        album: 'Alta Voltagem',
        duration: Duration(minutes: 3, seconds: 33),
        gradientStart: Color(0xFFC026D3),
        gradientEnd: Color(0xFF6366F1),
        isExplicit: true,
      ),
      Track(
        id: 'nn2',
        title: 'Cromo',
        artist: 'Neon Cais',
        album: 'Alta Voltagem',
        duration: Duration(minutes: 3, seconds: 58),
        gradientStart: Color(0xFF6D28D9),
        gradientEnd: Color(0xFF2563EB),
      ),
      Track(
        id: 'nn3',
        title: 'Madrugada',
        artist: 'Luna Prado',
        album: 'Horizonte Violeta',
        duration: Duration(minutes: 4, seconds: 2),
        gradientStart: Color(0xFF7C3AED),
        gradientEnd: Color(0xFFDB2777),
      ),
      Track(
        id: 'nn4',
        title: 'Voltagem',
        artist: 'Aurora Vale',
        album: 'Litoral',
        duration: Duration(minutes: 3, seconds: 41),
        gradientStart: Color(0xFFE11D48),
        gradientEnd: Color(0xFF7C3AED),
      ),
    ],
  );

  static const Playlist descobertas = Playlist(
    id: 'p3',
    title: 'Descobertas da Semana',
    description: 'Uma seleção fresquinha, feita a partir do que você ama ouvir.',
    curator: 'Feito para você',
    followers: 'Atualizada às segundas',
    gradientStart: Color(0xFF059669),
    gradientEnd: Color(0xFF7C3AED),
    tracks: <Track>[
      Track(
        id: 't6',
        title: 'Verão Sem Fim',
        artist: 'Aurora Vale',
        album: 'Litoral',
        duration: Duration(minutes: 3, seconds: 52),
        gradientStart: Color(0xFF0EA5E9),
        gradientEnd: Color(0xFF8B5CF6),
      ),
      Track(
        id: 'ds2',
        title: 'Correnteza',
        artist: 'Marés',
        album: 'Primeira Luz',
        duration: Duration(minutes: 3, seconds: 51),
        gradientStart: Color(0xFFF59E0B),
        gradientEnd: Color(0xFFEF4444),
      ),
      Track(
        id: 'ds3',
        title: 'Circuito',
        artist: 'Neon Cais',
        album: 'Alta Voltagem',
        duration: Duration(minutes: 3, seconds: 12),
        gradientStart: Color(0xFF4F46E5),
        gradientEnd: Color(0xFF06B6D4),
      ),
    ],
  );

  static const Playlist chuvaCafe = Playlist(
    id: 'p4',
    title: 'Chuva & Café',
    description: 'Aconchego para tardes lentas e xícaras cheias.',
    curator: 'Editorial Music',
    followers: 'absoluta calmaria',
    gradientStart: Color(0xFF0D9488),
    gradientEnd: Color(0xFF4F46E5),
    tracks: <Track>[
      Track(
        id: 'cc1',
        title: 'Goteira',
        artist: 'Sol de Inverno',
        album: 'Reflexo',
        duration: Duration(minutes: 4, seconds: 18),
        gradientStart: Color(0xFF0D9488),
        gradientEnd: Color(0xFF4F46E5),
      ),
      Track(
        id: 'cc2',
        title: 'Janela',
        artist: 'Aurora Vale',
        album: 'Litoral',
        duration: Duration(minutes: 3, seconds: 33),
        gradientStart: Color(0xFF0EA5E9),
        gradientEnd: Color(0xFF8B5CF6),
      ),
    ],
  );

  static const Playlist treinoEletrico = Playlist(
    id: 'p5',
    title: 'Treino Elétrico',
    description: 'Energia máxima para cada repetição.',
    curator: 'Editorial Music',
    followers: '2.0M',
    gradientStart: Color(0xFFEA580C),
    gradientEnd: Color(0xFFDB2777),
    tracks: <Track>[
      Track(
        id: 'te1',
        title: 'Aceleração',
        artist: 'Neon Cais',
        album: 'Alta Voltagem',
        duration: Duration(minutes: 3, seconds: 5),
        gradientStart: Color(0xFFEA580C),
        gradientEnd: Color(0xFFDB2777),
        isExplicit: true,
      ),
      Track(
        id: 'te2',
        title: 'Adrenalina',
        artist: 'Luna Prado',
        album: 'Horizonte Violeta',
        duration: Duration(minutes: 3, seconds: 28),
        gradientStart: Color(0xFFE11D48),
        gradientEnd: Color(0xFF7C3AED),
      ),
    ],
  );

  static const Playlist classicosPop = Playlist(
    id: 'p6',
    title: 'Clássicos do Pop',
    description: 'Os refrões que todo mundo sabe cantar.',
    curator: 'Editorial Music',
    followers: '5.6M',
    gradientStart: Color(0xFFE11D48),
    gradientEnd: Color(0xFF7C3AED),
    tracks: <Track>[
      Track(
        id: 'cp1',
        title: 'Refrão de Ouro',
        artist: 'Aurora Vale',
        album: 'Litoral',
        duration: Duration(minutes: 3, seconds: 40),
        gradientStart: Color(0xFFE11D48),
        gradientEnd: Color(0xFF7C3AED),
      ),
      Track(
        id: 'cp2',
        title: 'Palco',
        artist: 'Marés',
        album: 'Primeira Luz',
        duration: Duration(minutes: 4, seconds: 1),
        gradientStart: Color(0xFFF59E0B),
        gradientEnd: Color(0xFFEF4444),
      ),
    ],
  );

  static const List<Playlist> playlists = <Playlist>[
    focoProfundo,
    noiteNeon,
    descobertas,
    chuvaCafe,
    treinoEletrico,
    classicosPop,
  ];

  static Playlist playlistById(String id) => playlists.firstWhere(
        (p) => p.id == id,
        orElse: () => focoProfundo,
      );

  static Album albumById(String id) => albums.firstWhere(
        (a) => a.id == id,
        orElse: () => horizonteVioleta,
      );

  static Artist artistById(String id) => lunaPrado;

  // ----- Genres / moods -----------------------------------------------------

  static const List<Genre> genres = <Genre>[
    Genre(
      id: 'g1',
      name: 'Pop',
      icon: Icons.star_rounded,
      gradientStart: Color(0xFF7C3AED),
      gradientEnd: Color(0xFFDB2777),
    ),
    Genre(
      id: 'g2',
      name: 'Foco',
      icon: Icons.center_focus_strong_rounded,
      gradientStart: Color(0xFF4F46E5),
      gradientEnd: Color(0xFF06B6D4),
    ),
    Genre(
      id: 'g3',
      name: 'Treino',
      icon: Icons.bolt_rounded,
      gradientStart: Color(0xFFEA580C),
      gradientEnd: Color(0xFFDB2777),
    ),
    Genre(
      id: 'g4',
      name: 'Relax',
      icon: Icons.spa_rounded,
      gradientStart: Color(0xFF0D9488),
      gradientEnd: Color(0xFF4F46E5),
    ),
    Genre(
      id: 'g5',
      name: 'Eletrônica',
      icon: Icons.graphic_eq_rounded,
      gradientStart: Color(0xFFC026D3),
      gradientEnd: Color(0xFF6366F1),
    ),
    Genre(
      id: 'g6',
      name: 'Rock',
      icon: Icons.local_fire_department_rounded,
      gradientStart: Color(0xFFE11D48),
      gradientEnd: Color(0xFF7C3AED),
    ),
    Genre(
      id: 'g7',
      name: 'Lo-Fi',
      icon: Icons.headphones_rounded,
      gradientStart: Color(0xFF0EA5E9),
      gradientEnd: Color(0xFF8B5CF6),
    ),
    Genre(
      id: 'g8',
      name: 'Festa',
      icon: Icons.celebration_rounded,
      gradientStart: Color(0xFFF59E0B),
      gradientEnd: Color(0xFFEF4444),
    ),
  ];

  static const List<String> recentSearches = <String>[
    'Luna Prado',
    'synthwave',
    'foco para estudar',
    'Neon Cais',
  ];

  static List<Track> searchResults(String query) => <Track>[
        current,
        ...queue.take(4),
      ];

  // ----- Profile ------------------------------------------------------------

  static const UserProfile profile = UserProfile(
    name: 'Danilo Ribeiro',
    handle: '@danilo.beats',
    plan: 'Premium Individual',
    playlists: 24,
    followers: 348,
    following: 192,
    gradientStart: Color(0xFF7C3AED),
    gradientEnd: Color(0xFF2563EB),
  );
}
