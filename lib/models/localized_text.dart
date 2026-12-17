class LocalizedText {
  final String en;
  final String kh;

  LocalizedText({required this.en, required this.kh});

  factory LocalizedText.fromJson(Map<String, dynamic> json) {
    return LocalizedText(en: json['en'] as String, kh: json['kh'] as String);
  }
}
