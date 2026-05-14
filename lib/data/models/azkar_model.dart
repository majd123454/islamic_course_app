class Azkar {
  final String title;
  final List<AzkarContent> contents;

  Azkar({required this.title, required this.contents});

  factory Azkar.fromJson(Map<String, dynamic> json) {
    return Azkar(
      title: json['title'],
      contents: (json['content'] as List)
          .map((content) => AzkarContent.fromJson(content))
          .toList(),
    );
  }
}

class AzkarContent {
  final String zekr;
  final int repeat;
  final String? bless;

  AzkarContent({required this.zekr, required this.repeat, this.bless});

  factory AzkarContent.fromJson(Map<String, dynamic> json) {
    return AzkarContent(
      zekr: json['zekr'],
      repeat: json['repeat'],
      bless: json['bless'],
    );
  }
}
