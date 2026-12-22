// Checks the paper check for levels 1–8 (lib/gameplay/level_session.dart).
//
// Run: flutter test test/level_session_test.dart
//
// Level 1 is the fixture: rectangle paper, surface 15 cm², answer 5 × 3
// (docs/LEVEL_DESIGN.md). The test case numbers are the ones in docs/TEST.md.
// Levels are built by editing that JSON in memory, because pubspec.yaml
// declares no assets, so the LevelLoader cannot be used here.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:geometry_game/gameplay/level_session.dart';
import 'package:geometry_game/models/level.dart';

Map<String, dynamic> _baseJson() =>
    jsonDecode(File('assets/levels/level_01.json').readAsStringSync())
        as Map<String, dynamic>;

Level _level({
  String kind = 'rect_paper',
  double? target,
  String metric = 'cm²',
  String? status,
}) {
  final json = _baseJson();
  json['kind'] = kind;
  json['metric'] = metric;
  if (target != null) json['target'] = target;
  if (status != null) json['status'] = status;
  return Level.fromJson(json);
}

/// Level 7: round paper, surface 19.625 cm², answer r = 2.5.
LevelSession _roundLevel() => LevelSession(
  level: _level(kind: 'round_paper', target: 19.625),
);

void main() {
  group('reading what the pupil typed', () {
    test('reads whole numbers, points and commas', () {
      expect(parseMeasurement('5'), 5);
      expect(parseMeasurement('5.5'), 5.5);
      expect(parseMeasurement('2,5'), 2.5); // I-05
      expect(parseMeasurement(' 5 '), 5); // I-09
      expect(parseMeasurement('5.123456'), 5.123456); // I-08, kept as typed
    });

    test('reads Khmer numerals', () {
      expect(parseMeasurement('៥'), 5); // I-06
      expect(parseMeasurement('២,៥'), 2.5);
      expect(parseMeasurement('១២.៥'), 12.5);
    });

    test('returns null for anything that is not a size', () {
      for (final raw in [null, '', '   ', 'abc', '0', '0,0', '-5', '5,5,5', '5cm']) {
        expect(parseMeasurement(raw), isNull, reason: 'input "$raw"');
      }
    });
  });

  group('level 1, rectangle paper (surface 15 cm²)', () {
    LevelSession session() => LevelSession(level: _level());

    test('shows the surface to cover', () {
      expect(session().requiredSurface, 15);
      expect(session().status, LevelStatus.uncleared);
      expect(session().lastArea, isNull);
    });

    test('5 × 3 = 15 cm² is right', () {
      final s = session();
      expect(s.check(length: '5', width: '3'), PaperResult.right); // A-01
      expect(s.lastArea, 15);
      expect(s.status, LevelStatus.cleared);
      expect(s.attempts, 0);
    });

    test('4 × 3 is too small and 6 × 3 is too big', () {
      final s = session();
      expect(s.check(length: '4', width: '3'), PaperResult.tooSmall); // A-02
      expect(s.lastArea, 12);
      expect(s.check(length: '6', width: '3'), PaperResult.tooBig); // A-03
      expect(s.lastArea, 18);
      expect(s.attempts, 2);
      expect(s.isCleared, isFalse);
    });

    test('only the area counts: 3 × 5 and 7.5 × 2 are right too', () {
      expect(
        session().check(length: '3', width: '5'), // A-04, turned round
        PaperResult.right,
      );
      expect(
        session().check(length: '7.5', width: '2'), // A-05, another shape
        PaperResult.right,
      );
    });

    test('decimals, commas and Khmer numerals give the same answer', () {
      expect(
        session().check(length: '5,0', width: '3,0'), // A-06
        PaperResult.right,
      );
      expect(
        session().check(length: '៥', width: '៣'), // I-06
        PaperResult.right,
      );
    });

    test('bad input never counts as an answer', () {
      final s = session();
      final results = [
        s.check(), // nothing typed, I-01
        s.check(length: '', width: '3'),
        s.check(length: 'abc', width: '3'), // I-04
        s.check(length: '0', width: '3'), // I-02
        s.check(length: '-5', width: '3'), // I-03
        s.check(length: '5'), // width missing
      ];
      expect(results, everyElement(PaperResult.invalidInput));
      expect(s.attempts, 0);
      expect(s.lastArea, isNull);
      expect(s.status, LevelStatus.uncleared);
    });

    test('bad input after a wrong answer clears the stale area', () {
      final s = session();
      expect(s.check(length: '4', width: '3'), PaperResult.tooSmall);
      expect(s.check(length: '4', width: ''), PaperResult.invalidInput);
      expect(s.attempts, 1);
      expect(s.lastArea, isNull);
    });

    test('a very large number is too big, not a crash', () {
      final s = session();
      expect(s.check(length: '99999999', width: '99999999'), PaperResult.tooBig); // I-07
    });

    test('a rounding difference of 0.01 cm² is allowed, 0.03 cm² is not', () {
      expect(
        session().check(length: '5.001', width: '3'),
        PaperResult.right,
      ); // 15.003
      expect(
        session().check(length: '5.01', width: '3'),
        PaperResult.tooBig,
      ); // 15.03
      expect(
        session().check(length: '4.99', width: '3'),
        PaperResult.tooSmall,
      ); // 14.97
    });

    test('clearing is final: repeat checks are free and change nothing', () {
      final s = session();
      expect(s.check(length: '5', width: '3'), PaperResult.right);
      expect(s.check(length: '9', width: '9'), PaperResult.right); // I-10
      expect(s.check(), PaperResult.right);
      expect(s.attempts, 0);
      expect(s.lastArea, 15);
    });

    test('starts uncleared even when the level file says cleared', () {
      final s = LevelSession(level: _level(status: 'cleared'));
      expect(s.status, LevelStatus.uncleared);
    });
  });

  group('level 7, round paper (surface 19.625 cm²)', () {
    test('r = 2.5 is right: 2.5 × 2.5 × 3.14 = 19.625 cm²', () {
      final s = _roundLevel();
      expect(s.check(radius: '2.5'), PaperResult.right); // A-07
      expect(s.lastArea, closeTo(19.625, 1e-9));
      expect(s.status, LevelStatus.cleared);
    });

    test('r = 2 is too small and r = 3 is too big', () {
      final s = _roundLevel();
      expect(s.check(radius: '2'), PaperResult.tooSmall); // A-08
      expect(s.check(radius: '3'), PaperResult.tooBig); // A-09
      expect(s.attempts, 2);
    });

    test('the diameter typed instead of the radius is too big', () {
      expect(_roundLevel().check(radius: '5'), PaperResult.tooBig); // A-10
    });

    test('π is 3.14: r = 4.5 covers 63.585 cm²', () {
      // With the exact π the area would be 63.6172 cm², 0.03 cm² off, and the
      // level's own answer would be rejected.
      final s = LevelSession(
        level: _level(kind: 'round_paper', target: 63.585),
      );
      expect(s.check(radius: '4.5'), PaperResult.right); // A-07, level 8
      expect(s.lastArea, closeTo(63.585, 1e-9));
    });

    test('the radius must be a number the pupil can type', () {
      expect(_roundLevel().check(radius: '2,5'), PaperResult.right);
      expect(_roundLevel().check(radius: '២,៥'), PaperResult.right);
    });

    test('a rectangle level ignores the radius and a round level ignores the sides', () {
      expect(
        LevelSession(level: _level()).check(radius: '2.5'),
        PaperResult.invalidInput,
      );
      expect(
        _roundLevel().check(length: '5', width: '3'),
        PaperResult.invalidInput,
      );
    });
  });

  group('levels that cannot be played yet', () {
    test('box levels are refused until the format carries the box sizes', () {
      expect(
        () => LevelSession(level: _level(kind: 'box_surface', target: 54)),
        throwsUnsupportedError,
      );
      expect(
        () => LevelSession(level: _level(kind: 'cylinder_surface')),
        throwsUnsupportedError,
      );
    });

    test('a cm³ level is refused', () {
      expect(
        () => LevelSession(level: _level(metric: 'cm³')),
        throwsFormatException,
      );
    });
  });
}
