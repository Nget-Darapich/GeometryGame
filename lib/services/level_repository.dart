import 'package:geometry_game/models/level.dart';
import 'package:geometry_game/services/level_loader.dart';
import 'package:geometry_game/validation/level_validator.dart';

/// Loads the levels of the game, `assets/levels/level_01.json` to `_15.json`.
class LevelRepository {
  LevelRepository({LevelLoader? loader}) : _loader = loader ?? LevelLoader();

  static const levelCount = 15;

  final LevelLoader _loader;

  Future<List<Level>> loadAll() async {
    const validator = LevelValidator();
    final levels = await Future.wait([
      for (var id = 1; id <= levelCount; id++)
        _loader.load(
          'assets/levels/level_${id.toString().padLeft(2, '0')}.json',
          Level.fromJson,
        ),
    ]);
    levels.forEach(validator.check);
    return levels;
  }
}
