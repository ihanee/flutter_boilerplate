import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/posts/presentation/pages/posts_page.dart';

class AppRouter {
  static const String posts = '/posts';

  static final GoRouter router = GoRouter(
    initialLocation: posts,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: posts,
        name: 'posts',
        pageBuilder: (context, state) => MaterialPage(
          key: state.pageKey,
          child: const PostsPage(),
        ),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Page not found: ${state.matchedLocation}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.go(posts),
              child: const Text('Go to Home'),
            ),
          ],
        ),
      ),
    ),
  );
}

