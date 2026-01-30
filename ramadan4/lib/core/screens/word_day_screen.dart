// ignore_for_file: unused_result

import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_islamic_icons/flutter_islamic_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:ramadan4/core/presentation/Providers/check_Circle_Provider.dart'
    show checkCircleProvider;
import 'package:ramadan4/core/presentation/components/bottom_appbar.dart'
    show myBottomAppbar;
import 'package:ramadan4/core/presentation/components/card_widget.dart';
import 'package:ramadan4/core/presentation/components/drawer_app.dart';
import 'package:ramadan4/core/presentation/widgets/click_hour.dart';

import 'package:shared_preferences/shared_preferences.dart';

DateTime data = DateTime.now();



class WordDayScreen extends ConsumerWidget {
  const WordDayScreen({super.key});


  Future<void> _updateCheckState(WidgetRef ref) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('check', true);
  
    ref.refresh(checkCircleProvider); 
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final checkState = ref.watch(checkCircleProvider);

    return Scaffold(
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 30, left: 20),
        child: FloatingActionButton(
          onPressed: () {
            checkState.when(
              data:
                  (check) =>
                      check
                          ? BotToast.showText(
                            contentColor: Theme.of(context).colorScheme.primary,
                            text: "اتممت قراءة الورد لهذا اليوم",
                            textStyle: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontSize: 20,
                            ),
                          )
                          : BotToast.showText(
                            contentColor: Theme.of(context).colorScheme.primary,
                            text:
                                "لم تتم قراءة الورد بعد...هيا بنا الى اجر عظيم",
                            textStyle: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontSize: 20,
                            ),
                          ),
              error: (error, stackTrace) {},
              loading: () {},
            );
          },
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.secondary,
          child: Icon(Icons.help_outline),
        ),
      ),
      appBar: AppBar(
        foregroundColor: Theme.of(context).colorScheme.secondary,
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Center(
          child: Text("مساعد رمضان", style: TextStyle(fontSize: 25)),
        ),
      ),
      drawer: DrawerApp(),
      bottomNavigationBar: myBottomAppbar(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/login.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 150),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [ClockWidget()],
              ),
            ),
            Gap(50),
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
                  "الورد اليومي",
                  style: TextStyle(
                    fontSize: 20,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
              ),
            ),
            Gap(50),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CardWidget(
                  onTap: () {
                    context.push("/AlkahfScrren");
                  },
                  icon: FlutterIslamicIcons.quran2,
                  textt: "سورة الكهف",
                ),
                Stack(
                  children: [
                    CardWidget(
                      onTap: () {
                        context.push("/juze");
                        _updateCheckState(
                          ref,
                        ); 
                      },
                      icon: FlutterIslamicIcons.islam,
                      textt: "الورد اليومي",
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 2),
                      child: checkState.when(
                        data:
                            (check) =>
                                check
                                    ? Icon(
                                      Icons.check_circle,
                                      color:
                                          Theme.of(
                                            context,
                                          ).colorScheme.secondary,
                                      size: 27,
                                    )
                                    : null,
                        loading: () {
                          return null;
                        }, 
                        error: (error, stack) {
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                CardWidget(
                  onTap: () {
                    context.push("/SurahScreen");
                  },
                  icon: FlutterIslamicIcons.solidQuran,
                  textt: "القران الكريم",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
