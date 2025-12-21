import 'package:go_router/go_router.dart';

import '../features/news/domain/entities/news_article.dart';
import '../features/news/presentation/screens/news_details_screen.dart';
import '../features/news/presentation/screens/news_screen.dart';
import '../features/profile/presentation/screens/profile_screen.dart';
import '../features/tasks/domain/entities/task.dart';
import '../features/tasks/presentation/screens/task_form_screen.dart';
import '../features/tasks/presentation/screens/task_list_screen.dart';
import 'main_scaffold.dart';

class AppRouter {
  static final router = GoRouter(
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return MainScaffold(child: child);
        },
        routes: [
          GoRoute(
            path: '/tasks',
            builder: (_, __) => const TaskListScreen(),
          ),
          GoRoute(
            path: '/tasks/create',
            builder: (_, __) => const TaskFormScreen(),
          ),
          GoRoute(
            path: '/tasks/edit',
            builder: (context, state) {
              final task = state.extra as Task;
              return TaskFormScreen(task: task);
            },
          ),
          GoRoute(
            path: '/news',
            builder: (_, __) => const NewsScreen(),
          ),
          GoRoute(
            path: '/news/details',
            builder: (context, state) {
              final article = state.extra as NewsArticle;
              return NewsDetailScreen(article: article);
            },
          ),
          GoRoute(
            path: '/profile',
            builder: (_, __) => const ProfileScreen(),
          ),
        ],
      ),
    ],
    initialLocation: '/tasks',
  );
}
