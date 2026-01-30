
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:ramadan4/core/screens/qurain/QuranPagesManager.dart';

class AlkahfScreen extends StatefulWidget {
  @override
  _AlkahfScreenState createState() => _AlkahfScreenState();
}

class _AlkahfScreenState extends State<AlkahfScreen> {
  final QuranPagesManager _quranManager = QuranPagesManager();
  late Future<List<ui.Image>> _pagesFuture;
  final PageController _pageController = PageController();
  bool _isDownloading = false;

  @override
  void initState() {
    super.initState();
    _loadPages();
  }

  void _loadPages() {
    setState(() {
      _pagesFuture = _quranManager.getSurahAlKahfPages();
    });
  }

  Future<void> _downloadPages() async {
    setState(() {
      _isDownloading = true;
    });
    
    try {
      for (int i = 293; i <= 304; i++) {
        await _quranManager.downloadPage(i, 15);
      }
      _loadPages();
    } finally {
      setState(() {
        _isDownloading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("سورة الكهف", 
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.secondary,
          ),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
         
            gradient: LinearGradient(
              colors: [
                Theme.of(context).colorScheme.primary,
                Theme.of(context).colorScheme.primary.withOpacity(0.9),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).colorScheme.primary,
              Theme.of(context).colorScheme.primary
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: FutureBuilder<List<ui.Image>>(
          future: _pagesFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    Theme.of(context).colorScheme.secondary,
                  ),
                ),
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Text('حدث خطأ: ${snapshot.error}',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
              );
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('الصفحات غير متوفرة',
                      style: TextStyle(
                        fontSize: 18,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Theme.of(context).colorScheme.secondary,
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: BorderSide(
                            color: Theme.of(context).colorScheme.secondary,
                            width: 1,
                          ),
                        ),
                      ),
                      onPressed: _isDownloading ? null : _downloadPages,
                      child: _isDownloading 
                          ? SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Theme.of(context).colorScheme.secondary,
                                ),
                              ),
                            )
                          : Text('تحميل صفحات سورة الكهف',
                              style: TextStyle(fontSize: 16)),
                    ),
                  ],
                ),
              );
            }

            final pages = snapshot.data!;
            
            return PageView.builder(
              controller: _pageController,
              itemCount: pages.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: InteractiveViewer(
                    panEnabled: true,
                    minScale: 0.5,
                    maxScale: 3.0,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: RawImage(
                        image: pages[index],
                        fit: BoxFit.contain,
                      ),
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

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}