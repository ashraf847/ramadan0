import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AthkarPage extends StatelessWidget {
  Future<Map<String, dynamic>> loadAthkar() async {
    String jsonString = await rootBundle.loadString('assets/azkar/morning.json');
    return json.decode(jsonString);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.secondary,
        title: Text(' أذكار الصباح', style: TextStyle(fontSize: 25)),
      ),
      body: Container(
        color: Theme.of(context).colorScheme.scrim,
        child: FutureBuilder<Map<String, dynamic>>(
          future: loadAthkar(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('حدث خطأ أثناء تحميل البيانات'));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(child: Text('لا توجد بيانات'));
            } else {
              var athkarList = snapshot.data!['morning'] as List<dynamic>;
              return ListView.builder(
                itemCount: athkarList.length,
                itemBuilder: (context, index) {
                  var athkar = athkarList[index];
                  return Card(
                      color: Theme.of(context).colorScheme.primary,
                    margin: EdgeInsets.all(8.0),
                    child: ListTile(
                      textColor: Theme.of(context).colorScheme.secondary,
                      title: Text(athkar['text'], style: TextStyle(fontSize: 18)),
                      subtitle: Text('عدد المرات: ${athkar['counter']}', style: TextStyle(color: Colors.white)),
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