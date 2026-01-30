import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'dart:convert';

class EveningAthkarPage extends StatelessWidget {
  Future<Map<String, dynamic>> loadAthkar() async {
    String jsonString = await rootBundle.loadString('assets/azkar/evining.json');
    return json.decode(jsonString);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.secondary, 
        title: Text('أذكار المساء',style: TextStyle(fontSize: 25,)),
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
              var athkar = snapshot.data!;
              return ListView.builder(
                itemCount: athkar['content'].length,
                itemBuilder: (context, index) {
                  var zekr = athkar['content'][index];
                  return Card(
                    color: Theme.of(context).colorScheme.primary,
                    margin: EdgeInsets.all(8.0),
                    child: ListTile(
                         textColor: Theme.of(context).colorScheme.secondary,
                      title: Text(zekr['zekr'], style: TextStyle(fontSize: 18)),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('عدد المرات: ${zekr['repeat']},', style: TextStyle(color: Colors.white)),
                          if (zekr['bless'].isNotEmpty)
                            Text('فضلها: ${zekr['bless']}', style: TextStyle(color: Colors.white)),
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
