import 'package:geometry_game/models/localized_text.dart';
import 'package:geometry_game/models/present.dart';

class Level {
  final int id;
  final Present present;
  final LocalizedText prompt;
  final double target;

  const Level({
    required this.id,
    required this.present,
    required this.prompt,
    required this.target,
  });

  factory Level.fromJson(Map<String, dynamic> json) {
    return Level(
      id: json['id'] as int,
      present: Present.fromJson(json['present'] as Map<String, dynamic>),
      prompt: LocalizedText.fromJson(json['prompt'] as Map<String, dynamic>),
      target: (json['target'] as num).toDouble(),
    );
  }
}
