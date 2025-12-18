// lib/services/news_api.dart

import 'package:dio/dio.dart';
import '../model/article.dart'; 

class NewsAPI {
  final Dio _dio = Dio();
  // URL hoàn chỉnh với API Key và country=us
  static const String NEWS_API_URL = 
      'https://newsapi.org/v2/top-headlines?apiKey=f7d7ea3a165245c3a8b3c5895ac596f4&country=us'; 

  Future<List<Article>> fetchArticles() async {
    try {
      final response = await _dio.get(NEWS_API_URL);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = response.data;
        final List<dynamic> articlesJson = data['articles'];

        return articlesJson
            .map((x) => Article.fromJson(x))
            .where((article) => article.title != null)
            .toList();
      } else {
        throw Exception('Lỗi API: Status Code ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Lỗi mạng hoặc server: ${e.message}');
    } catch (e) {
      throw Exception('Đã xảy ra lỗi không xác định: $e');
    }
  }
}

var news_api = NewsAPI();