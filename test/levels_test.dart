import 'package:flutter_test/flutter_test.dart';

// Legacy suite for assets/levels/levels.json (T8). Catalog moved to level_01.json + session tests.
void main() {
  test('levels.json batch tests deferred', () {}, skip: 'use level_loader_test and level_session_test');
}