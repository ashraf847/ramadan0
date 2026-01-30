import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:ramadan4/auth/application/auth_notifier_provider.dart';
import 'package:ramadan4/auth/data/firestor_adiah_repository.dart';
import 'package:ramadan4/auth/domin/adiah.dart';
import 'package:ramadan4/core/domain/time_salah.dart';
import 'package:ramadan4/core/presentation/Providers/masseg_provider.dart';
import 'package:ramadan4/core/presentation/components/bottom_appbar.dart';
import 'package:ramadan4/core/presentation/components/drawer_app.dart';
import 'package:ramadan4/core/presentation/widgets/buildPrayerTimeItem.dart';
import 'dart:math';

class AzzanScreen extends ConsumerWidget {
  final Future<PrayerTimes> futurePrayerTimes = PrayerTimesService()
      .fetchPrayerTimes('damascus', 'Syria');

  String getArabicPrayerName(String prayerName) {
    switch (prayerName) {
      case 'Fajr':
        return 'الفجر';
      case 'Sunrise':
        return 'الشروق';
      case 'Dhuhr':
        return 'الظهر';
      case 'Asr':
        return 'العصر';
      case 'Sunset':
        return 'الغروب';
      case 'Maghrib':
        return 'المغرب';
      case 'Isha':
        return 'العشاء';
      case 'Imsak':
        return 'الإمساك';
      case 'Midnight':
        return 'منتصف الليل';
      case 'Firstthird':
        return 'الثلث الأول';
      case 'Lastthird':
        return 'الثلث الأخير';
      default:
        return prayerName;
    }
  }

  @override
  Widget build(BuildContext context, ref) {
    var currentuser = ref.read(authNotifierProvider);
    var stat_masseg = ref.read(massegProvider);
    final adiahFuture =
        ref.watch(firestoreAdiahRepositoryProvider).getAllAdiah();

    return Scaffold(
      appBar: AppBar(
        foregroundColor: Theme.of(context).colorScheme.secondary,
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Center(
          child: Text("مساعد رمضان", style: TextStyle(fontSize: 25)),
        ),
      ),
      bottomNavigationBar: myBottomAppbar(),
      drawer: DrawerApp(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/azan.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: FutureBuilder<PrayerTimes>(
          future: futurePrayerTimes,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('حدث خطأ أثناء تحميل البيانات'));
            } else if (!snapshot.hasData) {
              return Center(child: Text('لا توجد بيانات'));
            } else {
              final prayerTimes = snapshot.data!;
              if (stat_masseg) {
                BotToast.showText(
                  text: "مرحبا بك ${currentuser?.name} في تطبيق مساعد رمضان",
                  contentColor: Theme.of(context).colorScheme.primary,
                  textStyle: TextStyle(
                    color: Theme.of(context).colorScheme.secondary,
                    fontSize: 20,
                  ),
                  duration: Duration(seconds: 5),
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                );
              }
              return Padding(
                padding: const EdgeInsets.only(top: 130, bottom: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'التاريخ: ${prayerTimes.readableDate}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                    Text(
                      'التاريخ الهجري: ${prayerTimes.hijriDate}',
                      style: TextStyle(
                        fontSize: 18,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                    SizedBox(height: 5),
                    Expanded(
                      child: ListView(
                        children: [
                          Buildprayertimeitem(
                            prayerName: 'الفجر',
                            prayerTime: prayerTimes.fajr,
                          ),
                          Buildprayertimeitem(
                            prayerName: 'الشروق',
                            prayerTime: prayerTimes.sunrise,
                          ),
                          Buildprayertimeitem(
                            prayerName: 'الظهر',
                            prayerTime: prayerTimes.dhuhr,
                          ),
                          Buildprayertimeitem(
                            prayerName: 'العصر',
                            prayerTime: prayerTimes.asr,
                          ),
                          Buildprayertimeitem(
                            prayerName: 'المغرب',
                            prayerTime: prayerTimes.maghrib,
                          ),
                          Buildprayertimeitem(
                            prayerName: 'العشاء',
                            prayerTime: prayerTimes.isha,
                          ),
                        ],
                      ),
                    ),
                    Gap(20),
                    FutureBuilder<List<Adiah>>(
                      future: adiahFuture,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator());
                        } else if (snapshot.hasError ||
                            !snapshot.hasData ||
                            snapshot.data!.isEmpty) {
                          return Center(child: Text('لا يوجد أدعية متاحة'));
                        } else {
                          final adiahList = snapshot.data!;
                          final randomAdiah =
                              adiahList[Random().nextInt(adiahList.length)];
                          return Padding(
                            padding: const EdgeInsets.only(
                              right: 145,
                              bottom: 15,
                              left: 10,
                              top: 5,
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.primary,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color:
                                      Theme.of(context).colorScheme.secondary,
                                ),
                              ),
                              width: 250,
                              height: 130,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      Text(
                                        randomAdiah.title,
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color:
                                              Theme.of(
                                                context,
                                              ).colorScheme.secondary,
                                        ),
                                      ),
                                      Gap(5),
                                      Text(
                                        randomAdiah.text,
                                        style: TextStyle(
                                          fontSize: 18,
                                          color:
                                              Theme.of(
                                                context,
                                              ).colorScheme.secondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              );
            }
          },
        ),
      ),
    );
  }
}