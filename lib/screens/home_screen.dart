import 'package:flutter/material.dart';
import 'package:geometry_game/models/level.dart';
import 'package:geometry_game/screens/game_flow.dart';
import 'package:geometry_game/screens/how_to_play_screen.dart';
import 'package:geometry_game/screens/level_select_screen.dart';
import 'package:geometry_game/screens/progress_screen.dart';
import 'package:geometry_game/screens/settings_screen.dart';
import 'package:geometry_game/state/app_state.dart';
import 'package:geometry_game/theme/app_theme.dart';
import 'package:geometry_game/widgets/gf_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final level = state.currentLevel;
    final shape = switch (level.kind) {
      LevelKind.rectPaper => 'Rectangle',
      LevelKind.roundPaper => 'Circle',
      LevelKind.boxSurface => 'Box',
      LevelKind.cylinderSurface => 'Cylinder',
    };
    void open(Widget screen) =>
        Navigator.of(context).push(GameFlow.route<void>(screen));
    return GfPage(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'GiftFit',
                    style: GfText.small.copyWith(color: GfColors.primary),
                  ),
                  const FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text('Geometry', style: GfText.title),
                  ),
                  Text(
                    'Birthday packing · ${state.levels.length} levels',
                    style: GfText.body,
                  ),
                ],
              ),
            ),
            GfStarPill(
              label: '${state.starsEarned} / ${state.starsTotal}',
              badge: true,
            ),
            const SizedBox(width: 8),
            GfSquareIconButton(
              icon: GfIcons.settings,
              tooltip: 'Open settings',
              onPressed: () => open(const SettingsScreen()),
            ),
          ],
        ),
        const SizedBox(height: 24),
        GfCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'NOW PLAYING · LEVEL ${level.id}',
                          style: GfText.eyebrow,
                        ),
                        const SizedBox(height: 4),
                        Text(state.nameOf(level), style: GfText.cardTitle),
                        const SizedBox(height: 4),
                        Text(
                          'Target ${state.number(level.target)} '
                          '${level.metric.wire} · $shape',
                          style: GfText.body,
                        ),
                      ],
                    ),
                  ),
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: GfColors.field,
                    child: Icon(
                      GfIcons.present(level.id),
                      size: 22,
                      color: GfColors.paper,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              LinearProgressIndicator(
                value: state.levelsSolved / state.levels.length,
                minHeight: 6,
                borderRadius: BorderRadius.circular(3),
                backgroundColor: GfColors.track,
                color: GfColors.primary,
                semanticsLabel: 'Levels solved',
              ),
              const SizedBox(height: 16),
              GfButton(
                label: state.levelsSolved == 0 ? 'Start' : 'Continue',
                onPressed: () => GameFlow.open(context, level),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        GfListCard(
          children: [
            GfListRow(
              icon: GfIcons.levels,
              label: 'Levels',
              onTap: () => open(const LevelSelectScreen()),
            ),
            GfListRow(
              icon: GfIcons.trending,
              label: 'Progress & badges',
              onTap: () => open(const ProgressScreen()),
            ),
            GfListRow(
              icon: GfIcons.howTo,
              label: 'How to play',
              onTap: () => open(const HowToPlayScreen()),
            ),
          ],
        ),
      ],
    );
  }
}
