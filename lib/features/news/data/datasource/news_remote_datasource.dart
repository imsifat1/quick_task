import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

import '../model/news_article_model.dart';

class NewsRemoteDataSource {
  final _apiKey = dotenv.env['NEWS_API_KEY']!;
  final baseUrl = dotenv.env['NEWS_API_BASE_URL']!;
  final query = dotenv.env['NEWS_DEFAULT_QUERY']!;
  final sortBy = dotenv.env['NEWS_SORT_BY']!;
  Future<List<NewsArticleModel>> fetchNews() async {
    final uri = Uri.parse('$baseUrl/everything').replace(
      queryParameters: {
        'q': query,
        'sortBy': sortBy,
        'from': DateTime.now()
            .subtract(const Duration(days: 1))
            .toIso8601String()
            .split('T')
            .first,
        'apiKey': _apiKey,
      },
    );

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load news');
    }

    final decoded = json.decode(response.body);

    final List articles = decoded['articles'];

    return articles
        .map((e) => NewsArticleModel.fromJson(e))
        .toList();
  }
}
