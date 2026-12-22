import 'package:geometry_game/models/giftbox.dart';
import 'package:geometry_game/models/localized_text.dart';
import 'package:geometry_game/models/present.dart';
import 'package:geometry_game/models/wrapper.dart';

class Level {
  final int id;
  final LevelKind kind;
  final Present present;
  final LocalizedText prompt;
  final Metric metric;
  final double target;
  final Wrapper? wrapper;
  final Giftbox? giftbox;
  final LevelStatus status;

  const Level({
    required this.id,
    required this.kind,
    required this.present,
    required this.prompt,
    required this.metric,
    required this.target,
    this.status = LevelStatus.uncleared,
    this.wrapper,
    this.giftbox,
  }) : assert(
         (wrapper == null) ^ (giftbox == null),
         'Provide either wrapper or gift box, not both.',
       );

  factory Level.fromJson(Map<String, dynamic> json) {
    final wrapper = json['wrapper'] as Map<String, dynamic>?;
    final giftbox = json['giftbox'] as Map<String, dynamic>?;

    return Level(
      id: json['id'] as int,
      kind: LevelKind.fromWire(json['kind'] as String),
      present: Present.fromJson(json['present'] as Map<String, dynamic>),
      prompt: LocalizedText.fromJson(json['prompt'] as Map<String, dynamic>),
      metric: Metric.fromWire(json['metric'] as String),
      status: LevelStatus.fromWire(json['status'] as String?),
      target: (json['target'] as num).toDouble(),
      wrapper: wrapper != null ? Wrapper.fromJson(wrapper) : null,
      giftbox: giftbox != null ? Giftbox.fromJson(giftbox) : null,
    );
  }
}

/// What kind of problem a level asks (wire names follow the level design).
enum LevelKind {
  /// Paper for a flat present whose surface is shown: length × width.
  rectPaper('rect_paper'),

  /// Paper for a round present whose surface is shown: radius × radius × 3.14.
  roundPaper('round_paper'),

  /// A box is shown; the player finds its surface, then the paper.
  boxSurface('box_surface'),

  /// A round box is shown; the player finds its surface, then the paper.
  cylinderSurface('cylinder_surface');

  final String wire;

  const LevelKind(this.wire);

  static LevelKind fromWire(String raw) => switch (raw) {
    'rect_paper' => LevelKind.rectPaper,
    'round_paper' => LevelKind.roundPaper,
    'box_surface' => LevelKind.boxSurface,
    'cylinder_surface' => LevelKind.cylinderSurface,
    _ => throw FormatException('Unknown level kind: $raw'),
  };
}

enum Metric {
  cm2('cm²'),
  cm3('cm³');

  final String wire;

  const Metric(this.wire);

  static Metric fromWire(String raw) => switch (raw) {
    'cm²' => Metric.cm2,
    'cm³' => Metric.cm3,
    _ => throw FormatException('Unknown metric: $raw'),
  };
}

enum LevelStatus {
  uncleared('uncleared'),
  inProgress('inProgress'),
  cleared('cleared');

  final String wire;

  const LevelStatus(this.wire);

  static LevelStatus fromWire(String? raw) => switch (raw) {
    'uncleared' => LevelStatus.uncleared,
    'inProgress' => LevelStatus.inProgress,
    'cleared' => LevelStatus.cleared,
    _ => LevelStatus.uncleared,
  };
}
