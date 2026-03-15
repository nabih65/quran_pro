class Hadith {
  final String text;
  final String book;
  final int number;
  final String grade;

  Hadith({
    required this.text,
    required this.book,
    required this.number,
    required this.grade,
  });

  factory Hadith.fromJson(Map<String, dynamic> json) => Hadith(
        text: json['text_ar'] ?? '',
        book: json['book'] ?? '',
        number: json['hadith_no'] ?? 0,
        grade: json['grade'] ?? 'صحيح',
      );
}