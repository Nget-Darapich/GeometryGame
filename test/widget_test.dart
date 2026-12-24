import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:geometry_game/main.dart';
import 'package:geometry_game/models/level.dart';

void main() {
  testWidgets('the app goes from the first screen to Home', (tester) async {
    final levels = [
      for (var id = 1; id <= 15; id++)
        Level.fromJson(
          jsonDecode(
                File(
                  'assets/levels/level_${id.toString().padLeft(2, '0')}.json',
                ).readAsStringSync(),
              )
              as Map<String, dynamic>,
        ),
    ];
    await tester.pumpWidget(GeometryGameApp(levels: levels));
    expect(find.text('GiftFit'), findsOneWidget);

    await tester.ensureVisible(find.text('Skip for now'));
    await tester.tap(find.text('Skip for now'));
    await tester.pumpAndSettle();

    expect(find.text('Geometry'), findsOneWidget);
    expect(find.text('Levels'), findsOneWidget);
    expect(find.text('Pencil case'), findsOneWidget);
  });
}
