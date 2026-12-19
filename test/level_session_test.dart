// Checks the wrapper roll session (lib/gameplay/level_session.dart).
//
// Run: flutter test test/level_session_test.dart
//
// Level 1 is the fixture: target 15 cm², rolls 10cm / 40cm / 70cm, cut between
// 1 and 100 cm. Only 10 × 1.5 passes; 40 × 0.375 has the right area but is not
// a legal cut. Other cases are built by editing that JSON in memory, because
// pubspec.yaml declares no assets, so the LevelLoader cannot be used here.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:geometry_game/gameplay/level_session.dart';
import 'package:geometry_game/models/level.dart';

Map<String, dynamic> _baseJson() =>
    jsonDecode(File('assets/levels/level_01.json').readAsStringSync())
        as Map<String, dynamic>;

Level _level({
  List<String>? rolls,
  double? minCut,
  double? maxCut,
  double? target,
  String metric = 'cm²',
  String? status,
  bool giftbox = false,
}) {
  final json = _baseJson();
  json['metric'] = metric;
  if (target != null) json['target'] = target;
  if (status != null) json['status'] = status;

  final wrapper = json['wrapper'] as Map<String, dynamic>;
  if (rolls != null) wrapper['rolls'] = rolls;
  if (minCut != null) wrapper['minCut'] = minCut;
  if (maxCut != null) wrapper['maxCut'] = maxCut;

  if (giftbox) {
    json.remove('wrapper');
    json['giftbox'] = <String, dynamic>{};
  }
  return Level.fromJson(json);
}

LevelSession _level1({String roll = '10cm'}) =>
    LevelSession(level: _level())..selectRoll(roll);

void main() {
  group('level 1 spec', () {
    test('reads rolls, cut bounds and solvability from the level', () {
      final session = LevelSession(level: _level());
      expect(session.rolls, ['10cm', '40cm', '70cm']);
      expect(session.minCut, 1);
      expect(session.maxCut, 100);
      expect(session.isSolvable, isTrue);
      expect(session.selectedRoll, isNull);
      expect(session.rollWidth, isNull);
      expect(session.sheet, isNull);
      expect(session.attempts, 0);
      expect(session.status, LevelStatus.uncleared);
    });

    test('starts uncleared even when the level file says cleared', () {
      final session = LevelSession(level: _level(status: 'cleared'));
      expect(session.status, LevelStatus.uncleared);
    });

    test('selecting a roll alone puts the level in progress', () {
      expect(_level1().status, LevelStatus.inProgress);
    });
  });

  group('cutting on level 1 (15 cm², roll 10cm)', () {
    test('10 × 1.5 is right and yields the sheet', () {
      final session = _level1();
      expect(session.cut(1.5), CutOutcome.right);
      expect(session.sheet, (rollWidth: 10.0, cutLength: 1.5));
      expect(session.status, LevelStatus.cleared);
      expect(session.attempts, 0);
    });

    test('inside the cut bounds the area decides', () {
      final session = _level1();
      expect(session.cut(1), CutOutcome.tooSmall); // 10 cm²
      expect(session.cut(2), CutOutcome.tooBig); // 20 cm²
      expect(session.attempts, 2);
      expect(session.isCleared, isFalse);
      expect(session.selectedRoll, '10cm');
    });

    test('cut bounds are checked before the area', () {
      final session = _level1();
      expect(session.cut(0.5), CutOutcome.tooShort); // 5 cm² *and* under minCut
      expect(session.cut(101), CutOutcome.tooLong);
      expect(session.attempts, 2);
    });

    test('an area-correct but illegal cut is rejected', () {
      final session = _level1(roll: '40cm');
      expect(session.cut(0.375), CutOutcome.tooShort); // 40 × 0.375 = 15 cm²
      expect(session.sheet, isNull);
      expect(session.status, LevelStatus.inProgress);
    });

    test('invalid lengths never count as an answer', () {
      final session = _level1();
      for (final bad in [0.0, -5.0, double.nan, double.infinity]) {
        expect(session.cut(bad), CutOutcome.invalidLength);
      }
      expect(session.attempts, 0);
      expect(session.status, LevelStatus.inProgress);
    });

    test('clearing is final: repeat checks are free and change nothing', () {
      final session = _level1();
      expect(session.cut(1.5), CutOutcome.right);
      expect(session.cut(2), CutOutcome.right);
      session.selectRoll('70cm');
      expect(session.selectedRoll, '10cm');
      expect(session.attempts, 0);
      expect(session.sheet, (rollWidth: 10.0, cutLength: 1.5));
    });

    test('a roll can be changed until the level is cleared', () {
      final session = _level1();
      session.selectRoll('40cm');
      expect(session.rollWidth, 40);
      expect(session.attempts, 0);
    });
  });

  group('tolerance', () {
    // Target 16 and a 1 cm roll make the product exact, so only the tolerance
    // decides; the cuts are binary-exact to stay off the rounding boundary.
    LevelSession session() => LevelSession(
      level: _level(rolls: ['1cm'], minCut: 0.01, maxCut: 100, target: 16),
    )..selectRoll('1cm');

    test('0.0078125 cm² off is right, 0.015625 cm² off is too small / too big', () {
      expect(session().cut(16.0078125), CutOutcome.right);
      expect(session().cut(16.015625), CutOutcome.tooBig);
      expect(session().cut(15.984375), CutOutcome.tooSmall);
    });
  });

  group('solvability', () {
    test('false when minCut rules out every roll', () {
      // 15 / 10 = 1.5, 15 / 40 = 0.375, 15 / 70 = 0.214 — all under minCut 5.
      expect(LevelSession(level: _level(minCut: 5)).isSolvable, isFalse);
    });

    test('false when the cut needed is past maxCut', () {
      expect(
        LevelSession(level: _level(rolls: ['10cm'], target: 1001)).isSolvable,
        isFalse,
      );
    });

    test('false when minCut is above maxCut', () {
      expect(
        LevelSession(level: _level(minCut: 5, maxCut: 2)).isSolvable,
        isFalse,
      );
    });
  });

  group('bad level data and bad calls', () {
    test('cutting before selecting a roll is a StateError', () {
      final session = LevelSession(level: _level());
      expect(() => session.cut(1.5), throwsStateError);
    });

    test('an unknown roll name is an ArgumentError', () {
      final session = LevelSession(level: _level());
      expect(() => session.selectRoll('25cm'), throwsArgumentError);
      expect(session.selectedRoll, isNull);
    });

    test('a cm³ wrapper level is rejected', () {
      expect(
        () => LevelSession(level: _level(metric: 'cm³')),
        throwsFormatException,
      );
    });

    test('a gift box level is rejected', () {
      expect(
        () => LevelSession(level: _level(giftbox: true)),
        throwsFormatException,
      );
    });

    test('an unreadable or zero-width roll label is rejected', () {
      expect(
        () => LevelSession(level: _level(rolls: ['ten'])),
        throwsFormatException,
      );
      expect(
        () => LevelSession(level: _level(rolls: ['0cm'])),
        throwsFormatException,
      );
    });
  });
}
