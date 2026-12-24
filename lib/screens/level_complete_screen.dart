import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geometry_game/gameplay/fold_steps.dart';
import 'package:geometry_game/models/level.dart';
import 'package:geometry_game/screens/game_flow.dart';
import 'package:geometry_game/state/app_state.dart';
import 'package:geometry_game/theme/app_theme.dart';
import 'package:geometry_game/widgets/gf_widgets.dart';
import 'package:geometry_game/widgets/present_art.dart';
import 'package:geometry_game/widgets/solid_art.dart';

/// The level is passed: stars, the formula with its numbers, and the fold
/// guide (L01_Fold_1 … L13_Fold_Done).
class LevelCompleteScreen extends StatefulWidget {
  const LevelCompleteScreen({
    super.key,
    required this.level,
    required this.stars,
    required this.equation,
  });

  final Level level;
  final int stars;
  final String equation;

  @override
  State<LevelCompleteScreen> createState() => _LevelCompleteScreenState();
}

class _LevelCompleteScreenState extends State<LevelCompleteScreen> {
  int _step = 0;
  Timer? _player;

  Level get _level => widget.level;
  bool get _isBox => _level.giftbox != null;
  bool get _playing => _player != null;

  @override
  void dispose() {
    _player?.cancel();
    super.dispose();
  }

  void _stop() {
    _player?.cancel();
    _player = null;
  }

  void _goTo(int step) => setState(() {
    _stop();
    _step = step;
  });

  /// Plays the steps one after the other, or stops.
  void _togglePlay(int stepCount) => setState(() {
    if (_playing) {
      _stop();
      return;
    }
    _player = Timer.periodic(const Duration(milliseconds: 1600), (_) {
      setState(() {
        _step++;
        if (_step >= stepCount) _stop();
      });
    });
  });

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final guide = foldGuideFor(_level, state.number);
    final name = state.nameOf(_level);
    final chapter = chapterOf(_level.id);
    final nextLabel = _level.id == chapter.last
        ? 'Finish chapter ${chapter.number}'
        : 'Next level';
    final done = _step >= guide.steps.length;
    return GfPage(
      bottom: [
        GfButton(
          label: nextLabel,
          onPressed: () => GameFlow.next(context, _level),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: GfButton(
                label: 'Replay',
                kind: GfButtonKind.outline,
                onPressed: () => GameFlow.replaceWith(context, _level),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: GfButton(
                label: 'Open level map',
                kind: GfButtonKind.outline,
                onPressed: () => GameFlow.levelMap(context),
              ),
            ),
          ],
        ),
      ],
      children: [
        Row(
          children: [
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: GfChip('Level ${_level.id} · $name', success: true),
              ),
            ),
            const SizedBox(width: 8),
            GfStarPill(
              label: '${state.starsEarned} / ${state.starsTotal}',
              badge: true,
            ),
          ],
        ),
        const SizedBox(height: 16),
        Center(child: GfStars(earned: widget.stars, size: 32)),
        const SizedBox(height: 16),
        GfCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Perfect fit!',
                style: GfText.heading.copyWith(color: GfColors.primary),
              ),
              const SizedBox(height: 4),
              Text(
                'Level ${_level.id} · $name '
                '${_isBox ? 'gift box ready to craft!' : 'wrapped!'}',
                style: GfText.body,
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: GfColors.successBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  widget.equation,
                  style: GfText.mono.copyWith(color: GfColors.success),
                ),
              ),
            ],
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Visibility.maintain(
            visible: !done,
            child: TextButton(
              onPressed: () => _goTo(guide.steps.length),
              child: const Text('Skip', style: GfText.eyebrow),
            ),
          ),
        ),
        GfCard(
          padding: const EdgeInsets.all(16),
          child: done
              ? _doneCard(guide, nextLabel)
              : _stepCard(guide.steps, guide.steps[_step]),
        ),
      ],
    );
  }

  Widget _title(Widget trailing) => Row(
    children: [
      const Expanded(
        child: Text('Craft & Fold Reward', style: GfText.levelTitle),
      ),
      trailing,
    ],
  );

  Widget _stepCard(List<FoldStep> steps, FoldStep step) {
    final last = _step == steps.length - 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _title(
          Text('Step ${_step + 1} of ${steps.length}', style: GfText.eyebrow),
        ),
        const SizedBox(height: 12),
        _picture(step.picture),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < steps.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: i == _step ? 20 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: i == _step ? GfColors.primary : GfColors.border,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),
        // Three lines, so the buttons do not jump from step to step.
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 60),
          child: Text(
            '${_step + 1}. ${step.text}',
            style: GfText.body.copyWith(color: GfColors.text),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: GfButton(
                label: 'Previous',
                compact: true,
                kind: GfButtonKind.soft,
                onPressed: _step == 0 ? null : () => _goTo(_step - 1),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: GfButton(
                label: _playing ? 'Stop' : 'Play fold',
                compact: true,
                kind: GfButtonKind.soft,
                icon: _playing ? GfIcons.pause : GfIcons.playLine,
                onPressed: () => _togglePlay(steps.length),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: GfButton(
                label: last ? 'Finish' : 'Next step',
                compact: true,
                onPressed: () => _goTo(_step + 1),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _doneCard(FoldGuide guide, String nextLabel) {
    final name = AppScope.of(context).nameOf(_level);
    final thing = _isBox ? '$name gift box' : name;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _title(const GfChip('Complete', success: true)),
        const SizedBox(height: 12),
        _picture(guide.done),
        const SizedBox(height: 16),
        Text(
          'Gift wrapped!',
          textAlign: TextAlign.center,
          style: GfText.heading.copyWith(color: GfColors.primary),
        ),
        const SizedBox(height: 4),
        Text(
          '$thing: ready to gift.',
          textAlign: TextAlign.center,
          style: GfText.body,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: GfButton(
                label: 'Replay fold',
                compact: true,
                icon: GfIcons.replay,
                kind: GfButtonKind.soft,
                onPressed: () => _goTo(0),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: GfButton(
                label: nextLabel,
                compact: true,
                onPressed: () => GameFlow.next(context, _level),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _picture(FoldPicture picture) => Container(
    height: 170,
    alignment: Alignment.center,
    padding: const EdgeInsets.all(6),
    decoration: BoxDecoration(
      color: GfColors.field,
      borderRadius: BorderRadius.circular(16),
    ),
    child: FittedBox(
      child: switch (picture) {
        FoldImage(:final asset) => Image.asset(
          asset,
          gaplessPlayback: true,
          filterQuality: FilterQuality.medium,
        ),
        FoldNet() => NetArt(
          box: _level.giftbox!,
          number: AppScope.of(context).number,
        ),
        FoldPutInside() => SizedBox(
          width: 288,
          height: 158,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PresentArt(levelId: _level.id, size: 90),
              const Icon(GfIcons.next, size: 32, color: GfColors.roundPaper),
              SolidArt(box: _level.giftbox!, size: 120, closing: true),
            ],
          ),
        ),
      },
    ),
  );
}
