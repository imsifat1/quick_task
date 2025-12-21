import '../../domain/entities/news_article.dart';

class NewsArticleModel extends NewsArticle {
  NewsArticleModel({
    required super.id,
    required super.title,
    required super.body,
  });

  factory NewsArticleModel.fromJson(Map<String, dynamic> json) {
    return NewsArticleModel(
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}
