// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:convert';

// import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:i18n_extension/i18n_extension.dart';
import 'package:json_theme_plus/json_theme_plus.dart';

import 'package:ramadan4/core/domain/time_salah.dart';

import 'router.dart';

Future<void> main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  //الاشعارات
  final prayerTimesService = PrayerTimesService();
  final prayerTimes = await prayerTimesService.fetchPrayerTimes(
    'damascus',
    'Syria',
  );
  await AndroidAlarmManager.initialize(); // تهيئة AndroidAlarmManager
  await LocalNotification.init();
  await LocalNotification.scheduleDailyMidnightTask();
  await LocalNotification.schedulePrayerTimeNotifications(prayerTimes);

  //=====================
  final themeStr = await rootBundle.loadString("assets/themes/light_them.json");
  final themeJson = jsonDecode(themeStr);
  final theme = ThemeDecoder.decodeThemeData(themeJson)!;
  await Firebase.initializeApp();
  // ......Language
  //  await AdiahService().loadAndStoreAdiah();
  Locale locale = Locale("ar", "AR");
  runApp(
    I18n(
      initialLocale: locale,
      child: ProviderScope(child: MyApp(theme: theme)),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key, required this.theme});
  final ThemeData theme;
  @override
  Widget build(BuildContext context, ref) {
    return MaterialApp.router(
      theme: theme.copyWith(),
      builder: BotToastInit(),
      routerConfig: ref.watch(router),
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [Locale('ar', 'AR')],
      locale: I18n.of(context).locale,
      debugShowCheckedModeBanner: false,
    );
  }
}
