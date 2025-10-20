import 'package:flutter/material.dart';
import '../../features/posts/presentation/pages/posts_page.dart';

class AppRoutes {
  static const String posts = '/posts';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case posts:
        return MaterialPageRoute(builder: (_) => const PostsPage());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
