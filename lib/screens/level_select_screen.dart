import 'package:flutter/material.dart';
import 'package:geometry_game/models/level.dart';
import 'package:geometry_game/screens/game_flow.dart';
import 'package:geometry_game/state/app_state.dart';
import 'package:geometry_game/theme/app_theme.dart';
import 'package:geometry_game/widgets/gf_widgets.dart';

/// The level map (US-11): four chapters, each level opens after the one
/// before it.
class LevelSelectScreen extends StatelessWidget {
  const LevelSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    return GfPage(
      title: 'Levels',
      trailing: GfStarPill(
        label: '${state.starsEarned} / ${state.starsTotal}',
        badge: true,
      ),
      children: [
        for (final chapter in chapters) ...[
          Row(
            children: [
              Expanded(
                child: Text(
                  'Chapter ${chapter.number} — ${chapter.title}',
                  style: GfText.levelTitle,
                ),
              ),
              Text(
                '${state.chapterStars(chapter)} / ${chapter.starsTotal}',
                style: GfText.eyebrow,
              ),
              const SizedBox(width: 4),
              const Icon(GfIcons.star, size: 12, color: GfColors.primary),
            ],
          ),
          const SizedBox(height: 8),
          GfListCard(
            children: [
              for (final level in state.levels)
                if (level.id >= chapter.first && level.id <= chapter.last)
                  _row(context, state, level),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ],
    );
  }

  Widget _row(BuildContext context, AppState state, Level level) {
    final open = state.isOpen(level.id);
    // Levels 9–15 show the volume: their sizes are the answer of step 1.
    final target = 'Target ${state.number(level.target)} ${level.metric.wire}';
    return GfListRow(
      icon: GfIcons.present(level.id),
      label: '${level.id} · ${state.nameOf(level)}',
      subtitle: target,
      muted: !open,
      onTap: open ? () => GameFlow.open(context, level) : null,
      trailing: state.isSolved(level.id)
          ? GfStars(earned: state.starsOf(level.id))
          : open
          ? null
          : const Icon(
              GfIcons.lock,
              size: 18,
              color: GfColors.muted,
              semanticLabel: 'Locked',
            ),
    );
  }
}
