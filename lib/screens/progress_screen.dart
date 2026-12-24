import 'package:flutter/material.dart';
import 'package:geometry_game/screens/game_flow.dart';
import 'package:geometry_game/state/app_state.dart';
import 'package:geometry_game/theme/app_theme.dart';
import 'package:geometry_game/widgets/gf_widgets.dart';

/// Progress and ProgressEmpty.
class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final first = state.levels.first;
    final empty = state.levelsSolved == 0;
    return GfPage(
      title: 'Progress',
      bottom: [
        if (empty)
          GfButton(
            label: 'Start Level ${first.id}',
            onPressed: () => GameFlow.open(context, first),
          ),
      ],
      children: [
        Row(
          children: [
            Expanded(
              child: _Count(
                '${state.levelsSolved} / ${state.levels.length}',
                'Levels solved',
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _Count(
                '${state.starsEarned} / ${state.starsTotal}',
                'Stars earned',
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        if (empty)
          GfCard(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 32,
                  backgroundColor: GfColors.chip,
                  child: Icon(GfIcons.badge, size: 32, color: GfColors.primary),
                ),
                const SizedBox(height: 16),
                const Text('No stars earned yet', style: GfText.cardTitle),
                const SizedBox(height: 4),
                Text(
                  'Solve Level ${first.id} · ${state.nameOf(first)} to earn '
                  'your first 3 stars and unlock badges here.',
                  textAlign: TextAlign.center,
                  style: GfText.body,
                ),
              ],
            ),
          )
        else
          GfListCard(
            children: [
              _badge(
                'First perfect fit',
                'Earn 3 stars on any level',
                earned: state.levels.any((l) => state.starsOf(l.id) == 3),
              ),
              for (final (chapter, name) in const [
                (0, 'Paper cutter'),
                (1, 'Circle master'),
                (2, 'Box builder'),
                (3, 'Cylinder champion'),
              ].map((b) => (chapters[b.$1], b.$2)))
                _badge(
                  name,
                  'Complete Chapter ${chapter.number} '
                  '(Levels ${chapter.first}–${chapter.last})',
                  earned: state.isChapterSolved(chapter),
                ),
            ],
          ),
      ],
    );
  }

  Widget _badge(String name, String how, {required bool earned}) => GfListRow(
    icon: earned ? GfIcons.badge : GfIcons.diamond,
    label: name,
    subtitle: how,
    muted: !earned,
    trailing: earned
        ? const Icon(
            GfIcons.check,
            size: 20,
            color: GfColors.success,
            semanticLabel: 'Earned',
          )
        : const Icon(
            GfIcons.lock,
            size: 18,
            color: GfColors.muted,
            semanticLabel: 'Not earned yet',
          ),
  );
}

class _Count extends StatelessWidget {
  const _Count(this.value, this.label);

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) => GfCard(
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: GfText.cardTitle.copyWith(color: GfColors.primary)),
        const SizedBox(height: 16),
        Text(label, style: GfText.body),
      ],
    ),
  );
}
