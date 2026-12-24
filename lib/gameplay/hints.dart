import 'package:geometry_game/gameplay/box_level_session.dart';
import 'package:geometry_game/gameplay/level_session.dart';
import 'package:geometry_game/models/level.dart';

/// Wrong answers before the hint appears (docs/REQUIREMENTS.md, US-07).
const int triesBeforeHint = 2;

/// Stars for a level passed after [wrongAnswers]: 3, then 2, then always 1.
int starsFor(int wrongAnswers) => (3 - wrongAnswers).clamp(1, 3);

/// The length each rectangle level leads to (docs/LEVEL_DESIGN.md, section 3).
const _suggestedLength = <int, double>{1: 5, 2: 6, 3: 8, 4: 7.5};

/// Hint of a paper level (docs/LEVEL_DESIGN.md, section 8).
String paperHint(Level level, String Function(double) number) {
  final target = number(level.target);
  if (level.kind == LevelKind.roundPaper) {
    return 'radius × radius = $target ÷ ${number(schoolPi)} = '
        '${number(level.target / schoolPi)}. '
        'Which number times itself makes it?';
  }
  final length = number(_suggestedLength[level.id] ?? level.target);
  return 'Try a length of $length cm. The width is $target ÷ $length.';
}

/// Hint of the step a box level is on (docs/LEVEL_DESIGN.md, section 8).
String boxHint(BoxLevelSession session, String Function(double) number) {
  final box = session.giftbox;
  final h = box.height!;
  if (session.isCylinder) {
    final r = box.radius!;
    if (session.step == BoxStep.volume) {
      return 'radius × radius × height = ${number(session.targetVolume)} ÷ '
          '${number(schoolPi)} = ${number(session.targetVolume / schoolPi)}. '
          'The height is ${number(h)} cm.';
    }
    return 'The two circles are ${number(2 * schoolPi * r * r)} cm² and the '
        'curved side is ${number(2 * schoolPi * r * h)} cm². Add them.';
  }
  final l = box.length!;
  final w = box.width!;
  if (session.step == BoxStep.volume) {
    return 'Try ${number(l)} × ${number(w)}. '
        'The height is ${number(session.targetVolume)} ÷ ${number(l * w)}.';
  }
  return 'Add the three different faces, then multiply by ${number(2)}: '
      '${number(l * w)} + ${number(l * h)} + ${number(w * h)}, × ${number(2)}.';
}

/// What the player learns after typing another box with the right volume.
String otherBoxClue(BoxLevelSession session, String Function(double) number) {
  final box = session.giftbox;
  final height = '${number(box.height!)} cm high';
  if (session.isCylinder || session.otherBoxes < 2) {
    return 'The volume is right, but this box is $height. Try again.';
  }
  return 'The volume is right, but this box is $height and '
      '${number(box.width!)} cm wide. Try again.';
}
