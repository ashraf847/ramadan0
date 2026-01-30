


import 'dart:io';
import 'dart:convert';
import 'dart:ui' as ui;
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class QuranPagesManager {
  static final QuranPagesManager _instance = QuranPagesManager._internal();
  factory QuranPagesManager() => _instance;
  QuranPagesManager._internal();

  String? _baselocalPath;
  List<dynamic> quranApiJsonData = [];
  int currentDownloadingThreads = 0;
  final String baseQuranUrl = 'https://alquran.vip/APIs/quranPagesImage';
  
  Function(ui.Image)? onPageFetched;
  Function(String)? onPageDownloaded;

  Future<String> get baseLocalPath async {
    if (_baselocalPath == null) {
      var directory = (await getApplicationDocumentsDirectory()).path + '/';
      final folderPath = '${directory}quran_pages';
      final folder = Directory(folderPath);
      if (!await folder.exists()) {
        await folder.create(recursive: true);
      }
      _baselocalPath = folderPath;
    }
    return _baselocalPath!;
  }

  Future<String> _getImageUrl(int pageNumber) async {
    if (quranApiJsonData.isEmpty) {
      Uri url = Uri.parse(baseQuranUrl);
      final response = await http.get(url).timeout(const Duration(seconds: 30));
      
      if (response.statusCode == 200) {
        Map<String, dynamic> body = jsonDecode(response.body);
        String status = body['status'];
        int fetchPages = body['total_pages'];
        
        if (status == 'success' && fetchPages == 604) {
          quranApiJsonData = body['pages'];
        }
      } else {
        throw NetworkException('Failed to load data');
      }
    }

    return quranApiJsonData.firstWhere(
      (page) => page['page_number'] == pageNumber,
    )['page_url'];
  }

  Future<void> downloadPage(int pageNumber, int jozz) async {
    if (!await isPageSaved(pageNumber, jozz)) {
      currentDownloadingThreads++;
      try {
        String imageUrl = await _getImageUrl(pageNumber);
        var response = await http.get(Uri.parse(imageUrl)).timeout(const Duration(minutes: 10));
        if (response.statusCode == 200) {
          await savePage(pageNumber, jozz, response.bodyBytes);
          onPageDownloaded?.call(await pagePath(jozz, pageNumber));
          currentDownloadingThreads--;
        } else {
          currentDownloadingThreads--;
          throw Exception('Failed to download page $pageNumber');
        }
      } catch (e) {
        currentDownloadingThreads--;
        print('Error downloading page $pageNumber: $e');
      }
    }
  }

  Future<List<ui.Image>> getSurahAlKahfPages() async {
    List<ui.Image> images = [];
   
    for (int i = 293; i <= 304; i++) {
      String path = await pagePath(15, i);
      if (await File(path).exists()) {
        ui.Image image = await loadImage(File(path));
        images.add(image);
        onPageFetched?.call(image);
      }
    }
    return images;
  }

  Future<void> savePage(int pageNumber, int jozz, List<int> data) async {
    String path = await pagePath(jozz, pageNumber);
    await File(path).writeAsBytes(data);
  }

  Future<String> pagePath(int juzzNumber, int page) async {
    String path = '${await baseLocalPath}/page_$page.png';
    return path;
  }

  Future<ui.Image> loadImage(File file) async {
    final bytes = await file.readAsBytes();
    final codec = await ui.instantiateImageCodec(bytes);
    final frame = await codec.getNextFrame();
    return frame.image;
  }

  Future<bool> isPageSaved(int pageNumber, int juzzNumber) async {
    String path = await pagePath(juzzNumber, pageNumber);
    return File(path).exists();
  }
}

class NetworkException implements Exception {
  final String message;
  NetworkException(this.message);
  
  @override
  String toString() => 'NetworkException: $message';
}