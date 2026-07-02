import 'package:flutter/material.dart';

/// Formats a [Duration] as m:ss (e.g. 1:24).
String formatDuration(Duration d) {
  final minutes = d.inMinutes;
  final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
  return '$minutes:$seconds';
}

/// Formats a [Duration] as a human total (e.g. "1 h 12 min" or "42 min").
String formatLongDuration(Duration d) {
  final hours = d.inHours;
  final minutes = d.inMinutes.remainder(60);
  if (hours > 0) return '$hours h $minutes min';
  return '$minutes min';
}

/// A square gradient cover (rounded) with a centred [Icon]. Replaces network
/// artwork everywhere in the app so screenshots always render.
class GradientCover extends StatelessWidget {
  const GradientCover({
    super.key,
    required this.start,
    required this.end,
    this.size,
    this.radius = 16,
    this.icon = Icons.music_note,
    this.iconSize = 28,
    this.shadow = false,
  });

  final Color start;
  final Color end;
  final double? size;
  final double radius;
  final IconData icon;
  final double iconSize;
  final bool shadow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[start, end],
        ),
        boxShadow: shadow
            ? <BoxShadow>[
                BoxShadow(
                  color: end.withValues(alpha: 0.4),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ]
            : null,
      ),
      child: Center(
        child: Icon(
          icon,
          size: iconSize,
          color: Colors.white.withValues(alpha: 0.85),
        ),
      ),
    );
  }
}

/// Large rounded album cover rendered as a colorful gradient with a subtle
/// central music note and a soft shadow. No network images.
class AlbumArt extends StatelessWidget {
  const AlbumArt({
    super.key,
    required this.start,
    required this.end,
    this.size,
  });

  final Color start;
  final Color end;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final art = AspectRatio(
      aspectRatio: 1,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[start, end],
          ),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: end.withValues(alpha: 0.45),
              blurRadius: 40,
              spreadRadius: 2,
              offset: const Offset(0, 20),
            ),
          ],
        ),
        child: Center(
          child: Icon(
            Icons.music_note,
            size: 96,
            color: Colors.white.withValues(alpha: 0.28),
          ),
        ),
      ),
    );

    if (size != null) {
      return SizedBox(width: size, height: size, child: art);
    }
    return art;
  }
}

/// A section header row: bold title with an optional trailing action.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Expanded(
          child: Text(
            title,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        if (actionLabel != null)
          TextButton(
            onPressed: onAction,
            child: Text(actionLabel!),
          ),
      ],
    );
  }
}

/// A single track row: leading (index or gradient cover), title + artist,
/// trailing duration and an overflow action.
class TrackTile extends StatelessWidget {
  const TrackTile({
    super.key,
    required this.title,
    required this.subtitle,
    this.index,
    this.leadingStart,
    this.leadingEnd,
    this.duration,
    this.isExplicit = false,
    this.isFavorite = false,
    this.highlight = false,
    this.trailing,
    this.onTap,
  });

  final String title;
  final String subtitle;

  /// 1-based track number. When null, a small gradient cover is shown instead.
  final int? index;
  final Color? leadingStart;
  final Color? leadingEnd;
  final Duration? duration;
  final bool isExplicit;
  final bool isFavorite;
  final bool highlight;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final titleColor = highlight ? scheme.primary : scheme.onSurface;

    Widget leading;
    if (index != null) {
      leading = SizedBox(
        width: 28,
        child: Center(
          child: Text(
            '$index',
            style: theme.textTheme.titleMedium?.copyWith(
              color: highlight ? scheme.primary : scheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      );
    } else {
      leading = GradientCover(
        start: leadingStart ?? scheme.primary,
        end: leadingEnd ?? scheme.tertiary,
        size: 48,
        radius: 12,
        iconSize: 22,
      );
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Row(
          children: <Widget>[
            leading,
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: titleColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: <Widget>[
                      if (isExplicit) ...<Widget>[
                        _ExplicitBadge(color: scheme.onSurfaceVariant),
                        const SizedBox(width: 6),
                      ],
                      Flexible(
                        child: Text(
                          subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            if (trailing != null)
              trailing!
            else ...<Widget>[
              if (isFavorite)
                Icon(Icons.favorite, size: 18, color: scheme.primary),
              if (duration != null) ...<Widget>[
                const SizedBox(width: 10),
                Text(
                  formatDuration(duration!),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
              const SizedBox(width: 4),
              Icon(Icons.more_vert, size: 20, color: scheme.onSurfaceVariant),
            ],
          ],
        ),
      ),
    );
  }
}

class _ExplicitBadge extends StatelessWidget {
  const _ExplicitBadge({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 16,
      height: 16,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        'E',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
              fontSize: 10,
              height: 1,
            ),
      ),
    );
  }
}

/// The transport controls row: shuffle, previous, big play/pause, next, repeat.
class PlayerControls extends StatelessWidget {
  const PlayerControls({
    super.key,
    required this.isPlaying,
    required this.onPlayPause,
  });

  final bool isPlaying;
  final VoidCallback onPlayPause;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.shuffle),
          color: scheme.onSurfaceVariant,
          iconSize: 24,
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.skip_previous),
          color: scheme.onSurface,
          iconSize: 40,
        ),
        Container(
          width: 76,
          height: 76,
          decoration: BoxDecoration(
            color: scheme.primary,
            shape: BoxShape.circle,
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: scheme.primary.withValues(alpha: 0.4),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: IconButton(
            onPressed: onPlayPause,
            icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
            color: scheme.onPrimary,
            iconSize: 40,
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.skip_next),
          color: scheme.onSurface,
          iconSize: 40,
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.repeat),
          color: scheme.onSurfaceVariant,
          iconSize: 24,
        ),
      ],
    );
  }
}
