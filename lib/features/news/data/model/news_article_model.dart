import '../../domain/entities/news_article.dart';

class NewsArticleModel extends NewsArticle {
  NewsArticleModel({
    required super.id,
    required super.title,
    required super.description,
    required super.content,
    required super.imageUrl,
    required super.author,
    required super.source,
    required super.publishedAt,
    required super.url,
  });

  factory NewsArticleModel.fromJson(Map<String, dynamic> json) {
    return NewsArticleModel(
      id: json['url'],
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      content: json['content'] ?? '',
      imageUrl: json['urlToImage'] ?? '',
      author: json['author'] ?? 'Unknown',
      source: json['source']?['name'] ?? '',
      publishedAt: DateTime.parse(json['publishedAt']),
      url: json['url'],
    );
  }
}
