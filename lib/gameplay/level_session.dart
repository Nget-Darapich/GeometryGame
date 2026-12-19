import 'package:geometry_game/models/level.dart';
import 'package:geometry_game/validation/level_validator.dart';

/// Rounding allowance for the paper area, in cm² (docs/REQUIREMENTS.md, US-02).
///
/// TODO: move into the level format once a level carries its own tolerance.
const double areaToleranceCm2 = 0.01;

/// What a submitted cut length means for the level.
enum CutOutcome {
  /// The sheet `rollWidth × cutLength` has the required area.
  right,
  tooSmall,
  tooBig,

  /// The cut is shorter or longer than the wrapper allows.
  tooShort,
  tooLong,

  /// Not a length a roll can be cut to (not finite, or ≤ 0). Never counts as an
  /// answer (docs/TEST.md, I-01 / I-02).
  invalidLength,
}

/// One wrapper level in play: pick a roll, cut a length, get a sheet.
///
/// The sheet is `rollWidth × cutLength`, so the only thing to work out is how
/// long to cut. The cut bounds `[minCut, maxCut]` are checked before the area:
/// they say which cuts exist at all, and they are what stops a roll whose cut
/// would be absurdly short (40 cm roll, 0.375 cm cut = 15 cm²) from passing.
class LevelSession {
  LevelSession({required this.level}) {
    const LevelValidator().check(level);

    final wrapper = level.wrapper;
    if (wrapper == null) {
      throw const FormatException(
        'LevelSession plays wrapper levels only; this level has no wrapper.',
      );
    }
    if (level.metric != Metric.cm2) {
      throw FormatException(
        'A wrapper level measures paper in cm², not ${level.metric.wire}.',
      );
    }

    _rolls = wrapper.rolls;
    _rollWidths = {
      for (final roll in wrapper.rolls) roll: _parseRollWidth(roll),
    };
    _minCut = wrapper.minCut;
    _maxCut = wrapper.maxCut;
    _isSolvable = _rollWidths.values.any(_solves);
  }

  final Level level;

  late final List<String> _rolls;
  late final Map<String, double> _rollWidths;
  late final double _minCut;
  late final double _maxCut;
  late final bool _isSolvable;

  String? _selectedRoll;
  double? _selectedWidth;
  int _attempts = 0;
  bool _cleared = false;
  ({double rollWidth, double cutLength})? _sheet;

  /// The area the sheet must have.
  ///
  /// Deliberately the only place the session reads a requirement from the
  /// level: when the surface moves into `present` or is computed from box
  /// sizes, only this line changes.
  double get _requiredArea => level.target;

  List<String> get rolls => _rolls;
  double get minCut => _minCut;
  double get maxCut => _maxCut;

  /// True when some roll can be cut inside the bounds to the required area.
  /// A level-data diagnostic: the player must never be shown which rolls those are.
  bool get isSolvable => _isSolvable;

  String? get selectedRoll => _selectedRoll;
  double? get rollWidth => _selectedWidth;

  /// Wrong answers so far (hint after two, US-07). Bad input is not counted.
  int get attempts => _attempts;

  bool get isCleared => _cleared;

  /// Play status, derived from play only. `level.status` is level-file data
  /// and defaults to `cleared`, so it is never read here.
  LevelStatus get status {
    if (_cleared) return LevelStatus.cleared;
    if (_selectedRoll != null || _attempts > 0) return LevelStatus.inProgress;
    return LevelStatus.uncleared;
  }

  /// The accepted sheet, set once on clearing (for the wrapping animation).
  ({double rollWidth, double cutLength})? get sheet => _sheet;

  void selectRoll(String roll) {
    if (_cleared) return; // the level is finished; keep the roll it was won on
    final width = _rollWidths[roll];
    if (width == null) {
      throw ArgumentError.value(roll, 'roll', 'Not one of this level\'s rolls');
    }
    _selectedRoll = roll;
    _selectedWidth = width;
  }

  /// Cuts [length] from the selected roll. Safe to call twice: once cleared,
  /// every further check returns [CutOutcome.right] and changes nothing.
  CutOutcome cut(double length) {
    if (_cleared) return CutOutcome.right;
    final width = _selectedWidth;
    if (width == null) {
      throw StateError('Select a roll before cutting.');
    }
    if (!length.isFinite || length <= 0) return CutOutcome.invalidLength;

    if (length < _minCut) {
      _attempts++;
      return CutOutcome.tooShort;
    }
    if (length > _maxCut) {
      _attempts++;
      return CutOutcome.tooLong;
    }

    final area = width * length;
    if ((area - _requiredArea).abs() <= areaToleranceCm2) {
      _cleared = true;
      _sheet = (rollWidth: width, cutLength: length);
      return CutOutcome.right;
    }
    _attempts++;
    return area < _requiredArea ? CutOutcome.tooSmall : CutOutcome.tooBig;
  }

  bool _solves(double width) {
    if (_minCut > _maxCut) return false;
    final lowest = (_requiredArea - areaToleranceCm2) / width;
    final highest = (_requiredArea + areaToleranceCm2) / width;
    return _minCut <= highest && lowest <= _maxCut;
  }
}

final RegExp _rollLabel = RegExp(r'^(\d+(?:\.\d+)?)\s*cm$');

/// Bridge until the level format carries a numeric roll width:
/// reads `"10cm"` as 10.
double _parseRollWidth(String roll) {
  final match = _rollLabel.firstMatch(roll.trim());
  if (match == null) {
    throw FormatException('Unknown roll label: "$roll" (expected like "10cm").');
  }
  final width = double.parse(match.group(1)!);
  if (width <= 0) {
    throw FormatException('A roll must be wider than 0 cm: "$roll".');
  }
  return width;
}
