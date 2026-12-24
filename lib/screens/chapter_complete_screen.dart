import 'package:flutter/material.dart';
import 'package:geometry_game/screens/game_flow.dart';
import 'package:geometry_game/state/app_state.dart';
import 'package:geometry_game/theme/app_theme.dart';
import 'package:geometry_game/widgets/gf_widgets.dart';

class ChapterCompleteScreen extends StatelessWidget {
  const ChapterCompleteScreen({super.key, required this.chapter});

  final Chapter chapter;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final next = chapters
        .where((c) => c.number == chapter.number + 1)
        .firstOrNull;
    return GfPage(
      center: true,
      bottom: [
        if (next != null)
          GfButton(
            label: 'Start Chapter ${next.number}',
            onPressed: () => GameFlow.replaceWith(
              context,
              state.levels.firstWhere((level) => level.id == next.first),
            ),
          )
        else
          GfButton(
            label: 'Back to home',
            onPressed: () => GameFlow.home(context),
          ),
        const SizedBox(height: 8),
        GfButton(
          label: 'Open level map',
          kind: GfButtonKind.outline,
          onPressed: () => GameFlow.levelMap(context),
        ),
      ],
      children: [
        const Center(
          child: CircleAvatar(
            radius: 48,
            backgroundColor: GfColors.chip,
            child: Icon(GfIcons.trophy, size: 48, color: GfColors.primary),
          ),
        ),
        const SizedBox(height: 24),
        GfCard(
          child: Column(
            children: [
              Text(
                'Chapter ${chapter.number} Complete!',
                style: GfText.heading.copyWith(fontSize: 24, height: 30 / 24),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                next != null
                    ? 'You finished ${chapter.title}. Next up: '
                          'Chapter ${next.number} — ${next.title}.'
                    : state.starsEarned == state.starsTotal
                    ? 'You finished every level and earned all '
                          '${state.starsTotal} stars. Well done!'
                    : 'You finished ${chapter.title}, the last chapter. '
                          'Play a level again to earn more stars.',
                style: GfText.body,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: GfColors.field,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text('Chapter stars', style: GfText.small),
                    ),
                    Text(
                      '${state.chapterStars(chapter)} / ${chapter.starsTotal}',
                      style: GfText.levelTitle.copyWith(
                        color: GfColors.primary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(GfIcons.star, size: 18, color: GfColors.primary),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
