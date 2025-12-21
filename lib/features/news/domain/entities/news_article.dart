class NewsArticle {
  final String id; // use URL hash or publishedAt
  final String title;
  final String description;
  final String content;
  final String imageUrl;
  final String author;
  final String source;
  final DateTime publishedAt;
  final String url;

  NewsArticle({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.author,
    required this.source,
    required this.publishedAt,
    required this.url,
  });
}
