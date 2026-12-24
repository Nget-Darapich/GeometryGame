import 'package:geometry_game/gameplay/level_session.dart';
import 'package:geometry_game/models/giftbox.dart';
import 'package:geometry_game/models/level.dart';

/// Which question of a box level the player is on.
enum BoxStep {
  /// Step 1 of 2: the volume is shown (cm³); the player finds the sizes.
  volume,

  /// Step 2 of 2: the faces are shown; the player finds the total surface
  /// area (cm²).
  surface,

  done,
}

/// What a check means for the level.
enum BoxResult {
  right,
  tooSmall,
  tooBig,

  /// The volume is right, but these are not the sizes of this box: 9 × 3 × 1
  /// is also 27 cm³. Not a wrong answer, so it costs no star.
  otherBox,

  /// Not a size: empty, letters, zero or below. Never counts as an answer.
  invalidInput,
}

/// One box or round-box level in play (levels 9–15, docs/LEVEL_DESIGN.md).
///
/// Step 1: the level shows a volume and the player types the sizes of the box.
/// Step 2: the faces of the box are shown and the player types the total
/// surface area. π = 3.14 and the 0.01 tolerance are those of the paper levels.
class BoxLevelSession {
  BoxLevelSession({required this.level}) {
    if (level.kind != LevelKind.boxSurface &&
        level.kind != LevelKind.cylinderSurface) {
      throw FormatException(
        'A box level is box_surface or cylinder_surface, '
        'not ${level.kind.wire}.',
      );
    }
    if (level.metric != Metric.cm3) {
      throw FormatException(
        'A box level measures its target in cm³, not ${level.metric.wire}.',
      );
    }
    final box = level.giftbox;
    if (box == null || !box.hasSizes) {
      throw const FormatException('A box level needs the sizes of its box.');
    }
    if (isCylinder && !box.isCylinder) {
      throw const FormatException('A round box needs a radius and a height.');
    }
    if (!isCylinder && !box.isBox) {
      throw const FormatException('A box needs a length, width and height.');
    }
    if ((_volumeOf(box) - level.target).abs() > areaToleranceCm2) {
      throw const FormatException('The target is not the volume of the box.');
    }
  }

  final Level level;

  Giftbox get giftbox => level.giftbox!;
  bool get isCylinder => level.kind == LevelKind.cylinderSurface;

  BoxStep _step = BoxStep.volume;
  int _attempts = 0;
  int _otherBoxes = 0;
  double? _lastValue;

  BoxStep get step => _step;
  bool get isCleared => _step == BoxStep.done;

  /// Wrong answers over both steps, for the stars and the hint.
  int get attempts => _attempts;

  /// How many other boxes with the right volume were typed. Each one earns a
  /// clue, because the volume alone does not tell the sizes.
  int get otherBoxes => _otherBoxes;

  /// The last volume or surface checked, null after bad input.
  double? get lastValue => _lastValue;

  /// The volume shown in step 1 (cm³).
  double get targetVolume => level.target;

  /// The total surface of the box (cm²), the answer of step 2.
  double get surfaceArea {
    final h = giftbox.height!;
    if (isCylinder) {
      final r = giftbox.radius!;
      return 2 * schoolPi * r * r + 2 * schoolPi * r * h;
    }
    final l = giftbox.length!;
    final w = giftbox.width!;
    return 2 * (l * w + l * h + w * h);
  }

  /// Step 1. Boxes read [length], [width] and [height] in any order; round
  /// boxes read [radius] and [height].
  BoxResult checkVolume({
    String? length,
    String? width,
    String? height,
    String? radius,
  }) {
    if (_step != BoxStep.volume) return BoxResult.right;

    final typed = Giftbox(
      length: isCylinder ? null : parseMeasurement(length),
      width: isCylinder ? null : parseMeasurement(width),
      height: parseMeasurement(height),
      radius: isCylinder ? parseMeasurement(radius) : null,
    );
    if (!typed.hasSizes) {
      _lastValue = null;
      return BoxResult.invalidInput;
    }

    final result = _judge(_volumeOf(typed), targetVolume);
    if (result != BoxResult.right) return result;
    if (!_isSameBox(typed)) {
      _otherBoxes++;
      return BoxResult.otherBox;
    }
    _step = BoxStep.surface;
    return BoxResult.right;
  }

  /// Step 2. The total surface area the player typed (cm²).
  BoxResult checkSurface(String? surface) {
    if (_step == BoxStep.volume) {
      throw StateError('Find the sizes (step 1) before the surface (step 2).');
    }
    if (_step == BoxStep.done) return BoxResult.right;

    final value = parseMeasurement(surface);
    if (value == null) {
      _lastValue = null;
      return BoxResult.invalidInput;
    }

    final result = _judge(value, surfaceArea);
    if (result == BoxResult.right) _step = BoxStep.done;
    return result;
  }

  BoxResult _judge(double given, double wanted) {
    _lastValue = given;
    if ((given - wanted).abs() <= areaToleranceCm2) return BoxResult.right;
    _attempts++;
    return given < wanted ? BoxResult.tooSmall : BoxResult.tooBig;
  }

  bool _isSameBox(Giftbox typed) {
    final a = _sizesOf(typed);
    final b = _sizesOf(giftbox);
    return [
      for (var i = 0; i < a.length; i++) (a[i] - b[i]).abs() < 0.005,
    ].every((same) => same);
  }

  /// A box turned on its side is the same box, so its sizes are sorted.
  static List<double> _sizesOf(Giftbox box) => box.isCylinder
      ? [box.radius!, box.height!]
      : ([box.length!, box.width!, box.height!]..sort());

  static double _volumeOf(Giftbox box) => box.isCylinder
      ? schoolPi * box.radius! * box.radius! * box.height!
      : box.length! * box.width! * box.height!;
}
