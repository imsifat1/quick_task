import '../../domain/entities/news_article.dart';
import '../../domain/repositories/news_repositories.dart';
import '../datasource/news_remote_datasource.dart';

class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource remote;

  NewsRepositoryImpl(this.remote);

  @override
  Future<List<NewsArticle>> fetchNews() {
    return remote.fetchNews();
  }
}
