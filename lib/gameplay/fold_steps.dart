import 'package:geometry_game/gameplay/level_session.dart';
import 'package:geometry_game/models/level.dart';

/// What is drawn above a fold step.
sealed class FoldPicture {
  const FoldPicture();
}

/// A picture of the design, `assets/folds/level_XX_step.png`.
class FoldImage extends FoldPicture {
  const FoldImage(this.asset);
  final String asset;
}

/// The flat card with the sizes of this level.
class FoldNet extends FoldPicture {
  const FoldNet();
}

/// The present going into its box.
class FoldPutInside extends FoldPicture {
  const FoldPutInside();
}

class FoldStep {
  const FoldStep(this.text, this.picture);
  final String text;
  final FoldPicture picture;
}

/// The fold guide shown after a level is passed (docs/LEVEL_DESIGN.md,
/// section 7).
class FoldGuide {
  const FoldGuide(this.steps, this.done);
  final List<FoldStep> steps;
  final FoldPicture done;
}

FoldImage _image(int level, Object step) => FoldImage(
  'assets/folds/level_${level.toString().padLeft(2, '0')}_$step.png',
);

FoldGuide _fromDesign(int level, List<String> texts) => FoldGuide([
  for (final (i, text) in texts.indexed) FoldStep(text, _image(level, i + 1)),
], _image(level, 'done'));

FoldGuide foldGuideFor(Level level, String Function(double) number) {
  final name = level.present.name.en;
  final present = name == 'Mini CD' ? name : name.toLowerCase();
  switch (level.id) {
    case 1 || 2 || 3 || 4:
      return _fromDesign(level.id, [
        'Place the $present face down in the middle of the paper.',
        'Bring one side of the paper over the gift and tape it down.',
        'Pull the other side over so it overlaps the first, then tape the seam.',
        'At one end, tuck the sides in to make two neat triangle corners.',
        'Fold the bottom flap up over the corners and tape it. Repeat at the other end.',
        'Tie a ribbon around the gift and finish with a bow.',
      ]);
    case 5:
      return _fromDesign(5, [
        'Place the ball in the center of the wrapping paper.',
        'Roll the paper around the ball into a tube.',
        'Tape the seam shut with clear tape.',
        'Twist both ends tightly around the ball.',
        'Tie a ribbon bow on each twisted end.',
      ]);
    case 6:
      return _fromDesign(6, [
        'Prepare wrapping paper with two dashed circles: clock face and rim depth.',
        'Cut 16 slits around the edge, stopping at the rim depth line.',
        'Place the wall clock face down in the center, inside the 16 tabs.',
        'Fold tab 1 flat inward over the back of the clock.',
        'Fold the other tabs in order, overlapping like a fan.',
        'Tuck the last tab under tab 1 and close the center with a round sticker.',
      ]);
    case 7:
      return _fromDesign(7, [
        'Cut a square sheet (side = 2.5 × globe height) and turn it like a diamond.',
        'Place the globe down diagonally: top towards corner A, base near bottom-left.',
        'Fold corner C up over the stand to start a tight diagonal crease.',
        'Roll corner D toward B into a cone, keeping corner A sharp.',
        'Tape along the long seam and reinforce the tip at A.',
        'Leave 3 cm below the stand and trim the bottom strip with scissors.',
        'Snip 6–8 tabs around the bottom rim, fold them inward and tape flat.',
        'Pinch lightly for pyramid edges and finish with a ribbon bow and gift tag.',
      ]);
    case 8:
      return _fromDesign(8, [
        'Cut a square sheet of wrapping paper and turn it like a diamond.',
        'Place the mini CD in the center (add a thin sleeve if bare).',
        'Fold bottom corner C upward past the center of the disc.',
        'Fold left corner D across the center over corner C.',
        'Fold right corner B across the center and tape the seam.',
        'Fold top corner A down into a crisp triangle envelope flap.',
        'Seal the tip of flap A with a decorative round sticker.',
        'Tie a thin ribbon around the envelope and add a gift tag.',
      ]);
    case 9:
      return _fromDesign(9, [
        'On a big sheet of paper, draw a cross net of 6 squares, 3 × 3 cm each.',
        'Add glue tabs along the side edges and a tuck flap on the top lid.',
        'Cut along the solid outer outline. Do not cut the fold lines inside.',
        'Score all dashed lines with a ruler so every crease folds crisply.',
        'Pre-fold all walls, tabs and the lid inward along the scored lines.',
        'Put glue on the tabs and press the 4 walls together into an open box.',
        'Place the puzzle cube inside and fold the lid over the top.',
        'Tuck the lid flap inside and tie a ribbon. Your gift box is finished!',
      ]);
    case 10 || 11 || 12:
      final box = level.giftbox!;
      final l = number(box.length!);
      final w = number(box.width!);
      final h = number(box.height!);
      final own = level.id == 10;
      return FoldGuide([
        FoldStep(
          own
              ? 'On card paper, draw the net: lid and base $l × $w cm, and 4 walls $l × $h cm.'
              : 'On card paper, draw the net: lid and base $l × $w cm, 2 walls $l × $h cm and 2 walls $w × $h cm.',
          own ? _image(10, 1) : const FoldNet(),
        ),
        FoldStep(
          'Add 4 glue tabs along the left and right walls, and 1 tuck flap on the lid.',
          _image(10, 2),
        ),
        FoldStep(
          'Cut along the solid outer outline only, not the dashed fold lines.',
          _image(10, 3),
        ),
        FoldStep(
          'Score all dashed fold lines with a ruler so every crease bends crisply.',
          _image(10, 4),
        ),
        FoldStep(
          'Pre-fold all 4 walls, the glue tabs and the lid inward to 90°.',
          _image(10, 5),
        ),
        FoldStep(
          'Put glue on the corner tabs and press the 4 walls together into a box.',
          _image(10, 6),
        ),
        FoldStep(
          'Place the $present inside the box and swing the lid down to close it.',
          own ? _image(10, 7) : const FoldPutInside(),
        ),
        FoldStep(
          'Tuck the lid flap inside and tie a ribbon. Your gift box is finished!',
          _image(10, 8),
        ),
      ], _image(10, 'done'));
    default:
      final box = level.giftbox!;
      final r = box.radius!;
      final h = number(box.height!);
      final side = number(2 * schoolPi * r);
      final across = number(2 * r);
      final own = level.id == 13;
      return FoldGuide([
        FoldStep(
          'Cut 4 card parts: wall ($side × $h cm plus tab strips), bottom disc ($across cm across), lid disc (3 mm wider) and lid rim.',
          own ? _image(13, 1) : const FoldNet(),
        ),
        FoldStep(
          'Score along the 1.5 cm strip and snip tabs every 2 cm on the wall and the lid rim.',
          _image(13, 2),
        ),
        FoldStep(
          'Roll the wall around a round form and glue the 2 cm seam tab to make a tube.',
          _image(13, 3),
        ),
        FoldStep(
          'Fold the tabs inward 90°, add glue and press the bottom disc onto them.',
          _image(13, 4),
        ),
        FoldStep(
          'Build the lid: roll the lid rim, fold its tabs inward and glue the lid disc on top.',
          _image(13, 5),
        ),
        FoldStep(
          'Press paper discs inside the bottom and the lid to cover the tabs.',
          _image(13, 6),
        ),
        FoldStep(
          'Place the $present inside the box and slide the lid over the top.',
          own ? _image(13, 7) : const FoldPutInside(),
        ),
        FoldStep(
          'Tie a ribbon and a bow around the box. Your gift box is finished!',
          _image(13, 8),
        ),
      ], _image(13, 'done'));
  }
}
