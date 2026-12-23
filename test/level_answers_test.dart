// T49 "Unit tests for the area check" (gicitc) / T18 in PLAN.md.
//
// Checks every level file in assets/levels against docs/LEVEL_DESIGN.md:
// the kind and surface of each level, the designed answer is right, and the
// common mistakes of LEVEL_DESIGN.md section 8 get the right message.
// Also adds the A-11 boundary of docs/TEST.md: 0.01 cm² off is right,
// 0.02 cm² off is not.
//
// A level whose file is not in the repository yet shows as skipped, not failed.
// Box levels 9-15 are added when LevelSession plays them.
//
// Run: flutter test test/level_answers_test.dart
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:geometry_game/gameplay/level_session.dart';
import 'package:geometry_game/models/level.dart';

/// Rectangle levels, docs/LEVEL_DESIGN.md section 3.
const _rectangles = {
  1: (surface: 15.0, length: 5.0, width: 3.0),
  2: (surface: 24.0, length: 6.0, width: 4.0),
  3: (surface: 48.0, length: 8.0, width: 6.0),
  4: (surface: 37.5, length: 7.5, width: 5.0),
};

/// Round levels, docs/LEVEL_DESIGN.md section 4.
const _circles = {
  5: (surface: 12.56, radius: 2.0),
  6: (surface: 28.26, radius: 3.0),
  7: (surface: 19.625, radius: 2.5),
  8: (surface: 63.585, radius: 4.5),
};

File _levelFile(int id) =>
    File('assets/levels/level_${id.toString().padLeft(2, '0')}.json');

Level _load(int id) => Level.fromJson(
  jsonDecode(_levelFile(id).readAsStringSync()) as Map<String, dynamic>,
);

/// What the pupil would type: 5.0 is typed as "5", 7.5 as "7.5".
String _typed(double cm) =>
    cm == cm.roundToDouble() ? cm.toInt().toString() : cm.toString();

String? _skipIfMissing(int id) {
  final file = _levelFile(id);
  return file.existsSync() ? null : '${file.path} is not in the repository yet';
}

void main() {
  group('level files', () {
    test('every file name matches its level id, and no id repeats', () {
      final files = Directory('assets/levels')
          .listSync()
          .whereType<File>()
          .where((f) => RegExp(r'level_\d{2}\.json$').hasMatch(f.path))
          .toList();
      expect(files, isNotEmpty);

      final ids = <int>{};
      for (final file in files) {
        final level = Level.fromJson(
          jsonDecode(file.readAsStringSync()) as Map<String, dynamic>,
        );
        expect(file.uri.pathSegments.last, _levelFile(level.id).uri.pathSegments.last,
            reason: '${file.path} holds level ${level.id}');
        expect(ids.add(level.id), isTrue, reason: 'level ${level.id} twice');
      }
    });
  });

  group('rectangle levels 1-4 (length × width)', () {
    _rectangles.forEach((id, answer) {
      group('level $id', () {
        late LevelSession session;
        late Level level;

        setUp(() {
          if (_skipIfMissing(id) != null) return;
          level = _load(id);
          session = LevelSession(level: level);
        });

        final skip = _skipIfMissing(id);
        final l = answer.length, w = answer.width;

        test('is a rectangle-paper level in cm² with the designed surface', () {
          expect(level.kind, LevelKind.rectPaper);
          expect(level.metric, Metric.cm2);
          expect(level.target, closeTo(answer.surface, 1e-9));
          expect(session.requiredSurface, closeTo(answer.surface, 1e-9));
        }, skip: skip);

        test('has an English and a Khmer name and prompt', () {
          expect(level.present.name.en.trim(), isNotEmpty);
          expect(level.present.name.kh.trim(), isNotEmpty);
          expect(level.prompt.en.trim(), isNotEmpty);
          expect(level.prompt.kh.trim(), isNotEmpty);
        }, skip: skip);

        test('the designed answer ${_typed(l)} × ${_typed(w)} is right', () {
          expect(session.check(length: _typed(l), width: _typed(w)),
              PaperResult.right);
          expect(session.isCleared, isTrue);
        }, skip: skip);

        test('the sides swapped are right too', () {
          expect(session.check(length: _typed(w), width: _typed(l)),
              PaperResult.right);
        }, skip: skip);

        test('one side 1 cm too short is too small', () {
          expect(session.check(length: _typed(l - 1), width: _typed(w)),
              PaperResult.tooSmall);
          expect(session.check(length: _typed(l), width: _typed(w - 1)),
              PaperResult.tooSmall);
        }, skip: skip);

        test('one side 1 cm too long is too big', () {
          expect(session.check(length: _typed(l + 1), width: _typed(w)),
              PaperResult.tooBig);
          expect(session.check(length: _typed(l), width: _typed(w + 1)),
              PaperResult.tooBig);
        }, skip: skip);

        test('two wrong answers are counted for the hint (US-07)', () {
          session.check(length: _typed(l - 1), width: _typed(w));
          session.check(length: _typed(l + 1), width: _typed(w));
          expect(session.attempts, 2);
          expect(session.isCleared, isFalse);
        }, skip: skip);
      });
    });
  });

  group('round levels 5-8 (radius × radius × 3.14)', () {
    _circles.forEach((id, answer) {
      group('level $id', () {
        late LevelSession session;
        late Level level;

        setUp(() {
          if (_skipIfMissing(id) != null) return;
          level = _load(id);
          session = LevelSession(level: level);
        });

        final skip = _skipIfMissing(id);
        final r = answer.radius;

        test('is a round-paper level in cm² with the designed surface', () {
          expect(level.kind, LevelKind.roundPaper);
          expect(level.metric, Metric.cm2);
          expect(level.target, closeTo(answer.surface, 1e-9));
        }, skip: skip);

        test('has an English and a Khmer name and prompt', () {
          expect(level.present.name.en.trim(), isNotEmpty);
          expect(level.present.name.kh.trim(), isNotEmpty);
          expect(level.prompt.en.trim(), isNotEmpty);
          expect(level.prompt.kh.trim(), isNotEmpty);
        }, skip: skip);

        test('the designed radius ${_typed(r)} is right', () {
          expect(session.check(radius: _typed(r)), PaperResult.right);
        }, skip: skip);

        test('a radius 0.1 cm too small or too big is rejected', () {
          expect(session.check(radius: _typed(r - 0.1)), PaperResult.tooSmall);
          expect(session.check(radius: _typed(r + 0.1)), PaperResult.tooBig);
        }, skip: skip);

        test('the diameter typed instead of the radius is too big', () {
          expect(session.check(radius: _typed(2 * r)), PaperResult.tooBig);
        }, skip: skip);

        test('a radius 0.5 cm too small is too small', () {
          expect(session.check(radius: _typed(r - 0.5)), PaperResult.tooSmall);
        }, skip: skip);
      });
    });
  });

  group('A-11: rounding difference on level 1 (15 cm²)', () {
    late LevelSession session;
    setUp(() => session = LevelSession(level: _load(1)));

    test('0.01 cm² more is right: 5 × 3.002', () {
      expect(session.check(length: '5', width: '3.002'), PaperResult.right);
    });
    test('0.01 cm² less is right: 5 × 2.998', () {
      expect(session.check(length: '5', width: '2.998'), PaperResult.right);
    });
    test('0.02 cm² more is too big: 5 × 3.004', () {
      expect(session.check(length: '5', width: '3.004'), PaperResult.tooBig);
    });
    test('0.02 cm² less is too small: 5 × 2.996', () {
      expect(session.check(length: '5', width: '2.996'), PaperResult.tooSmall);
    });
  });
}
