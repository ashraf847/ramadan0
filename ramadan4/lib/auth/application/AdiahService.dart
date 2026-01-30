import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:ramadan4/auth/domin/adiah.dart';
import 'package:ramadan4/auth/data/firestor_adiah_repository.dart';

class AdiahService {
  final FirestoreAdiahRepository _repository = FirestoreAdiahRepository();
  Future<void> loadAndStoreAdiah() async {
    try {
      String jsonString = await rootBundle.loadString('assets/azkar/adiah.json');
      Map<String, dynamic> jsonData = json.decode(jsonString);
      List<dynamic> adiahList = jsonData['أدعية'];

      for (var item in adiahList) {
        Adiah adiah = Adiah(
          title: item['الدعاء'],
          text: item['النص'],
        );

        await _repository.createadiah(adiah: adiah);
      }
    } catch (e) {
      print(" خطأ أثناء تخزين الأدعية: $e");
    }
  }
}
