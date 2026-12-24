// The box levels 9–15: every level file against docs/LEVEL_DESIGN.md, and the
// two steps of BoxLevelSession.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:geometry_game/gameplay/box_level_session.dart';
import 'package:geometry_game/gameplay/hints.dart';
import 'package:geometry_game/models/giftbox.dart';
import 'package:geometry_game/models/level.dart';

/// docs/LEVEL_DESIGN.md, sections 5 and 6.
const _boxes = {
  9: (l: '3', w: '3', h: '3', volume: 27.0, surface: '54'),
  10: (l: '4', w: '4', h: '2', volume: 32.0, surface: '64'),
  11: (l: '5', w: '4', h: '3', volume: 60.0, surface: '94'),
  12: (l: '10', w: '6', h: '2.5', volume: 150.0, surface: '200'),
};
const _cylinders = {
  13: (r: '2', h: '5', volume: 62.8, surface: '87.92'),
  14: (r: '4', h: '3', volume: 150.72, surface: '175.84'),
  15: (r: '5', h: '6', volume: 471.0, surface: '345.4'),
};

Level _load(int id) => Level.fromJson(
  jsonDecode(
        File(
          'assets/levels/level_${id.toString().padLeft(2, '0')}.json',
        ).readAsStringSync(),
      )
      as Map<String, dynamic>,
);

BoxLevelSession _session(int id) => BoxLevelSession(level: _load(id));

void main() {
  _boxes.forEach((id, box) {
    test('level $id: designed volume, sizes and surface', () {
      final session = _session(id);
      expect(session.targetVolume, closeTo(box.volume, 1e-9));
      expect(
        session.checkVolume(length: box.l, width: box.w, height: box.h),
        BoxResult.right,
      );
      expect(session.checkSurface(box.surface), BoxResult.right);
      expect(session.isCleared, isTrue);
      expect(session.attempts, 0);
    });
  });

  _cylinders.forEach((id, box) {
    test('level $id: designed volume, sizes and surface', () {
      final session = _session(id);
      expect(session.targetVolume, closeTo(box.volume, 1e-9));
      expect(
        session.checkVolume(radius: box.r, height: box.h),
        BoxResult.right,
      );
      expect(session.checkSurface(box.surface), BoxResult.right);
      expect(session.isCleared, isTrue);
    });
  });

  group('step 1, the volume', () {
    test('a box turned on its side is the same box', () {
      expect(
        _session(11).checkVolume(length: '3', width: '5', height: '4'),
        BoxResult.right,
      );
    });

    test('another box with the right volume costs no star', () {
      final session = _session(9);
      expect(
        session.checkVolume(length: '9', width: '3', height: '1'),
        BoxResult.otherBox,
      );
      expect(session.step, BoxStep.volume);
      expect(session.attempts, 0);
      expect(session.otherBoxes, 1);
    });

    test('too small and too big count as tries, bad input does not', () {
      final session = _session(9);
      expect(
        session.checkVolume(length: '3', width: '3', height: '2'),
        BoxResult.tooSmall,
      );
      expect(
        session.checkVolume(length: '3', width: '3', height: '4'),
        BoxResult.tooBig,
      );
      for (final bad in ['', '0', 'abc']) {
        expect(
          session.checkVolume(length: bad, width: '3', height: '3'),
          BoxResult.invalidInput,
        );
      }
      expect(session.attempts, 2);
      expect(starsFor(session.attempts), 1);
    });

    test('the diameter typed instead of the radius is too big', () {
      expect(
        _session(13).checkVolume(radius: '4', height: '5'),
        BoxResult.tooBig,
      );
    });

    test('Khmer digits and a comma are read', () {
      expect(
        _session(12).checkVolume(length: '១០', width: '៦', height: '២,៥'),
        BoxResult.right,
      );
    });
  });

  group('step 2, the surface', () {
    test('cannot be checked before step 1', () {
      expect(() => _session(9).checkSurface('54'), throwsStateError);
    });

    test('only three faces is too small', () {
      final session = _session(9)
        ..checkVolume(length: '3', width: '3', height: '3');
      expect(session.checkSurface('27'), BoxResult.tooSmall);
      expect(session.attempts, 1);
    });

    test('the curved side without the circles is too small', () {
      final session = _session(13)..checkVolume(radius: '2', height: '5');
      expect(session.checkSurface('62.8'), BoxResult.tooSmall);
    });
  });

  group('levels that cannot be played are refused', () {
    test('a paper level', () {
      expect(() => _session(1), throwsFormatException);
    });

    test('a target that is not the volume of the box', () {
      final level = _load(9);
      expect(
        () => BoxLevelSession(
          level: Level(
            id: 9,
            kind: level.kind,
            present: level.present,
            prompt: level.prompt,
            metric: level.metric,
            target: 28,
            giftbox: const Giftbox(length: 3, width: 3, height: 3),
          ),
        ),
        throwsFormatException,
      );
    });
  });
}
