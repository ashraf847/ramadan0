import 'dart:developer';
import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:ramadan4/core/domain/time_salah.dart';
@pragma('vm:entry-point')
class AlarmManagerHelper {
  @pragma('vm:entry-point')
  static void dailyMidnightTask() async {
    try {
      final prayerTimesService = PrayerTimesService();
      final prayerTimes = await prayerTimesService.fetchPrayerTimes(
        'damascus',
        'Syria',
      );
      await AndroidAlarmManager.initialize(); // تهيئة AndroidAlarmManager
      await LocalNotification.init();
      await LocalNotification.schedulePrayerTimeNotifications(prayerTimes);
      await LocalNotification.scheduleDailyMidnightTask();
    } catch (e) {
      log('Error in dailyMidnightTask: $e');
    } 
  }
}
