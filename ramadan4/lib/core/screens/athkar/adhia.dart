
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ramadan4/auth/domin/adiah.dart';
import 'package:ramadan4/auth/data/firestor_adiah_repository.dart';

class AdiahScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final adiahFuture = ref.watch(firestoreAdiahRepositoryProvider).getAllAdiah();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.secondary,
        title: Text('الأدعية المتنوعة', style: TextStyle(fontSize: 25)),
      ),
      body: Container(
         color: Theme.of(context).colorScheme.scrim,
        child: FutureBuilder<List<Adiah>>(
          future: adiahFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text(' خطأ في تحميل البيانات: ${snapshot.error}'));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(child: Text(' لا توجد بيانات'));
            } else {
              List<Adiah> adiahList = snapshot.data!;
              return ListView.builder(
                itemCount: adiahList.length,
                itemBuilder: (context, index) {
                  final item = adiahList[index];
                  return Card(
                    color: Theme.of(context).colorScheme.primary,
                    margin: EdgeInsets.all(8.0),
                    child: ListTile(
                      textColor: Theme.of(context).colorScheme.secondary,
                      title: Text(item.title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      subtitle: Text(item.text, style: TextStyle(fontSize: 18)),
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
