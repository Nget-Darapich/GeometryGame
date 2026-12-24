import 'package:flutter/widgets.dart';
import 'package:geometry_game/models/level.dart';

enum AppLanguage { english, khmer }

/// One chapter of the level map: levels [first] to [last].
class Chapter {
  const Chapter(this.number, this.title, this.first, this.last);

  final int number;
  final String title;
  final int first;
  final int last;

  int get levelCount => last - first + 1;
  int get starsTotal => levelCount * 3;
}

const chapters = [
  Chapter(1, 'Rectangular paper', 1, 4),
  Chapter(2, 'Round paper', 5, 8),
  Chapter(3, 'Box surface and nets', 9, 12),
  Chapter(4, 'Cylinder surface', 13, 15),
];

Chapter chapterOf(int levelId) =>
    chapters.firstWhere((c) => levelId >= c.first && levelId <= c.last);

/// Progress and settings of the player.
///
/// Kept in memory only: saving it on the phone (US-13) is a separate task.
class AppState extends ChangeNotifier {
  AppState({required List<Level> levels})
    : levels = [...levels]..sort((a, b) => a.id.compareTo(b.id));

  final List<Level> levels;
  final Map<int, int> _stars = {};

  AppLanguage _language = AppLanguage.english;
  bool _khmerNumerals = false;
  bool _sound = true;
  bool _haptics = true;

  AppLanguage get language => _language;
  bool get khmerNumerals => _khmerNumerals;
  bool get sound => _sound;
  bool get haptics => _haptics;

  set language(AppLanguage value) => _change(() => _language = value);
  set khmerNumerals(bool value) => _change(() => _khmerNumerals = value);
  set sound(bool value) => _change(() => _sound = value);
  set haptics(bool value) => _change(() => _haptics = value);

  int get starsTotal => levels.length * 3;
  int get starsEarned => _stars.values.fold(0, (sum, s) => sum + s);
  int get levelsSolved => _stars.length;

  int starsOf(int levelId) => _stars[levelId] ?? 0;
  bool isSolved(int levelId) => _stars.containsKey(levelId);

  /// Level 1 is open; each passed level opens the next one (US-11).
  bool isOpen(int levelId) =>
      levelId == levels.first.id || isSolved(levelId) || isSolved(levelId - 1);

  int chapterStars(Chapter chapter) => [
    for (var id = chapter.first; id <= chapter.last; id++) starsOf(id),
  ].fold(0, (sum, s) => sum + s);

  bool isChapterSolved(Chapter chapter) => [
    for (var id = chapter.first; id <= chapter.last; id++) id,
  ].every(isSolved);

  /// The level "Continue" opens: the first one not solved, else the last.
  Level get currentLevel => levels.firstWhere(
    (level) => !isSolved(level.id),
    orElse: () => levels.last,
  );

  Level? levelAfter(Level level) {
    final index = levels.indexOf(level) + 1;
    return index < levels.length ? levels[index] : null;
  }

  /// Keeps the best result when a level is played again.
  void recordResult(int levelId, int stars) {
    if (isSolved(levelId) && starsOf(levelId) >= stars) return;
    _change(() => _stars[levelId] = stars);
  }

  void resetProgress() => _change(_stars.clear);

  String nameOf(Level level) => _language == AppLanguage.khmer
      ? level.present.name.kh
      : level.present.name.en;

  /// A size as the player reads it: at most 3 decimals, no zeros at the end,
  /// in Khmer digits when that setting is on.
  String number(double value) {
    var text = value.toStringAsFixed(3);
    text = text.replaceFirst(RegExp(r'\.?0+$'), '');
    if (!_khmerNumerals) return text;
    return String.fromCharCodes([
      for (final unit in text.codeUnits)
        unit >= 0x30 && unit <= 0x39 ? 0x17E0 + unit - 0x30 : unit,
    ]);
  }

  void _change(VoidCallback update) {
    update();
    notifyListeners();
  }
}

/// Gives every screen the [AppState] and rebuilds it when that changes.
class AppScope extends InheritedNotifier<AppState> {
  const AppScope({super.key, required AppState state, required super.child})
    : super(notifier: state);

  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;

  /// For callbacks: reads the state without listening to it.
  static AppState read(BuildContext context) =>
      context.getInheritedWidgetOfExactType<AppScope>()!.notifier!;
}
