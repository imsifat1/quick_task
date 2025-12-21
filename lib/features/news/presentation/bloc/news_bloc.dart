import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../domain/entities/news_article.dart';
import '../../domain/repositories/news_repositories.dart';

part 'news_event.dart';
part 'news_state.dart';

class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final NewsRepository repository;

  NewsBloc(this.repository) : super(NewsInitial()) {
    on<LoadNews>((event, emit) async {
      emit(NewsLoading());
      try {
        final news = await repository.fetchNews();
        emit(NewsLoaded(news));
      } catch (e) {
        emit(NewsError('Failed to load news'));
      }
    });
  }
}