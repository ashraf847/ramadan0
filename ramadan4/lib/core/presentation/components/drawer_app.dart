import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ramadan4/auth/application/auth_notifier_provider.dart';
class DrawerApp extends ConsumerWidget {
  const DrawerApp({super.key});

  @override
  Widget build(BuildContext context,ref) {
     var currenUser = ref.read(authNotifierProvider)!;

    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.primary,
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(currenUser.name ,style: TextStyle(fontSize: 18,color: Theme.of(context).colorScheme.secondary)),
            accountEmail: Text(currenUser.email,style: TextStyle(color: Theme.of(context).colorScheme.secondary),),
            currentAccountPicture: CircleAvatar(
              backgroundImage: AssetImage("assets/icon/icon.png"),
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          ListTile(
            textColor: Theme.of(context).colorScheme.secondary,
            iconColor: Theme.of(context).colorScheme.secondary,
            leading: Icon(Icons.help),
            title: Text("المطورون", style: TextStyle(fontSize: 20)),
            onTap: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    title: Text(
                      "المطورون",
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ListTile(
                          textColor: Theme.of(context).colorScheme.secondary,

                          title: Text("خالد العيسى"),
                          subtitle: Text(
                            "البريد الإلكتروني: menhlmnhel135@gmail.com\nالرقم: +306999401914",
                          ),
                          onTap: () {
                          },
                        ),
                        ListTile(
                          textColor: Theme.of(context).colorScheme.secondary,
                          title: Text("طالب كنج"),
                          subtitle: Text(
                            "البريد الإلكتروني: talebkanj4@gmail.com\nالرقم: +306940500526",
                          ),
                          onTap: () {
                          },
                        ),
                        ListTile(
                          textColor: Theme.of(context).colorScheme.secondary,
                          title: Text("اشرف الحمزة"),
                          subtitle: Text(
                            "البريد الإلكتروني: aalhmza57@gmail.com\nالرقم: +963988037764",
                          ),
                          onTap: () {
                          },
                        ),
                      ],
                    ),
                    actions: [
                      TextButton(
                        style: ButtonStyle(
                          foregroundColor: WidgetStatePropertyAll(
                            Theme.of(context).colorScheme.secondary,
                          ),
                        ),
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: Text('إغلاق'),
                      ),
                    ],
                  );
                },
              );
            },
          ),
          Divider(),
          ListTile(
            textColor: Theme.of(context).colorScheme.secondary,
            iconColor: Theme.of(context).colorScheme.secondary,

            leading: Icon(Icons.exit_to_app),
            title: Text('تسجيل الخروج', style: TextStyle(fontSize: 20)),
            onTap: () {
              ref.read(authNotifierProvider.notifier).logOut();              
            },
          ),
        ],
      ),
    );
  }


}
