import 'package:geometry_game/models/giftbox.dart';
import 'package:geometry_game/models/level.dart';

class LevelValidator {
  // NOTE: validate at the engine level
  const LevelValidator();

  void check(Level level) {
    if (!level.target.isFinite || level.target < 0) {
      throw const FormatException(
        'The target value must be a finite number greater than 0',
      );
    }

    final box = level.giftbox;
    if (box != null) _checkGiftbox(box);
  }

  /// Every size a box level carries must be a positive number.
  void _checkGiftbox(Giftbox box) {
    for (final size in [box.length, box.width, box.height, box.radius]) {
      if (size != null && (!size.isFinite || size <= 0)) {
        throw const FormatException('A giftbox size must be greater than 0');
      }
    }
  }
}
