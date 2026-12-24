import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geometry_game/models/level.dart';
import 'package:geometry_game/screens/box_play_screen.dart';
import 'package:geometry_game/screens/chapter_complete_screen.dart';
import 'package:geometry_game/screens/level_select_screen.dart';
import 'package:geometry_game/screens/play_screen.dart';
import 'package:geometry_game/state/app_state.dart';
import 'package:geometry_game/theme/app_theme.dart';
import 'package:geometry_game/widgets/gf_widgets.dart';
import 'package:geometry_game/widgets/play_scaffold.dart';

/// How the player moves between levels. Home always stays under these screens.
abstract final class GameFlow {
  static Widget _playScreen(Level level) => switch (level.kind) {
    LevelKind.rectPaper || LevelKind.roundPaper => PlayScreen(level: level),
    LevelKind.boxSurface ||
    LevelKind.cylinderSurface => BoxPlayScreen(level: level),
  };

  static Route<T> route<T>(Widget screen) =>
      MaterialPageRoute<T>(builder: (_) => screen);

  /// Opens [level] from Home or the level map.
  static void open(BuildContext context, Level level) =>
      Navigator.of(context).push(route<void>(_playScreen(level)));

  /// Replaces the current level screen by [level].
  static void replaceWith(BuildContext context, Level level) =>
      Navigator.of(context).pushReplacement(route<void>(_playScreen(level)));

  static void home(BuildContext context) =>
      Navigator.of(context).popUntil((route) => route.isFirst);

  static void levelMap(BuildContext context) =>
      Navigator.of(context).pushAndRemoveUntil(
        route<void>(const LevelSelectScreen()),
        (route) => route.isFirst,
      );

  /// "Next level", or the end of the chapter after its last level.
  static void next(BuildContext context, Level level) {
    final state = AppScope.read(context);
    final chapter = chapterOf(level.id);
    final following = state.levelAfter(level);
    if (level.id == chapter.last || following == null) {
      Navigator.of(
        context,
      ).pushReplacement(route<void>(ChapterCompleteScreen(chapter: chapter)));
    } else {
      replaceWith(context, following);
    }
  }

  /// Light tap and click after a check, when they are on in the settings.
  static void feedback(BuildContext context, {required bool right}) {
    final state = AppScope.read(context);
    if (state.haptics) {
      right ? HapticFeedback.mediumImpact() : HapticFeedback.lightImpact();
    }
    if (state.sound && right) SystemSound.play(SystemSoundType.click);
  }

  static Future<void> pause(BuildContext context, Level level) async {
    final quit = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SheetHandle(),
              const SizedBox(height: 24),
              Text('Paused · Level ${level.id}', style: GfText.heading),
              const SizedBox(height: 24),
              GfButton(
                label: 'Resume',
                icon: GfIcons.play,
                onPressed: () => Navigator.of(context).pop(false),
              ),
              const SizedBox(height: 8),
              GfButton(
                label: 'Quit to home',
                kind: GfButtonKind.text,
                onPressed: () => Navigator.of(context).pop(true),
              ),
            ],
          ),
        ),
      ),
    );
    if (quit == true && context.mounted) home(context);
  }
}
