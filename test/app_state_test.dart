import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:geometry_game/models/level.dart';
import 'package:geometry_game/state/app_state.dart';

AppState _state() => AppState(
  levels: [
    for (var id = 1; id <= 15; id++)
      Level.fromJson(
        jsonDecode(
              File(
                'assets/levels/level_${id.toString().padLeft(2, '0')}.json',
              ).readAsStringSync(),
            )
            as Map<String, dynamic>,
      ),
  ],
);

void main() {
  test('only level 1 is open at the start (US-11)', () {
    final state = _state();
    expect(state.isOpen(1), isTrue);
    expect(state.isOpen(2), isFalse);
    expect(state.currentLevel.id, 1);
    expect(state.starsTotal, 45);
  });

  test('a passed level opens the next one and keeps the best stars', () {
    final state = _state()..recordResult(1, 2);
    expect(state.isOpen(2), isTrue);
    expect(state.isOpen(3), isFalse);
    expect(state.currentLevel.id, 2);

    state.recordResult(1, 1);
    expect(state.starsOf(1), 2);
    state.recordResult(1, 3);
    expect(state.starsOf(1), 3);
  });

  test('a chapter is solved with its last level, and reset clears all', () {
    final state = _state();
    for (var id = 1; id <= 4; id++) {
      expect(state.isChapterSolved(chapters.first), isFalse);
      state.recordResult(id, 3);
    }
    expect(state.isChapterSolved(chapters.first), isTrue);
    expect(state.chapterStars(chapters.first), 12);

    state.resetProgress();
    expect(state.starsEarned, 0);
    expect(state.isOpen(2), isFalse);
  });

  test('numbers have no zeros at the end, and Khmer digits when asked', () {
    final state = _state();
    expect(state.number(30), '30');
    expect(state.number(2.5), '2.5');
    expect(state.number(19.625), '19.625');
    expect(state.number(2 * 3.14 * 2), '12.56');
    state.khmerNumerals = true;
    expect(state.number(37.5), '៣៧.៥');
  });
}
