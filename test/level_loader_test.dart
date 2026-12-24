import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:geometry_game/models/level.dart';

void main() {
  group('JSON decoding', () {
    test('decodes nested Level', () async {
      final rawJson = await File('assets/levels/level_01.json').readAsString();
      final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
      final level = Level.fromJson(decoded);

      expect(level.present.name.en, "Pencil case");
    });
  });
}
