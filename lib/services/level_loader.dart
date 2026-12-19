import 'dart:convert';

import 'package:flutter/services.dart' show AssetBundle, rootBundle;

class LevelLoader {
  // NOTE: load at the engine level
  final AssetBundle _bundle;

  LevelLoader({AssetBundle? bundle}) : _bundle = bundle ?? rootBundle;

  Future<T> load<T>(
    String path,
    T Function(Map<String, dynamic> json) fromJson,
  ) async {
    final raw = await _bundle.loadString(path);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return fromJson(decoded);
  }
}
