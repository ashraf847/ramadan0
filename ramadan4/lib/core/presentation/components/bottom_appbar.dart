// ignore_for_file: camel_case_types

import 'package:flutter/material.dart';
import 'package:flutter_islamic_icons/flutter_islamic_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ramadan4/core/presentation/Providers/masseg_provider.dart';
import 'package:ramadan4/core/presentation/Providers/navigation_provider.dart'
    show navigationProvider;

class myBottomAppbar extends ConsumerWidget {
  const myBottomAppbar({super.key});

  @override
  Widget build(BuildContext context, ref) {
    var currenPage = ref.watch(navigationProvider);
    return BottomAppBar(
      padding: EdgeInsets.zero,
      color: Theme.of(context).colorScheme.primary,
      child: SizedBox(
        height: 56,
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                ),
                child: MaterialButton(
                  minWidth: 40,
                  shape: const CircleBorder(),
                  onPressed: () {
                    ref.read(navigationProvider.notifier).state = 0;
                    ref.read(massegProvider.notifier).state = false;

                    context.go("/azan");
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        FlutterIslamicIcons.solidMosque,
                        color:
                            currenPage == 0
                                ? Theme.of(context).colorScheme.secondary
                                : Theme.of(context).colorScheme.outline,
                      ),
                      Text(
                        "الاذان",
                        style: TextStyle(
                          fontSize: 17,
                          color:
                              currenPage == 0
                                  ? Theme.of(context).colorScheme.secondary
                                  : Theme.of(context).colorScheme.outline,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                ),
                child: MaterialButton(
                  minWidth: 40,
                  shape: const CircleBorder(),
                  onPressed: () {
                    ref.read(navigationProvider.notifier).state = 1;
                    ref.read(massegProvider.notifier).state = false;

                    context.go("/azkar");
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        FlutterIslamicIcons.solidTasbihHand,
                        color:
                            currenPage == 1
                                ? Theme.of(context).colorScheme.secondary
                                : Theme.of(context).colorScheme.outline,
                      ),
                      Text(
                        "الاذكار",
                        style: TextStyle(
                          fontSize: 17,
                          color:
                              currenPage == 1
                                  ? Theme.of(context).colorScheme.secondary
                                  : Theme.of(context).colorScheme.outline,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.outlineVariant,
                  ),
                ),
                child: MaterialButton(
                  minWidth: 40,
                  shape: const CircleBorder(),
                  onPressed: () {
                    ref.read(navigationProvider.notifier).state = 2;
                    ref.read(massegProvider.notifier).state = false;
                    context.go("/wordday");
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        FlutterIslamicIcons.solidQuran2,
                        color:
                            currenPage == 2
                                ? Theme.of(context).colorScheme.secondary
                                : Theme.of(context).colorScheme.outline,
                      ),
                      Text(
                        "الورد يومي",
                        style: TextStyle(
                          fontSize: 17,
                          color:
                              currenPage == 2
                                  ? Theme.of(context).colorScheme.secondary
                                  : Theme.of(context).colorScheme.outline,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
