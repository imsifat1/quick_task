import 'dart:convert';
import 'package:http/http.dart' as http;

import '../model/news_article_model.dart';

class NewsRemoteDataSource {
  Future<List<NewsArticleModel>> fetchNews() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/posts'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load news');
    }

    final List data = json.decode(response.body);
    return data
        .take(20)
        .map((e) => NewsArticleModel.fromJson(e))
        .toList();
  }
}
