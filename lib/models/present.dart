import 'package:geometry_game/models/localized_text.dart';

class Present {
  final int id;
  final LocalizedText name;

  const Present({required this.id, required this.name});

  factory Present.fromJson(Map<String, dynamic> json) {
    return Present(
      id: json['id'] as int,
      name: LocalizedText.fromJson(json['name'] as Map<String, dynamic>),
    );
  }
}
