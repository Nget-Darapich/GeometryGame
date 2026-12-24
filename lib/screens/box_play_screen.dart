import 'package:flutter/material.dart';
import 'package:geometry_game/gameplay/box_level_session.dart';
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
import 'package:geometry_game/widgets/solid_art.dart';

/// Levels 9–15 (Play09 to Play15 with their steps): the sizes of a box from
/// its volume, then its total surface area. The checks stay in
/// [BoxLevelSession].
class BoxPlayScreen extends StatefulWidget {
  const BoxPlayScreen({super.key, required this.level});

  final Level level;

  @override
  State<BoxPlayScreen> createState() => _BoxPlayScreenState();
}

class _BoxPlayScreenState extends State<BoxPlayScreen> {
  late final _session = BoxLevelSession(level: widget.level);
  final _length = TextEditingController();
  final _width = TextEditingController();
  final _height = TextEditingController();
  final _radius = TextEditingController();
  final _surface = TextEditingController();

  /// "Step 2 unlocked" stays until the player continues.
  bool _showUnlocked = false;
  String? _message;
  bool _messageIsClue = false;

  bool get _round => _session.isCylinder;
  AppState get _state => AppScope.read(context);

  @override
  void dispose() {
    for (final c in [_length, _width, _height, _radius, _surface]) {
      c.dispose();
    }
    super.dispose();
  }

  void _typed(String _) => setState(() => _message = null);

  /// The volume with the player's numbers, null while a size is missing.
  String? get _volumeEquation {
    final n = _state.number;
    final h = parseMeasurement(_height.text);
    if (_round) {
      final r = parseMeasurement(_radius.text);
      if (r == null || h == null) return null;
      return '${n(schoolPi)} × ${n(r)} × ${n(r)} × ${n(h)} = '
          '${n(schoolPi * r * r * h)} cm³';
    }
    final l = parseMeasurement(_length.text);
    final w = parseMeasurement(_width.text);
    if (l == null || w == null || h == null) return null;
    return '${n(l)} × ${n(w)} × ${n(h)} = ${n(l * w * h)} cm³';
  }

  /// The surface as the sum of the faces, shown when the level is passed.
  String get _surfaceEquation {
    final n = _state.number;
    final box = _session.giftbox;
    final h = n(box.height!);
    final two = n(2);
    final total = '${n(_session.surfaceArea)} cm²';
    if (_round) {
      final r = n(box.radius!);
      final pi = n(schoolPi);
      return '$two×($pi×$r×$r) + $two×$pi×$r×$h = $total';
    }
    final l = n(box.length!);
    final w = n(box.width!);
    if (box.length == box.width && box.width == box.height) {
      return '${n(6)}×($l×$l) = $total';
    }
    if (box.length == box.width)
      return '$two×($l×$l) + ${n(4)}×($l×$h) = $total';
    return '$two×($l×$w) + $two×($l×$h) + $two×($w×$h) = $total';
  }

  Future<void> _checkVolume() async {
    final result = _session.checkVolume(
      length: _length.text,
      width: _width.text,
      height: _height.text,
      radius: _radius.text,
    );
    switch (result) {
      case BoxResult.right:
        FocusScope.of(context).unfocus();
        GameFlow.feedback(context, right: true);
        setState(() => _showUnlocked = true);
      case BoxResult.otherBox:
        setState(() {
          _message = otherBoxClue(_session, _state.number);
          _messageIsClue = true;
        });
      case BoxResult.invalidInput:
        _badInput('Enter sizes bigger than 0.');
      case BoxResult.tooSmall || BoxResult.tooBig:
        await _wrong(
          tooSmall: result == BoxResult.tooSmall,
          title: 'The box is too',
          what: 'volume',
          target: _session.targetVolume,
          unit: 'cm³',
          advice: _round ? 'the radius or the height' : 'one of the sizes',
        );
    }
  }

  Future<void> _checkSurface() async {
    final result = _session.checkSurface(_surface.text);
    switch (result) {
      case BoxResult.right:
        FocusScope.of(context).unfocus();
        GameFlow.feedback(context, right: true);
        _state.recordResult(widget.level.id, starsFor(_session.attempts));
        setState(() {});
      case BoxResult.invalidInput:
        _badInput('Enter a surface bigger than 0.');
      case BoxResult.tooSmall || BoxResult.tooBig:
        await _wrong(
          tooSmall: result == BoxResult.tooSmall,
          title: 'The surface is too',
          what: 'surface',
          target: _session.surfaceArea,
          unit: 'cm²',
          advice: 'the value',
        );
      case BoxResult.otherBox:
        break; // Only step 1 gives this.
    }
  }

  void _badInput(String text) => setState(() {
    _message = text;
    _messageIsClue = false;
  });

  Future<void> _wrong({
    required bool tooSmall,
    required String title,
    required String what,
    required double target,
    required String unit,
    required String advice,
  }) async {
    final n = _state.number;
    FocusScope.of(context).unfocus();
    GameFlow.feedback(context, right: false);
    // The surface of step 2 is what the player must find, so it is not shown.
    final comparison = _session.step == BoxStep.volume
        ? 'Your $what: ${n(_session.lastValue!)} $unit '
              '${tooSmall ? '<' : '>'} Target: ${n(target)} $unit'
        : 'Your $what: ${n(_session.lastValue!)} $unit';
    await Navigator.of(context).push(
      GameFlow.route<void>(
        TryAgainScreen(
          tooSmall: tooSmall,
          title: '$title ${tooSmall ? 'small' : 'big'}',
          comparison: comparison,
          advice: '${tooSmall ? 'Increase' : 'Decrease'} $advice.',
          attempts: _session.attempts,
          hint: boxHint(_session, n),
        ),
      ),
    );
    if (mounted) setState(() {});
  }

  void _finish() => Navigator.of(context).pushReplacement(
    GameFlow.route<void>(
      LevelCompleteScreen(
        level: widget.level,
        stars: starsFor(_session.attempts),
        equation: _surfaceEquation,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final level = widget.level;
    final (chip, stage, sheet) = switch (_session.step) {
      BoxStep.volume => (
        'Step 1 of 2 · Target volume: ${state.number(level.target)} cm³',
        _volumeStage(state),
        _volumeSheet(),
      ),
      BoxStep.surface when _showUnlocked => (
        'Step 1 of 2 · Correct!',
        _correctStage(),
        _unlockedSheet(state),
      ),
      BoxStep.surface => (
        'Step 2 of 2 · Find the ${_round ? 'cylinder' : 'box'} surface',
        _facesStage(state),
        _surfaceSheet(),
      ),
      BoxStep.done => (
        'Step 2 of 2 · Perfect fit!',
        _closingStage(),
        _perfectSheet(),
      ),
    };
    return PlayScaffold(
      title: 'Level ${level.id} · ${state.nameOf(level)}',
      chip: chip,
      tries: 'Try ${_session.attempts + 1} · ${starsFor(_session.attempts)}★',
      onPause: () => GameFlow.pause(context, level),
      stage: stage,
      sheet: sheet,
    );
  }

  // Step 1: the volume.

  Widget _volumeStage(AppState state) => FittedBox(
    fit: BoxFit.scaleDown,
    child: Row(
      children: [
        Column(
          children: [
            PresentArt(levelId: widget.level.id),
            const SizedBox(height: 4),
            Text(state.nameOf(widget.level), style: GfText.label),
          ],
        ),
        const SizedBox(width: 24),
        Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                SolidArt(box: _session.giftbox),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xF2FFFFFF),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${state.number(widget.level.target)} cm³',
                    style: GfText.mono.copyWith(color: GfColors.text),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              _round ? 'r = ? · h = ?' : 'L = ? · W = ? · H = ?',
              style: GfText.mono.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    ),
  );

  List<Widget> _volumeSheet() {
    final equation = _volumeEquation;
    return [
      Text(
        _round
            ? 'Input the right radius & height'
            : 'Input the right dimensions',
        style: GfText.heading,
      ),
      const SizedBox(height: 16),
      Row(
        children: [
          if (_round)
            Expanded(
              child: GfNumberField(
                label: 'Radius r (cm)',
                controller: _radius,
                onChanged: _typed,
              ),
            )
          else ...[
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
              ),
            ),
          ],
          const SizedBox(width: 8),
          Expanded(
            child: GfNumberField(
              label: _round ? 'Height h (cm)' : 'Height (cm)',
              controller: _height,
              onChanged: _typed,
              onSubmitted: _checkVolume,
            ),
          ),
        ],
      ),
      const SizedBox(height: 16),
      _readout(
        equation ??
            (_round
                ? 'Enter r and h to calculate the volume'
                : 'Enter L, W and H to calculate the volume'),
        strong: equation != null,
      ),
      const SizedBox(height: 16),
      GfButton(label: 'Check fit', onPressed: _checkVolume),
    ];
  }

  Widget _readout(String text, {bool strong = false}) => Text(
    _message ?? text,
    style: GfText.small.copyWith(
      color: _message != null
          ? (_messageIsClue ? GfColors.primary : GfColors.error)
          : strong
          ? GfColors.text
          : GfColors.muted,
    ),
  );

  // Between the steps.

  Widget _correctStage() => FittedBox(
    fit: BoxFit.scaleDown,
    child: Column(
      children: [
        PresentArt(levelId: widget.level.id, size: 120),
        const SizedBox(height: 8),
        const GfChip('Correct!', success: true, icon: GfIcons.check),
      ],
    ),
  );

  List<Widget> _unlockedSheet(AppState state) {
    final n = state.number;
    final box = _session.giftbox;
    final sizes = _round
        ? 'r = ${n(box.radius!)} cm · h = ${n(box.height!)} cm'
        : '${n(box.length!)} × ${n(box.width!)} × ${n(box.height!)} cm';
    return [
      Text(
        _round ? 'Cylinder dimensions (r, h)' : 'Box dimensions (L × W × H)',
        style: GfText.label,
      ),
      const SizedBox(height: 4),
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: GfColors.successBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: GfColors.success),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                'Correct! $sizes',
                style: GfText.mono.copyWith(color: GfColors.success),
              ),
            ),
            const Icon(GfIcons.check, size: 20, color: GfColors.success),
          ],
        ),
      ),
      const SizedBox(height: 16),
      Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F3FC),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFCFC9EA)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 18,
                  backgroundColor: GfColors.primary,
                  child: Icon(GfIcons.lockOpen, size: 20, color: Colors.white),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Step 2 unlocked', style: GfText.levelTitle),
                      Text(
                        _round
                            ? 'Now find the total surface area of the cylinder.'
                            : 'Now find the total surface area of the 6 faces.',
                        style: GfText.body,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            GfButton(
              label: 'Continue to Step 2',
              onPressed: () => setState(() => _showUnlocked = false),
            ),
          ],
        ),
      ),
    ];
  }

  // Step 2: the surface.

  Widget _facesStage(AppState state) {
    final n = state.number;
    final box = _session.giftbox;
    final h = n(box.height!);
    final List<Widget> tiles;
    final String caption;
    if (_round) {
      final r = n(box.radius!);
      final side = n(2 * schoolPi * box.radius!);
      final disc = _FaceTile('r = $r', color: GfColors.roundPaper, round: true);
      tiles = [
        disc,
        _FaceTile('$side×$h', color: GfColors.primary, width: 112),
        disc,
      ];
      caption = '2 circle ends (r = $r cm) + 1 curved side ($side × $h cm)';
    } else {
      final l = n(box.length!);
      final w = n(box.width!);
      final square = box.length == box.width;
      final cube = square && box.width == box.height;
      final sideColor = cube ? GfColors.paper : GfColors.primary;
      tiles = [
        for (var i = 0; i < 2; i++) _FaceTile('$l×$w', color: GfColors.paper),
        for (var i = 0; i < 2; i++) _FaceTile('$l×$h', color: sideColor),
        for (var i = 0; i < 2; i++)
          _FaceTile('$w×$h', color: square ? sideColor : GfColors.muted),
      ];
      caption = cube
          ? 'All 6 faces are equal squares ($l × $l cm)'
          : square
          ? '2 square faces ($l × $l cm) + 4 side faces ($l × $h cm)'
          : '2 faces ($l×$w) + 2 faces ($l×$h) + 2 faces ($w×$h) cm';
    }
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: GfCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: _round ? 280 : 216),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: tiles,
              ),
            ),
            const SizedBox(height: 8),
            Text(caption, style: GfText.label, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }

  List<Widget> _surfaceSheet() {
    final box = _session.giftbox;
    final cube = !_round && box.length == box.width && box.width == box.height;
    return [
      const Text('Find total surface area', style: GfText.heading),
      const SizedBox(height: 16),
      GfNumberField(
        label: 'Total surface area (cm²)',
        controller: _surface,
        onChanged: _typed,
        onSubmitted: _checkSurface,
      ),
      const SizedBox(height: 16),
      _readout(
        _round
            ? 'Find 2 circle ends + 1 curved side, then add them'
            : cube
            ? 'Find the area of one face, then all 6 equal faces'
            : 'Find the area of each face, then add all 6 faces',
      ),
      const SizedBox(height: 16),
      GfButton(label: 'Check surface', onPressed: _checkSurface),
    ];
  }

  // Both steps right.

  Widget _closingStage() => FittedBox(
    fit: BoxFit.scaleDown,
    child: Column(
      children: [
        SolidArt(box: _session.giftbox, size: 160, closing: true),
        const SizedBox(height: 8),
        Text(
          _round
              ? 'Card paper wrapped into a tube & lid closing'
              : 'Card paper folded & lid closing',
          style: GfText.small.copyWith(color: GfColors.muted),
        ),
      ],
    ),
  );

  List<Widget> _perfectSheet() => [
    Row(
      children: [
        const CircleAvatar(
          radius: 20,
          backgroundColor: GfColors.successBg,
          child: Icon(GfIcons.check, size: 22, color: GfColors.success),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Perfect fit!', style: GfText.heading),
              Text(
                _surfaceEquation,
                style: GfText.mono.copyWith(color: GfColors.success),
              ),
            ],
          ),
        ),
      ],
    ),
    const SizedBox(height: 16),
    GfButton(label: 'Wrap it up', onPressed: _finish),
  ];
}

class _FaceTile extends StatelessWidget {
  const _FaceTile(
    this.text, {
    required this.color,
    this.width = 64,
    this.round = false,
  });

  final String text;
  final Color color;
  final double width;
  final bool round;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: round || width > 64 ? 64 : 56,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(round ? 32 : 12),
      border: Border.all(color: color, width: 2),
    ),
    child: Text(
      text,
      style: GfText.mono.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: GfColors.text,
      ),
    ),
  );
}
