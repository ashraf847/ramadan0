import 'package:flutter/material.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:ramadan4/core/domain/juz.dart';

DateTime now = DateTime.now();

class JuzScreen extends StatefulWidget {
  @override
  _JuzScreenState createState() => _JuzScreenState();
}

class _JuzScreenState extends State<JuzScreen> {
  late Future<List<JuzResponse>> futureJuz;

  @override
  void initState() {
    super.initState();
    futureJuz = JuzApi.getJuzForCurrentDay();
  }

  @override
  Widget build(BuildContext context) {
    HijriCalendar datahejre = HijriCalendar.fromDate(now);
     
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      appBar: AppBar(
        foregroundColor:Theme.of(context).colorScheme.secondary ,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
          
          Text('الورد اليومي'),
            datahejre.hDay==27?Text("الجزء 27 و 28",):
            datahejre.hDay==28?Text("الجزء 29 و 30"):Text("الجزء ${datahejre.hDay.toString()}")
        ],),
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: FutureBuilder<List<JuzResponse>>(
        future: futureJuz,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('حدث خطأ: ${snapshot.error}'));
          } else if (!snapshot.hasData) {
            return Center(child: Text('لا توجد بيانات'));
          } else {
            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    border: Border.all(color: Theme.of(context).colorScheme.secondary, width: 3),
                    borderRadius: BorderRadius.circular(12),
                    color: Theme.of(context).colorScheme.primary,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 6,
                        offset: Offset(2, 4),
                      ),
                    ],
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    textDirection: TextDirection.rtl,
                    children: _buildAyahs(snapshot.data!.expand((e) => e.data.ayahs).toList()),
                  ),
                ),
              ),
            );
          }
        },
      ),
    );
  }

  /// إنشاء قائمة تحتوي على الآيات مع إضافة فاصل عند بداية السور
  List<Widget> _buildAyahs(List<Ayah> ayahs) {
    List<Widget> ayahWidgets = [];

    for (var ayah in ayahs) {
      if(ayah.text=="إِنَّهُۥ مِن سُلَيْمَٰنَ وَإِنَّهُۥ بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ"){

      }
      else{
      // التحقق من وجود "بسم الله الرحمن الرحيم" داخل النص
      if (ayah.text.contains("بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ")) {
        List<String> parts = ayah.text.split("بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ");

        ayahWidgets.add(
          Column(
            children: [
              SizedBox(height: 12), // مسافة قبل بداية السورة الجديدة
              Divider(color: Theme.of(context).colorScheme.secondary, thickness: 2), // خط فاصل بين السور
              SizedBox(height: 10),
              RichText(
                textAlign: TextAlign.center,
                textDirection: TextDirection.rtl,
                text: TextSpan(
                  text: "بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ",
                  style: TextStyle(
                    fontSize: 22,
                    color: Theme.of(context).colorScheme.secondary,
                    height: 2,
                  ),
                ),
              ),
              SizedBox(height: 10), // مسافة بعد "بسم الله الرحمن الرحيم"
            ],
          ),
        );

        // إضافة الجزء المتبقي من الآية إن وجد
        if (parts.length > 1 && parts[1].trim().isNotEmpty) {
          ayahWidgets.add(
            RichText(
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: parts[1].trim(),
                    style: TextStyle(
                      fontSize: 22,
                      fontFamily: 'UthmanicHafs',
                      color: Theme.of(context).colorScheme.secondary,
                      height: 2,
                    ),
                  ),
                  TextSpan(
                    text: ' ۞ ',
                    style: TextStyle(
                      fontSize: 25,
                      color: Colors.green[700],
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        continue; // الانتقال للآية التالية بعد المعالجة
      }}

      // إضافة الآية بشكل طبيعي إذا لم تكن تحتوي على "بسم الله الرحمن الرحيم"
      ayahWidgets.add(
        RichText(
          textAlign: TextAlign.center,
          textDirection: TextDirection.rtl,
          text: TextSpan(
            children: [
              TextSpan(
                text: ayah.text,
                style: TextStyle(
                  fontSize: 22,
                  color:Theme.of(context).colorScheme.secondary,
                  height: 2,
                ),
              ),
              TextSpan(
                text: ' ۞ ',
                style: TextStyle(
                  fontSize: 25,
                  color: Colors.green[700],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ayahWidgets;
}
}
