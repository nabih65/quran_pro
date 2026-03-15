import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/quran.dart';

class QuranService {
  static const String apiBase = 'http://api.alquran.cloud/v1';
  
  static const Map<String, String> readers = {
    'مشاري العفاسي': 'afasy',
    'الحصري': 'husary',
    'المنشاوي': 'manshawi',
    'عبد الباسط': 'abdulbasit',
    'الحليل': 'halil',
  };

  static Future<List<Surah>> getSurahs() async {
    try {
      final response = await http.get(Uri.parse('$apiBase/surah'));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return (data['data'] as List)
            .map((json) => Surah.fromJson(json))
            .toList();
      }
    } catch (e) {
      print('Error loading surahs: $e');
    }
    return [];
  }

  static String getAyahAudio(int surah, int ayah, String reader) {
    return 'https://download.quranicaudio.com/quran/${readers[reader]!}/$surah/$ayah.mp3';
  }
}