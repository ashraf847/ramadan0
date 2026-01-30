import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';


final checkCircleProvider = FutureProvider<bool>((ref) async {
      DateTime data = DateTime.now();
    final prefs = await SharedPreferences.getInstance();
    final day =await prefs.getInt("day");
    if (data.day!=day) {
      await prefs.setBool('check', false);
      await prefs.setInt("day", data.day);
    } 
    bool check = await prefs.getBool("check") ?? false;
    return check;

});
