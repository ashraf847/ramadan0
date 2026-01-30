import 'package:flutter/material.dart';

class Buildprayertimeitem extends StatelessWidget {
   Buildprayertimeitem({super.key,required this.prayerName,required this.prayerTime});
  final String prayerName;
  final String prayerTime;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 50, right: 80),
      child: ListTile(
        textColor: Theme.of(context).colorScheme.secondary,
        title: Text(
          '$prayerName :',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        trailing: Text(
          prayerTime,
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}