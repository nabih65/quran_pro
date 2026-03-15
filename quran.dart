class Surah {
  final int id;
  final String name;
  final String englishName;
  final int ayahCount;
  final String type;

  Surah({
    required this.id,
    required this.name,
    required this.englishName,
    required this.ayahCount,
    required this.type,
  });

  factory Surah.fromJson(Map<String, dynamic> json) => Surah(
        id: json['number'],
        name: json['name'],
        englishName: json['englishName'],
        ayahCount: json['numberOfAyahs'],
        type: json['revelationType'],
      );
}

class QuranAyah {
  final int surah;
  final int number;
  final String text;
  final String audioUrl;
  final String reader;

  QuranAyah({
    required this.surah,
    required this.number,
    required this.text,
    required this.audioUrl,
    required this.reader,
  });
}