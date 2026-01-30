
import 'dart:convert';

import 'package:http/http.dart' as http;

class AyahApi {
  static Future<Map<String, dynamic>> getSurahWithTranslations(
    String surahNumber,
  ) async {
    final url = Uri.parse(
      'https://api.alquran.cloud/v1/surah/$surahNumber/editions/quran-uthmani,en.asad,en.pickthall',
    );
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        if (jsonData.containsKey('data') && jsonData['data'] is List) {
          final List<dynamic> editions = jsonData['data'];

          // استخراج النص العثماني
          final quranUthmani = editions[0]['ayahs']
              .map<String>((ayah) => ayah['text'] as String)
              .join('\n');

          // استخراج ترجمة Asad
          final enAsad = editions[1]['ayahs']
              .map<String>((ayah) => ayah['text'] as String)
              .join('\n');

          // استخراج ترجمة Pickthall
          final enPickthall = editions[2]['ayahs']
              .map<String>((ayah) => ayah['text'] as String)
              .join('\n');

          return {
            'quran-uthmani': quranUthmani,
            'en.asad': enAsad,
            'en.pickthall': enPickthall,
          };
        } else {
          throw Exception('Invalid data format');
        }
      } else {
        throw Exception('Failed to load surah: ${response.statusCode}');
      }
    } catch (e) {
      print("Error fetching data: $e");
      throw Exception('Failed to load surah: $e');
    }
  }
}

class Surah {
  final String id;
  final String number;
  final String nameAr;
  final String nameEn;
  final String nameEnTranslation;
  final String type;

  Surah({
    required this.id,
    required this.number,
    required this.nameAr,
    required this.nameEn,
    required this.nameEnTranslation,
    required this.type,
  });

  factory Surah.fromJson(Map<String, dynamic> json) {
    return Surah(
      id: json['id'] ?? '0',
      number: json['number'] ?? '0',
      nameAr: json['name_ar'] ?? 'غير معروف',
      nameEn: json['name_en'] ?? 'Unknown',
      nameEnTranslation: json['name_en_translation'] ?? 'Unknown Translation',
      type: json['type'] ?? 'Unknown',
    );
  }
}

class SurahApi {
  static Future<List<Surah>> getSurahs() async {
    final url = Uri.parse('https://alquran.vip/APIs/surahs');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        print('Response body: ${response.body}');
        return jsonData.map((surah) => Surah.fromJson(surah)).toList();
      } else {
        throw Exception('Failed to load surahs');
      }
    } catch (e) {
      print("Error fetching data: $e");
      throw Exception('Failed to load surahs: $e');
    }
  }
}

class Ayah {
  final int number;
  final String text;

  Ayah({required this.number, required this.text});

  factory Ayah.fromJson(Map<String, dynamic> json) {
    return Ayah(
      number: json['number'] ?? 0,
      text: json['text'] ?? 'غير متوفر',
    );
  }
}