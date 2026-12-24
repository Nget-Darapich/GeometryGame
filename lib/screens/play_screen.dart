import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:geometry_game/gameplay/hints.dart';
import 'package:geometry_game/gameplay/level_session.dart';
import 'package:geometry_game/models/level.dart';
import 'package:geometry_game/screens/game_flow.dart';
import 'package:geometry_game/screens/level_complete_screen.dart';
import 'package:geometry_game/screens/try_again_screen.dart';
import 'package:geometry_game/state/app_state.dart';
import 'package:geometry_game/theme/app_theme.dart';
import 'package:geometry_game/widgets/gf_widgets.dart';
import 'package:geometry_game/widgets/play_scaffold.dart';
import 'package:geometry_game/widgets/present_art.dart';

/// Levels 1–8 (Play01 to Play08): the size of a rectangular or round paper.
/// The check stays in [LevelSession].
class PlayScreen extends StatefulWidget {
  const PlayScreen({super.key, required this.level});

  final Level level;

  @override
  State<PlayScreen> createState() => _PlayScreenState();
}

class _PlayScreenState extends State<PlayScreen> {
  late final _session = LevelSession(level: widget.level);
  final _length = TextEditingController();
  final _width = TextEditingController();
  final _radius = TextEditingController();
  bool _badInput = false;

  bool get _round => widget.level.kind == LevelKind.roundPaper;

  double? get _l => parseMeasurement(_length.text);
  double? get _w => parseMeasurement(_width.text);
  double? get _r => parseMeasurement(_radius.text);

  @override
  void dispose() {
    _length.dispose();
    _width.dispose();
    _radius.dispose();
    super.dispose();
  }

  /// "5 × 3 = 15 cm²" with the player's numbers (US-04), null while a size is
  /// missing.
  String? _equation(AppState state) {
    if (_round) {
      final r = _r;
      if (r == null) return null;
      return '${state.number(r)} × ${state.number(r)} × '
          '${state.number(schoolPi)} = ${state.number(r * r * schoolPi)} cm²';
    }
    final l = _l, w = _w;
    if (l == null || w == null) return null;
    return '${state.number(l)} × ${state.number(w)} = '
        '${state.number(l * w)} cm²';
  }

  void _typed(String _) => setState(() => _badInput = false);

  Future<void> _check() async {
    final state = AppScope.read(context);
    final result = _session.check(
      length: _length.text,
      width: _width.text,
      radius: _radius.text,
    );
    if (result == PaperResult.invalidInput) {
      setState(() => _badInput = true);
      return;
    }
    FocusScope.of(context).unfocus();
    GameFlow.feedback(context, right: result == PaperResult.right);

    if (result == PaperResult.right) {
      final stars = starsFor(_session.attempts);
      state.recordResult(widget.level.id, stars);
      await Navigator.of(context).pushReplacement(
        GameFlow.route<void>(
          LevelCompleteScreen(
            level: widget.level,
            stars: stars,
            equation: _equation(state)!,
          ),
        ),
      );
      return;
    }

    final tooSmall = result == PaperResult.tooSmall;
    final area = state.number(_session.lastArea!);
    final target = state.number(_session.requiredSurface);
    final size = _round ? 'the radius' : 'the length or the width';
    await Navigator.of(context).push(
      GameFlow.route<void>(
        TryAgainScreen(
          tooSmall: tooSmall,
          title: 'The paper is too ${tooSmall ? 'small' : 'big'}',
          comparison:
              'Your area: $area cm² ${tooSmall ? '<' : '>'} '
              'Target: $target cm²',
          advice: tooSmall
              ? 'Increase $size so the paper covers the whole present.'
              : 'Decrease $size so no paper is wasted.',
          attempts: _session.attempts,
          hint: paperHint(widget.level, state.number),
        ),
      ),
    );
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final level = widget.level;
    final target = state.number(level.target);
    final equation = _equation(state);
    final empty = _round
        ? 'Enter the radius to calculate the area'
        : 'Enter L and W to calculate the area';
    return PlayScaffold(
      title: 'Level ${level.id} · ${state.nameOf(level)}',
      chip: 'Target surface: $target cm²',
      tries: 'Try ${_session.attempts + 1} · ${starsFor(_session.attempts)}★',
      onPause: () => GameFlow.pause(context, level),
      stage: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          children: [
            Column(
              children: [
                PresentArt(levelId: level.id),
                const SizedBox(height: 4),
                Text(state.nameOf(level), style: GfText.label),
              ],
            ),
            const SizedBox(width: 24),
            if (_round) _roundPaper(state) else _rectPaper(state),
          ],
        ),
      ),
      sheet: [
        Text(
          _round ? 'Input the right radius' : 'Input the right dimensions',
          style: GfText.heading,
        ),
        const SizedBox(height: 16),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: _round
              ? [
                  Expanded(
                    child: GfNumberField(
                      label: 'Radius (cm)',
                      controller: _radius,
                      onChanged: _typed,
                      onSubmitted: _check,
                    ),
                  ),
                  const SizedBox(width: 8),
                  _pi(state),
                ]
              : [
                  Expanded(
                    child: GfNumberField(
                      label: 'Length (cm)',
                      controller: _length,
                      onChanged: _typed,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: GfNumberField(
                      label: 'Width (cm)',
                      controller: _width,
                      onChanged: _typed,
                      onSubmitted: _check,
                    ),
                  ),
                ],
        ),
        const SizedBox(height: 16),
        Text(
          _badInput ? 'Enter sizes bigger than 0.' : equation ?? empty,
          style: GfText.small.copyWith(
            color: _badInput
                ? GfColors.error
                : equation == null
                ? GfColors.muted
                : GfColors.text,
          ),
        ),
        const SizedBox(height: 16),
        GfButton(label: 'Check fit', onPressed: _check),
      ],
    );
  }

  Widget _pi(AppState state) => Container(
    height: 48,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    decoration: BoxDecoration(
      color: GfColors.track,
      borderRadius: BorderRadius.circular(24),
    ),
    child: Row(
      children: [
        const Icon(GfIcons.lock, size: 16, color: GfColors.muted),
        const SizedBox(width: 4),
        Text('π = ${state.number(schoolPi)}', style: GfText.mono),
      ],
    ),
  );

  /// Pixels for a size typed in cm. The scale only depends on the target, so
  /// the paper grows and shrinks with the numbers without showing the answer.
  double _pixels(double cm) =>
      (cm * 78 / math.sqrt(widget.level.target)).clamp(14.0, 150.0);

  Widget _areaLabel(AppState state, double? area) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: const Color(0xF2FFFFFF),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Text(
      '${area == null ? '?' : state.number(area)} cm²',
      style: GfText.mono.copyWith(color: GfColors.text),
    ),
  );

  String _size(AppState state, String name, double? value) =>
      '$name = ${value == null ? '?' : state.number(value)} cm';

  Widget _rectPaper(AppState state) {
    final l = _l, w = _w;
    return Row(
      children: [
        Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: l == null ? 96 : _pixels(l),
                  height: w == null ? 64 : _pixels(w),
                  decoration: BoxDecoration(
                    color: const Color(0xBFE65100),
                    border: Border.all(color: GfColors.paper, width: 2),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x40E65100),
                        blurRadius: 28,
                        offset: Offset(0, 12),
                        spreadRadius: -8,
                      ),
                    ],
                  ),
                ),
                _areaLabel(state, l == null || w == null ? null : l * w),
              ],
            ),
            const SizedBox(height: 8),
            Text(_size(state, 'L', l), style: GfText.mono),
          ],
        ),
        const SizedBox(width: 8),
        Text(_size(state, 'W', w), style: GfText.mono),
      ],
    );
  }

  Widget _roundPaper(AppState state) {
    final r = _r;
    return Column(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: r == null ? 96 : _pixels(2 * r),
          height: r == null ? 96 : _pixels(2 * r),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: const Color(0xC00284C7),
            border: Border.all(color: GfColors.roundPaper, width: 2),
            boxShadow: const [
              BoxShadow(
                color: Color(0x400284C7),
                blurRadius: 28,
                offset: Offset(0, 12),
                spreadRadius: -8,
              ),
            ],
          ),
          child: const CustomPaint(painter: _RadiusPainter()),
        ),
        const SizedBox(height: 8),
        _areaLabel(state, r == null ? null : r * r * schoolPi),
        const SizedBox(height: 4),
        Text(_size(state, 'r', r), style: GfText.mono),
      ],
    );
  }
}

/// The white radius line from the centre to the edge.
class _RadiusPainter extends CustomPainter {
  const _RadiusPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final white = Paint()
      ..color = Colors.white
      ..strokeWidth = 2;
    final center = size.center(Offset.zero);
    canvas.drawLine(center, Offset(size.width, center.dy), white);
    canvas.drawCircle(center, 3, white);
  }

  @override
  bool shouldRepaint(_RadiusPainter oldDelegate) => false;
}
