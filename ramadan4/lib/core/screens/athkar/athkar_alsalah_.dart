import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ramadan4/core/domain/athkar_alsalah_.dart';

class AdhkarScreenalsalah extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

  Future<Adhkar> loadAdhkar() async {
  String jsonString = await rootBundle.loadString('assets/azkar/athkar_alsalah.json');
  final jsonResponse = json.decode(jsonString);
  return Adhkar.fromJson(jsonResponse);
}
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.secondary, 
        title: Text('أذكار الصلاة',style: TextStyle(fontSize: 25,)),
      ),
      body: Container(
        color: Theme.of(context).colorScheme.scrim,
        child: FutureBuilder<Adhkar>(
          future: loadAdhkar(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('حدث خطأ أثناء تحميل البيانات'));
            } else if (!snapshot.hasData) {
              return Center(child: Text('لا توجد بيانات'));
            } else {
              final adhkar = snapshot.data!.adhkarPrayer;
              return ListView.builder(
                itemCount: adhkar.length,
                itemBuilder: (context, index) {
                  final item = adhkar[index];
                  return Card(
                    color: Theme.of(context).colorScheme.primary,
                    margin: EdgeInsets.all(8.0),
                    child: ListTile(
                       textColor: Theme.of(context).colorScheme.secondary,
                      title: Text(item.title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.text, style: TextStyle(fontSize: 18)),
                          SizedBox(height: 8),
                          Text('التكرار: ${item.repetition}', style: TextStyle(fontSize: 16)),
                          SizedBox(height: 8),
                          Text('الشرح: ${item.explanation}', style: TextStyle(fontSize: 16, color: Colors.grey)),
                        ],
                      ),
                    ),
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }
}