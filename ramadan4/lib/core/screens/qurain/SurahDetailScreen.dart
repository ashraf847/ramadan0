


import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:ramadan4/core/domain/qurain_class.dart';
import 'package:ramadan4/core/screens/qurain/QuranPagesManager.dart';
import 'package:ramadan4/core/screens/qurain/surah_pages.dart';

class SurahDetailScreen extends StatefulWidget {
  final String surahNumber;
  final Surah surah;

  const SurahDetailScreen({
    required this.surahNumber,
    required this.surah,
    Key? key,
  }) : super(key: key);

  @override
  _SurahDetailScreenState createState() => _SurahDetailScreenState();
}

class _SurahDetailScreenState extends State<SurahDetailScreen> {
  late Future<List<ui.Image>> surahPages;
  final QuranPagesManager _pagesManager = QuranPagesManager();
  late SurahInfo _surahInfo;

  @override
  void initState() {
    super.initState();
    // الحصول على معلومات السورة من القائمة
    _surahInfo = surahsList.firstWhere(
      (s) => s.number == int.parse(widget.surahNumber),
      orElse: () => SurahInfo(
        number: int.parse(widget.surahNumber),
        nameAr: widget.surah.nameAr,
        nameEn: widget.surah.nameEn,
        startPage: 1,
        endPage: 1,
        revelationType: "Meccan",
      ),
    );
    surahPages = _loadSurahPages();
  }

  Future<List<ui.Image>> _loadSurahPages() async {
    List<ui.Image> pages = [];
    
    for (int i = _surahInfo.startPage; i <= _surahInfo.endPage; i++) {
      try {
        if (!await _pagesManager.isPageSaved(i, int.parse(widget.surahNumber))) {
          await _pagesManager.downloadPage(i, int.parse(widget.surahNumber));
        }
        String path = await _pagesManager.pagePath(int.parse(widget.surahNumber), i);
        ui.Image image = await _pagesManager.loadImage(File(path));
        pages.add(image);
      } catch (e) {
        debugPrint('Error loading page $i: $e');
       
      }
    }
    
    return pages;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.surah.nameAr, 
          style: TextStyle(fontSize: 25),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.secondary,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary,
                Theme.of(context).colorScheme.primary,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            
           
          ),
        ),
      ),
      body: Container(

        color:Theme.of(context).colorScheme.primary,
        child: FutureBuilder<List<ui.Image>>(
          future: surahPages,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text("خطأ: ${snapshot.error}"));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("لا توجد صفحات متاحة"),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          surahPages = _loadSurahPages();
                        });
                      },
                      child: Text("إعادة المحاولة"),
                    ),
                  ],
                ),
              );
            }
        
            final pages = snapshot.data!;
            return PageView.builder(
              itemCount: pages.length,
              itemBuilder: (context, index) {
                int pageNumber = _surahInfo.startPage + index;
                return InteractiveViewer(
                  minScale: 0.5,
                  maxScale: 5.0,
                  child: Center(
                    child: Column(
                      children: [
                        Expanded(
                          child: RawImage(
                            image: pages[index],
                            fit: BoxFit.contain,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            "الصفحة $pageNumber",
                            style: TextStyle(
                              fontSize: 18,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

