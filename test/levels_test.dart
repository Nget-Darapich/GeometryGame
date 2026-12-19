// // Checks every level in assets/levels/levels.json (plan task T8, level design).
// //
// // Run: flutter test test/levels_test.dart
// //
// // The test computes every surface again from what the player sees and applies
// // the game rule from docs/requirements.md: the paper is right when its area is
// // within 0.01 cm² of the surface, otherwise "too_small" or "too_big".
// // If you change a level in levels.json, this test must still pass.

// import 'dart:convert';
// import 'dart:io';

// import 'package:flutter_test/flutter_test.dart';

// double d(Object? x) => (x as num).toDouble();

// void main() {
//   final data = jsonDecode(
//     File('assets/levels/levels.json').readAsStringSync(),
//   ) as Map<String, dynamic>;
//   final pi = d(data['pi']);
//   final tolerance = d(data['tolerance']);
//   final levels = (data['levels'] as List).cast<Map<String, dynamic>>();

//   String judge(double area, double surface) {
//     if ((area - surface).abs() <= tolerance) return 'right';
//     return area < surface ? 'too_small' : 'too_big';
//   }

//   double paperArea(Map<String, dynamic> p) => p.containsKey('radius')
//       ? d(p['radius']) * d(p['radius']) * pi
//       : d(p['length']) * d(p['width']);

//   double trueSurface(Map<String, dynamic> level) {
//     final shown = level['shown'] as Map<String, dynamic>;
//     switch (level['kind']) {
//       case 'rect_paper':
//       case 'round_paper':
//         return d(shown['surface']);
//       case 'box_surface':
//         final b = shown['box'] as Map<String, dynamic>;
//         final l = d(b['length']), w = d(b['width']), h = d(b['height']);
//         return 2 * (l * w + l * h + w * h);
//       case 'cylinder_surface':
//         final b = shown['box'] as Map<String, dynamic>;
//         final r = d(b['radius']), h = d(b['height']);
//         return 2 * pi * r * r + 2 * pi * r * h;
//       default:
//         throw StateError('unknown kind ${level['kind']}');
//     }
//   }

//   String expectedKind(int id) {
//     if (id <= 4) return 'rect_paper';
//     if (id <= 8) return 'round_paper';
//     if (id <= 12) return 'box_surface';
//     return 'cylinder_surface';
//   }

//   int decimals(double v) {
//     final s = v.toString();
//     return s.endsWith('.0') || !s.contains('.') ? 0 : s.split('.')[1].length;
//   }

//   group('level list', () {
//     test('has 15 levels with ids 1 to 15 in order', () {
//       expect(levels.map((l) => l['id']).toList(), List.generate(15, (i) => i + 1));
//     });

//     test('uses a different present in each level', () {
//       final ids = levels.map((l) => (l['present'] as Map)['id']).toSet();
//       expect(ids.length, 15);
//     });

//     test('the first level of each group is the easiest', () {
//       double s(Map<String, dynamic> l) => trueSurface(l);
//       for (final g in [[1, 4], [5, 8], [9, 12], [13, 15]]) {
//         final first = levels[g[0] - 1], last = levels[g[1] - 1];
//         expect(s(first), lessThan(s(last)), reason: 'group ${g[0]}-${g[1]}');
//       }
//     });
//   });

//   for (final level in levels) {
//     final id = level['id'] as int;
//     final name = ((level['present'] as Map)['name'] as Map)['en'];

//     group('level $id ($name)', () {
//       final surface = trueSurface(level);
//       final answer = level['answer'] as Map<String, dynamic>;
//       final paper = answer['paper'] as Map<String, dynamic>;

//       test('is the right kind for its increment', () {
//         expect(level['kind'], expectedKind(id));
//       });

//       test('has English and Khmer names and hints', () {
//         final present = level['present'] as Map;
//         final hint = level['hint'] as Map;
//         for (final lang in ['en', 'km']) {
//           expect((present['name'] as Map)[lang], isNotEmpty);
//           expect(hint[lang], isNotEmpty);
//         }
//       });

//       if (answer.containsKey('surface')) {
//         test('the surface answer is right', () {
//           expect(judge(d(answer['surface']), surface), 'right',
//               reason: 'answer ${answer['surface']}, computed $surface');
//         });
//       }

//       test('the answer paper passes the check', () {
//         expect(judge(paperArea(paper), surface), 'right',
//             reason: 'paper area ${paperArea(paper)}, surface $surface');
//       });

//       test('paper sizes are positive with at most 2 decimals', () {
//         for (final key in ['length', 'width', 'radius']) {
//           if (!paper.containsKey(key)) continue;
//           final v = d(paper[key]);
//           expect(v, greaterThan(0));
//           expect(decimals(v), lessThanOrEqualTo(2), reason: '$key = $v');
//         }
//       });

//       if (paper.containsKey('radius')) {
//         test('a radius 0.1 cm off is rejected', () {
//           final r = d(paper['radius']);
//           expect(judge((r - 0.1) * (r - 0.1) * pi, surface), 'too_small');
//           expect(judge((r + 0.1) * (r + 0.1) * pi, surface), 'too_big');
//         });
//       }

//       test('common mistakes get the right message', () {
//         for (final w in (level['wrong'] as List).cast<Map<String, dynamic>>()) {
//           final area = w.containsKey('surface')
//               ? d(w['surface'])
//               : paperArea(w['paper'] as Map<String, dynamic>);
//           expect(judge(area, surface), w['expect'], reason: 'wrong case $w');
//         }
//       });
//     });
//   }
// }
