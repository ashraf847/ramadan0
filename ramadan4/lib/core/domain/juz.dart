// juz_model.dart
import 'dart:convert';

import 'package:hijri/hijri_calendar.dart';
import 'package:http/http.dart' as http show get;

class Ayah {
  final int number;
  final String text;
  final Surah surah;
  final int numberInSurah;
  final int juz;
  final int manzil;
  final int page;
  final int ruku;
  final int hizbQuarter;
  final bool sajda;

  Ayah({
    required this.number,
    required this.text,
    required this.surah,
    required this.numberInSurah,
    required this.juz,
    required this.manzil,
    required this.page,
    required this.ruku,
    required this.hizbQuarter,
    required this.sajda,
  });
factory Ayah.fromJson(Map<String, dynamic> json) {
  // استخراج قيمة `sajda` من الـ Map
  bool sajdaValue = false;
  if (json['sajda'] is Map) {
    sajdaValue = json['sajda']['recommended'] ?? false; // استخدم القيمة المناسبة
  } else if (json['sajda'] is bool) {
    sajdaValue = json['sajda'];
  }

  return Ayah(
    number: json['number'],
    text: json['text'],
    surah: Surah.fromJson(json['surah']),
    numberInSurah: json['numberInSurah'],
    juz: json['juz'],
    manzil: json['manzil'],
    page: json['page'],
    ruku: json['ruku'],
    hizbQuarter: json['hizbQuarter'],
    sajda: sajdaValue, // استخدام القيمة المستخرجة
  );
}
}

class Surah {
  final int number;
  final String name;
  final String englishName;
  final String englishNameTranslation;
  final String revelationType;
  final int numberOfAyahs;

  Surah({
    required this.number,
    required this.name,
    required this.englishName,
    required this.englishNameTranslation,
    required this.revelationType,
    required this.numberOfAyahs,
  });

  factory Surah.fromJson(Map<String, dynamic> json) {
    return Surah(
      number: json['number'],
      name: json['name'],
      englishName: json['englishName'],
      englishNameTranslation: json['englishNameTranslation'],
      revelationType: json['revelationType'],
      numberOfAyahs: json['numberOfAyahs'],
    );
  }
}

class Edition {
  final String identifier;
  final String language;
  final String name;
  final String englishName;
  final String format;
  final String type;
  final String direction;

  Edition({
    required this.identifier,
    required this.language,
    required this.name,
    required this.englishName,
    required this.format,
    required this.type,
    required this.direction,
  });

  factory Edition.fromJson(Map<String, dynamic> json) {
    return Edition(
      identifier: json['identifier'],
      language: json['language'],
      name: json['name'],
      englishName: json['englishName'],
      format: json['format'],
      type: json['type'],
      direction: json['direction'],
    );
  }
}

class JuzData {
  final int number;
  final List<Ayah> ayahs;
  final Edition edition;

  JuzData({
    required this.number,
    required this.ayahs,
    required this.edition,
  });

  factory JuzData.fromJson(Map<String, dynamic> json) {
    return JuzData(
      number: json['number'],
      ayahs: List<Ayah>.from(json['ayahs'].map((x) => Ayah.fromJson(x))),
      edition: Edition.fromJson(json['edition']),
    );
  }
}

class JuzResponse {
  final int code;
  final String status;
  final JuzData data;

  JuzResponse({
    required this.code,
    required this.status,
    required this.data,
  });

  factory JuzResponse.fromJson(Map<String, dynamic> json) {
    return JuzResponse(
      code: json['code'],
      status: json['status'],
      data: JuzData.fromJson(json['data']),
    );
  }
}

  DateTime now =DateTime.now();
  HijriCalendar datahejre =HijriCalendar.fromDate(now);
class JuzApi {
  
  static Future<List<JuzResponse>> getJuzForCurrentDay() async {
    final int hijriDay =datahejre.hDay;

    Uri url;

    if (hijriDay == 27) {
      url = Uri.parse('https://api.alquran.cloud/v1/juz/27/quran-uthmani');
      List<JuzResponse> juzResponses = [];
      try {
        final response1 = await http.get(url);
        if (response1.statusCode == 200) {
          final Map<String, dynamic> jsonData1 = json.decode(response1.body);
          juzResponses.add(JuzResponse.fromJson(jsonData1));
        } else {
          throw Exception('Failed to load juz 27');
        }

        url = Uri.parse('https://api.alquran.cloud/v1/juz/28/quran-uthmani');
        final response2 = await http.get(url);
        if (response2.statusCode == 200) {
          final Map<String, dynamic> jsonData2 = json.decode(response2.body);
          juzResponses.add(JuzResponse.fromJson(jsonData2));
        } else {
          throw Exception('Failed to load juz 28');
        }
      } catch (e) {
        print("Error fetching data: $e");
        throw Exception('Failed to load juz 27 and 28: $e');
      }
      return juzResponses;

    } else if (hijriDay == 28) {
      url = Uri.parse('https://api.alquran.cloud/v1/juz/29/quran-uthmani');
      List<JuzResponse> juzResponses = [];
      try {
        final response1 = await http.get(url);
        if (response1.statusCode == 200) {
          final Map<String, dynamic> jsonData1 = json.decode(response1.body);
          juzResponses.add(JuzResponse.fromJson(jsonData1));
        } else {
          throw Exception('Failed to load juz 29');
        }

        url = Uri.parse('https://api.alquran.cloud/v1/juz/30/quran-uthmani');
        final response2 = await http.get(url);
        if (response2.statusCode == 200) {
          final Map<String, dynamic> jsonData2 = json.decode(response2.body);
          juzResponses.add(JuzResponse.fromJson(jsonData2));
        } else {
          throw Exception('Failed to load juz 30');
        }
      } catch (e) {
        print("Error fetching data: $e");
        throw Exception('Failed to load juz 29 and 30: $e');
      }
      return juzResponses;
    } else {
      final url = Uri.parse('https://api.alquran.cloud/v1/juz/${datahejre.hDay}/quran-uthmani');
      try {
        final response = await http.get(url);
        if (response.statusCode == 200) {
          final Map<String, dynamic> jsonData = json.decode(response.body);
          return [JuzResponse.fromJson(jsonData)];
        } else {
          throw Exception('Failed to load juz for day ${datahejre.hDay}');
        }
      } catch (e) {
        print("Error fetching data: $e");
        throw Exception('Failed to load juz for day ${datahejre.hDay}: $e');
      }
    }
  }
}
