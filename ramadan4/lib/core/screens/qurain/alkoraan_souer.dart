
import 'package:flutter/material.dart';
import 'package:ramadan4/core/domain/qurain_class.dart';
import 'package:ramadan4/core/screens/qurain/SurahDetailScreen.dart';

class SurahScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        title: Container(
        
          decoration: BoxDecoration(
            
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary,
                Theme.of(context).colorScheme.primary,
              ], 
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(
              color: Theme.of(context).colorScheme.secondary,
              width: 2,
            ),
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          
          child: Center(child: Text('سور القرآن الكريم'))),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.secondary,
      
      ),
      body: Container(
        color: Theme.of(context).colorScheme.primary,
        child: FutureBuilder<List<Surah>>(
          future: SurahApi.getSurahs(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('حدث خطأ: ${snapshot.error}'));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(child: Text('لا توجد بيانات'));
            }
            
            final surahs = snapshot.data!;
            return ListView.builder(
              itemCount: surahs.length,
              itemBuilder: (context, index) {
                final surah = surahs[index];
                return Column(
                  children: [
                    ListTile(
                      leading: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(context).colorScheme.primary,
                          border: Border.all(
                            color: Theme.of(context).colorScheme.secondary,
                            width: 2,
                          ),
                        ),
                        child: CircleAvatar(
                          child: Text(
                            '${surah.number}',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                          ),
                          backgroundColor: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      title: Text(
                        surah.nameAr,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.secondary,
                        ),
                      ),
                      subtitle: Text(
                        '${surah.nameEn}',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      trailing: Text(
                        '${surah.type}',
                        style: TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SurahDetailScreen(
                              surahNumber: surah.number,
                              surah: surah,
                            ),
                          ),
                        );
                      },
                    ),
                    if (index < surahs.length - 1)
                      Divider(
                        color: Colors.black,
                        thickness: 1,
                        height: 1,
                      ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}