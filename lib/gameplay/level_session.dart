import 'package:geometry_game/models/level.dart';

/// Rounding allowance for the paper area, in cm² (docs/REQUIREMENTS.md, US-02).
const double areaToleranceCm2 = 0.01;

/// π as taught in school (docs/REQUIREMENTS.md, US-03, decision D2).
const double schoolPi = 3.14;

/// What a check of the player's paper means for the level.
enum PaperResult {
  /// The area equals the surface of the present.
  right,
  tooSmall,
  tooBig,

  /// Not a size: empty, letters, zero or below (docs/TEST.md, I-01 … I-04).
  /// Never counts as an answer.
  invalidInput,
}

/// One level in play: the player enters the paper, the area is checked against
/// the surface of the present (docs/REQUIREMENTS.md, US-02 / US-03 / US-06).
///
/// This session plays the paper levels 1–8 (paper size from a shown surface):
/// rectangle paper `length × width` and round paper `radius × radius × 3.14`.
/// The box levels 9–15 have two steps (volume, then surface) and are played
/// by `BoxLevelSession` (`box_level_session.dart`).
class LevelSession {
  LevelSession({required this.level}) {
    if (level.metric != Metric.cm2) {
      throw FormatException(
        'A paper level measures in cm², not ${level.metric.wire}.',
      );
    }
    switch (level.kind) {
      case LevelKind.rectPaper:
      case LevelKind.roundPaper:
        break;
      case LevelKind.boxSurface:
      case LevelKind.cylinderSurface:
        throw UnsupportedError(
          '${level.kind.wire} levels are played by BoxLevelSession, not by '
          'the paper session.',
        );
    }
  }

  final Level level;

  int _attempts = 0;
  bool _cleared = false;
  double? _lastArea;

  /// The surface the paper must cover (cm²).
  ///
  /// Deliberately the only place the session reads the requirement from the
  /// level: when the surface moves into `present` or is worked out from box
  /// sizes, only this line changes.
  double get _requiredSurface => level.target;

  /// The surface shown to the player (REQUIREMENTS.md, US-01).
  double get requiredSurface => _requiredSurface;

  /// Wrong answers so far (hint after two, US-07). Bad input is not counted.
  int get attempts => _attempts;

  bool get isCleared => _cleared;

  /// The area of the last paper checked, or null when nothing was checked
  /// (`null` after bad input, so a stale area is never shown).
  double? get lastArea => _lastArea;

  /// Play status, derived from play only. `level.status` is level-file data
  /// and defaults to `cleared`, so it is never read here.
  LevelStatus get status {
    if (_cleared) return LevelStatus.cleared;
    if (_lastArea != null || _attempts > 0) return LevelStatus.inProgress;
    return LevelStatus.uncleared;
  }

  /// Checks the paper the player typed.
  ///
  /// Rectangle levels read [length] and [width], round levels read [radius];
  /// the others are ignored. Once the level is cleared, every further check
  /// returns [PaperResult.right] and changes nothing (docs/TEST.md, I-10).
  PaperResult check({String? length, String? width, String? radius}) {
    if (_cleared) return PaperResult.right;

    final area = _areaOf(length: length, width: width, radius: radius);
    if (area == null) {
      _lastArea = null;
      return PaperResult.invalidInput;
    }

    _lastArea = area;
    if ((area - _requiredSurface).abs() <= areaToleranceCm2) {
      _cleared = true;
      return PaperResult.right;
    }
    _attempts++;
    return area < _requiredSurface
        ? PaperResult.tooSmall
        : PaperResult.tooBig;
  }

  double? _areaOf({String? length, String? width, String? radius}) {
    switch (level.kind) {
      case LevelKind.rectPaper:
        final l = parseMeasurement(length);
        final w = parseMeasurement(width);
        return (l == null || w == null) ? null : l * w;
      case LevelKind.roundPaper:
        final r = parseMeasurement(radius);
        return r == null ? null : r * r * schoolPi;
      case LevelKind.boxSurface:
      case LevelKind.cylinderSurface:
        throw StateError('${level.kind.wire} levels use BoxLevelSession.');
    }
  }
}

final RegExp _measurement = RegExp(r'^\d+(\.\d+)?$');

/// Reads a size the player typed, in cm. Returns null when the text is not a
/// size: empty, letters, zero or below.
///
/// Accepts `2.5`, `2,5`, Khmer numerals (`២,៥`) and spaces around the number
/// (docs/REQUIREMENTS.md section 4, docs/TEST.md I-01 … I-09). Values keep the
/// decimals the player typed: nothing is rounded here (I-08).
double? parseMeasurement(String? raw) {
  if (raw == null) return null;

  final buffer = StringBuffer();
  for (final unit in raw.trim().codeUnits) {
    if (unit >= 0x17E0 && unit <= 0x17E9) {
      // Khmer digits ០ … ៩ (U+17E0 … U+17E9).
      buffer.writeCharCode(0x30 + unit - 0x17E0);
    } else if (unit == 0x2C) {
      // A comma is a decimal point, as typed on Khmer and French keyboards.
      buffer.writeCharCode(0x2E);
    } else {
      buffer.writeCharCode(unit);
    }
  }

  final text = buffer.toString();
  if (!_measurement.hasMatch(text)) return null;

  final value = double.parse(text);
  if (!value.isFinite || value <= 0) return null;
  return value;
}
