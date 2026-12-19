import 'package:geometry_game/models/level.dart';
import 'package:geometry_game/models/wrapper.dart';

class LevelValidator {
  // NOTE: validate at the engine level
  final Set<String>? validRolls;

  const LevelValidator({this.validRolls});

  void check(Level level) {
    if (!level.target.isFinite || level.target < 0) {
      throw const FormatException(
        'The target value must be a finite number greater than 0',
      );
    }

    final wrapper = level.wrapper;
    final giftbox = level.giftbox;

    if (wrapper != null) _checkWrapper(wrapper);
    if (giftbox != null) _checkGiftbox();
  }

  void _checkWrapper(Wrapper wrapper) {
    if (!wrapper.minCut.isFinite || wrapper.minCut < 0) {
      throw const FormatException(
        'The min cut must be a finite number greater than 0',
      );
    }
    if (!wrapper.maxCut.isFinite || wrapper.maxCut < 0) {
      throw const FormatException(
        'The max cut must be a finite number greater than 0',
      );
    }
    if (validRolls != null && !wrapper.rolls.every(validRolls!.contains)) {
      throw const FormatException("There's an unknown wrapper roll.");
    }
  }

  void _checkGiftbox() {}
}
