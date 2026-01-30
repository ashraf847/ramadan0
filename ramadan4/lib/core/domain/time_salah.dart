import 'dart:async';
import 'dart:convert';
import 'dart:developer';
// import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:ramadan4/core/domain/alarm_manegar.dart';
import 'package:ramadan4/core/notifications/local_notification.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class PrayerTimes {
  final String fajr;
  final String sunrise;
  final String dhuhr;
  final String asr;
  final String sunset;
  final String maghrib;
  final String isha;
  final String imsak;
  final String midnight;
  final String firstthird;
  final String lastthird;
  final String readableDate;
  final String hijriDate;

  PrayerTimes({
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.sunset,
    required this.maghrib,
    required this.isha,
    required this.imsak,
    required this.midnight,
    required this.firstthird,
    required this.lastthird,
    required this.readableDate,
    required this.hijriDate,
  });
  static String _adjustTime(
    String time, {
    bool addMinutes = false,
    int minutes = 0,
  }) {
    DateTime dateTime = DateFormat('HH:mm').parse(time);

    if (addMinutes) {
      dateTime = dateTime.add(Duration(minutes: minutes));
    } else {
      dateTime = dateTime.subtract(Duration(minutes: minutes));
    }

    // عدل هنا: إرجاع الوقت بتنسيق HH:mm بدلاً من toString()
    return DateFormat('HH:mm').format(dateTime);
  }

  static String convertTo12HourFormat(String time24) {
    DateTime time = DateFormat('HH:mm').parse(time24);
    return DateFormat('h:mm a').format(time);
  }

  factory PrayerTimes.fromJson(Map<String, dynamic> json) {
    return PrayerTimes(
      fajr: convertTo12HourFormat(
        _adjustTime(
          json['data']['timings']['Fajr'],
          addMinutes: false,
          minutes: 18,
        ),
      ),
      sunrise: convertTo12HourFormat(json['data']['timings']['Sunrise']),
      dhuhr: convertTo12HourFormat(json['data']['timings']['Dhuhr']),
      asr: convertTo12HourFormat(json['data']['timings']['Asr']),
      sunset: convertTo12HourFormat(
        _adjustTime(
          json['data']['timings']['Maghrib'],
          addMinutes: false,
          minutes: 30,
        ),
      ),
      maghrib: convertTo12HourFormat(json['data']['timings']['Maghrib']),
      isha: convertTo12HourFormat(
        _adjustTime(
          json['data']['timings']['Isha'],
          addMinutes: true,
          minutes: 21,
        ),
      ),
      imsak: convertTo12HourFormat(
        _adjustTime(
          json['data']['timings']['Fajr'],
          addMinutes: false,
          minutes: 48,
        ),
      ),
      midnight: convertTo12HourFormat(json['data']['timings']['Midnight']),
      firstthird: convertTo12HourFormat(json['data']['timings']['Firstthird']),
      lastthird: convertTo12HourFormat(json['data']['timings']['Lastthird']),
      readableDate: json['data']['date']['readable'],
      hijriDate: json['data']['date']['hijri']['date'],
    );
  }
}

DateTime date = DateTime.now();

@pragma('vm:entry-point')
class PrayerTimesService {
  Future<PrayerTimes> fetchPrayerTimes(String city, String country) async {
    final response = await http.get(
      Uri.parse(
        'https://api.aladhan.com/v1/timingsByCity/${date.day}-${date.month}-${date.year}?city=$city&country=$country&method=2',
      ),
    );

    if (response.statusCode == 200) {
      return PrayerTimes.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load prayer times');
    }
  }
}

class LocalNotification {
  static FlutterLocalNotificationsPlugin localNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static Future init() async {
    InitializationSettings initializationSettings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    );
    await localNotificationsPlugin.initialize(initializationSettings);
  }

  static Future<void> schedulePrayerTimeNotifications(
    PrayerTimes prayerTimes,
  ) async {
    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation(currentTimeZone));

    Map<String, String> prayerTimesMap = {
      "الامساك": prayerTimes.imsak,
      "الفجر": prayerTimes.fajr,
      "الظهر": prayerTimes.dhuhr,
      "العصر": prayerTimes.asr,
      "الغروب": prayerTimes.sunset,
      "المغرب": prayerTimes.maghrib,
      "العشاء": prayerTimes.isha,
    };
     HijriCalendar hijri = HijriCalendar.now();
    for (var entry in prayerTimesMap.entries.toList()) {
      
      if (entry.key == "الامساك" || entry.key == "الغروب") {
        if(hijri.hMonth==9){
        if (entry.key == "الامساك") {
          localNotification.schduledNotification(
            entry.key,
            "وقت السحور",
            "بقي نصف ساعة لاذان الفجر",
            entry.value,
          );
        }
        if (entry.key == "الغروب") {
          localNotification.schduledNotification(
            entry.key,
            "موعد الافطار",
            "بقي نصف ساعة لاذان المغرب",
            entry.value,
          );        
        }
        }
        localNotification.schduledNotification(
          "ورد جديد",
          "تحديث الورد",
          "تمت اضاقة ورد يوومي جديد من القرآن الكريم",
          "12:30 AM",
        );
        prayerTimesMap.remove(entry.key);
      } else {
        await _scheduleNotification(entry.key, entry.value);
        prayerTimesMap.remove(entry.key);
        log(
          "Scheduled ${entry.key} at ${entry.value}. Remaining: $prayerTimesMap",
        );
      }
    }
  }

  static Future<void> _scheduleNotification(
    String prayerName,
    String prayerTime,
  ) async {
    
try {
  final DateTime prayerDateTime = DateFormat('h:mm a').parse(prayerTime);
  final DateTime now = DateTime.now();

  tz.TZDateTime scheduledDate = tz.TZDateTime(
    tz.local,
    now.year,
    now.month,
    now.day,
    prayerDateTime.hour,
    prayerDateTime.minute,
  );
  if (scheduledDate.isAfter(tz.TZDateTime.now(tz.local))) {
    NotificationDetails details = NotificationDetails(
      android: AndroidNotificationDetails(
        "prayer_times_channel",
        "Prayer Times Notifications",
        playSound: true,
        importance: Importance.max,
        priority: Priority.high,
        sound: RawResourceAndroidNotificationSound(
          'azan.mp3'.split('.').first,
        ),
      ),
    );

    await localNotificationsPlugin.zonedSchedule(
      prayerName.hashCode,
      "موعد الصلاة",
      "حان الآن موعد صلاة $prayerName",
      scheduledDate,
      details,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  } else {
    log('لم يتم جدولة إشعار $prayerName لأنه وقت مضى');
  }
} catch (e) {
  log('خطأ في جدولة إشعار $prayerName: $e');
}
  }
  static Future<void> scheduleDailyMidnightTask() async {
    final DateTime now = DateTime.now();
    final DateTime data_time = DateTime(
      now.year,
      now.month,
      now.day + 1,
      0,
      0,
      0,
    );
    await AndroidAlarmManager.oneShotAt(
      data_time,
      1,
      AlarmManagerHelper.dailyMidnightTask,
      exact: true,
      wakeup: true,
      rescheduleOnReboot: true,
      allowWhileIdle: true,
      alarmClock: true,
    );
  }
}
