import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'dart:convert';
class QuranDuasPage extends StatelessWidget {
  Future<Map<String, dynamic>> loadDuas() async {
    String jsonString = await rootBundle.loadString('assets/azkar/athkar_from_qurain.json');
    return json.decode(jsonString);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
         centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.secondary, 
        title: Text('أدعية من القرآن',style: TextStyle(fontSize: 25,)),
      ),
      body: Container(
        color: Theme.of(context).colorScheme.scrim,
        child: FutureBuilder<Map<String, dynamic>>(
          future: loadDuas(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('حدث خطأ أثناء تحميل البيانات'));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(child: Text('لا توجد بيانات'));
            } else {
              var duas = snapshot.data!;
              return ListView.builder(

                itemCount: duas['content'].length,
                itemBuilder: (context, index) {
                  var dua = duas['content'][index];
                  return Card(
                    color: Theme.of(context).colorScheme.primary,
                    margin: EdgeInsets.all(8.0),
                    child: ListTile(
                      textColor: Theme.of(context).colorScheme.secondary,
                      title: Text(dua['text'],style: TextStyle(fontSize: 18),),
                      subtitle: Text('عدد المرات: ${dua['count']}'),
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

