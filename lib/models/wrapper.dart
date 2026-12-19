class Wrapper {
  final List<String> rolls;
  final double minCut;
  final double maxCut;

  Wrapper({required this.rolls, required this.minCut, required this.maxCut});

  factory Wrapper.fromJson(Map<String, dynamic> json) {
    return Wrapper(
      rolls: (json['rolls'] as List<dynamic>).map((e) => e as String).toList(),
      minCut: (json['minCut'] as num).toDouble(),
      maxCut: (json['maxCut'] as num).toDouble(),
    );
  }
}
