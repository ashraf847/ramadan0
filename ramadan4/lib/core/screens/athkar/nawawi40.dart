import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Nawawi40Screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

Future<Map<String, dynamic>> loadJsonData() async {
  String jsonString = await rootBundle.loadString('assets/azkar/nawawi40.json');
  return jsonDecode(jsonString);
}
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.secondary,
        title: Text('الأربعين النووية', style: TextStyle(fontSize: 25)),
      ),
      body: Container(
        color: Theme.of(context).colorScheme.scrim,
        child: FutureBuilder<Map<String, dynamic>>(
          future: loadJsonData(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (!snapshot.hasData) {
              return Center(child: Text('No data found'));
            } else {
              var data = snapshot.data!;
              var hadiths = data['hadiths'];
        
              return ListView.builder(
                itemCount: hadiths.length,
                itemBuilder: (context, index) {
                  var hadith = hadiths[index];
                  return Card(
                    color: Theme.of(context).colorScheme.primary,
                    margin: EdgeInsets.all(8.0),
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            hadith['arabic'],
                            
                            style: TextStyle(fontSize: 18.0,  color: Theme.of(context).colorScheme.secondary,),
                          ),
                          SizedBox(height: 8.0),
                          Text(
                            hadith['english']['text'],
                            style: TextStyle(fontSize: 16.0, color: Colors.grey),
                          ),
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