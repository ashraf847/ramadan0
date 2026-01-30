// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:flutter_islamic_icons/flutter_islamic_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:ramadan4/core/presentation/components/bottom_appbar.dart'
    show myBottomAppbar;
import 'package:ramadan4/core/presentation/components/card_widget.dart';
import 'package:ramadan4/core/presentation/components/drawer_app.dart';
import 'package:ramadan4/core/presentation/widgets/click_hour.dart';

class AzkarScreen extends ConsumerWidget {
  const AzkarScreen({super.key});

  @override
  Widget build(BuildContext context, ref) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Theme.of(context).colorScheme.secondary,
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Center(
          child: Text("مساعد رمضان", style: TextStyle(fontSize: 25)),
        ),
      ),
      drawer: DrawerApp(),
      bottomNavigationBar: const myBottomAppbar(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/azkar.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Gap(100),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [ClockWidget()],
            ),
            Gap(100),
            Padding(
              padding: const EdgeInsets.only(
                left: 20,
                right: 20,
                top: 70,
                bottom: 20,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Theme.of(context).colorScheme.secondary,
                          ),
                        ),
                        width: 300,
                        height: 50,
                        child: Center(
                          child: Text(
                            "جميع العبادات",
                            style: TextStyle(
                              fontSize: 20,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Gap(10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      CardWidget(
                        onTap: () {
                          context.push("/AthkarPage");
                        },
                        icon: Icons.wb_sunny_sharp,
                        textt: "أذكار الصباح",
                      ),
                      CardWidget(
                        onTap: () {
                          context.push("/EveningAthkarPage");
                        },
                        icon: Icons.nights_stay,
                        textt: "أذكار المساء",
                      ),
                      CardWidget(
                        onTap: () {
                          context.push("/AdhkarScreenalsalah");
                        },
                        icon: FlutterIslamicIcons.solidPrayingPerson,
                        textt: "أذكار الصلاة",
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      CardWidget(
                        onTap: () {
                          context.push("/QuranDuasPage");
                        },
                        icon: FlutterIslamicIcons.solidQuran,
                        textt: "أدعية من القران",
                      ),
                      CardWidget(
                        onTap: () {
                          context.push("/Adiah");
                        },
                        icon: FlutterIslamicIcons.solidPrayer,
                        textt: "أدعية مختلفة",
                      ),
                      CardWidget(
                        onTap: () {
                          context.push("/Nawawi40Screen");
                        },
                        icon: Icons.menu_book_outlined,
                        textt: "الأربعين النووية",
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
