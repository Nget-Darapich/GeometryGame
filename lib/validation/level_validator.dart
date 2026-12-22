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

    if (level.giftbox != null) _checkGiftbox();
  }

  void _checkGiftbox() {}
}
