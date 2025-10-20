# Routing with GoRouter

This document explains how to use GoRouter for navigation in this Flutter boilerplate.

## Overview

GoRouter is a declarative routing package for Flutter that provides:
- Type-safe navigation
- Deep linking support
- Nested routing
- Redirection and guards
- Error handling

## Configuration

The router is configured in `lib/config/routes/app_router.dart`:

```dart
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
    errorBuilder: (context, state) => ErrorPage(state),
  );
}
```

## Basic Navigation

### Navigate to a Route

```dart
// Using path
context.go('/posts');

// Using named route
context.goNamed('posts');
```

### Navigate with Parameters

#### Path Parameters

1. Define route with parameter:
```dart
GoRoute(
  path: '/post/:id',
  name: 'post-detail',
  pageBuilder: (context, state) {
    final id = state.pathParameters['id']!;
    return MaterialPage(
      key: state.pageKey,
      child: PostDetailPage(id: id),
    );
  },
)
```

2. Navigate to route:
```dart
context.go('/post/123');

// Or using named route
context.goNamed('post-detail', pathParameters: {'id': '123'});
```

#### Query Parameters

1. Access query parameters:
```dart
GoRoute(
  path: '/search',
  pageBuilder: (context, state) {
    final query = state.uri.queryParameters['q'] ?? '';
    return MaterialPage(
      child: SearchPage(query: query),
    );
  },
)
```

2. Navigate with query:
```dart
context.go('/search?q=flutter');
```

### Navigate Back

```dart
context.pop();

// Pop with result
context.pop(result);
```

### Replace Current Route

```dart
// Replace current route
context.pushReplacement('/login');

// Or using named route
context.pushReplacementNamed('login');
```

## Advanced Features

### Nested Routes

```dart
GoRoute(
  path: '/home',
  builder: (context, state) => const HomePage(),
  routes: [
    GoRoute(
      path: 'profile',
      builder: (context, state) => const ProfilePage(),
    ),
    GoRoute(
      path: 'settings',
      builder: (context, state) => const SettingsPage(),
    ),
  ],
)
```

Access nested routes:
```dart
context.go('/home/profile');
context.go('/home/settings');
```

### Route Guards (Redirection)

Protect routes with authentication:

```dart
static final GoRouter router = GoRouter(
  redirect: (context, state) {
    final isLoggedIn = sl<AuthService>().isLoggedIn;
    final isGoingToLogin = state.matchedLocation == '/login';

    if (!isLoggedIn && !isGoingToLogin) {
      return '/login';
    }
    if (isLoggedIn && isGoingToLogin) {
      return '/home';
    }
    return null; // No redirect
  },
  routes: [...],
);
```

### Passing Objects Between Routes

#### Option 1: Using Extra

```dart
// Navigate with object
context.goNamed(
  'post-detail',
  extra: PostModel(...),
);

// Receive object
GoRoute(
  name: 'post-detail',
  pageBuilder: (context, state) {
    final post = state.extra as PostModel;
    return MaterialPage(
      child: PostDetailPage(post: post),
    );
  },
)
```

#### Option 2: Using State Management

Better for complex data:

```dart
// Set data in Cubit/Bloc
context.read<PostCubit>().selectPost(post);

// Navigate
context.goNamed('post-detail');

// Access in next page
BlocBuilder<PostCubit, PostState>(
  builder: (context, state) {
    if (state is PostSelected) {
      return PostDetailView(post: state.post);
    }
    return const SizedBox();
  },
)
```

### Shell Routes (Persistent UI)

For bottom navigation or drawer:

```dart
final router = GoRouter(
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return ScaffoldWithNavBar(child: child);
      },
      routes: [
        GoRoute(
          path: '/home',
          builder: (context, state) => const HomePage(),
        ),
        GoRoute(
          path: '/posts',
          builder: (context, state) => const PostsPage(),
        ),
      ],
    ),
  ],
);
```

### Transition Animations

Custom page transitions:

```dart
GoRoute(
  path: '/posts',
  pageBuilder: (context, state) => CustomTransitionPage(
    key: state.pageKey,
    child: const PostsPage(),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: animation,
        child: child,
      );
    },
  ),
)
```

## Navigation Patterns

### Bottom Navigation

```dart
class ScaffoldWithNavBar extends StatelessWidget {
  final Widget child;

  const ScaffoldWithNavBar({required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _calculateSelectedIndex(context),
        onTap: (index) => _onItemTapped(index, context),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Posts'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  int _calculateSelectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    if (location == '/home') return 0;
    if (location.startsWith('/posts')) return 1;
    if (location.startsWith('/profile')) return 2;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/home');
        break;
      case 1:
        context.go('/posts');
        break;
      case 2:
        context.go('/profile');
        break;
    }
  }
}
```

### Drawer Navigation

```dart
class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              context.go('/home');
              Navigator.pop(context); // Close drawer
            },
          ),
          ListTile(
            leading: const Icon(Icons.list),
            title: const Text('Posts'),
            onTap: () {
              context.go('/posts');
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
```

## Deep Linking

GoRouter automatically handles deep links. Configure in Android and iOS:

### Android (`android/app/src/main/AndroidManifest.xml`)

```xml
<intent-filter>
    <action android:name="android.intent.action.VIEW" />
    <category android:name="android.intent.category.DEFAULT" />
    <category android:name="android.intent.category.BROWSABLE" />
    <data
        android:scheme="https"
        android:host="yourdomain.com" />
</intent-filter>
```

### iOS (`ios/Runner/Info.plist`)

```xml
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>https</string>
        </array>
        <key>CFBundleURLName</key>
        <string>yourdomain.com</string>
    </dict>
</array>
```

## Error Handling

Custom error page:

```dart
errorBuilder: (context, state) => Scaffold(
  body: Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.error_outline, size: 64, color: Colors.red),
        const SizedBox(height: 16),
        Text('Error: ${state.error}'),
        ElevatedButton(
          onPressed: () => context.go('/'),
          child: const Text('Go Home'),
        ),
      ],
    ),
  ),
),
```

## Debugging

Enable debug logging:

```dart
GoRouter(
  debugLogDiagnostics: true, // Set to false in production
  routes: [...],
)
```

## Best Practices

1. **Use Named Routes**: Easier to refactor and maintain
2. **Type Safety**: Pass data through Cubit/Bloc instead of route params when possible
3. **Keep Routes Organized**: Group related routes together
4. **Error Handling**: Always provide an error builder
5. **Deep Linking**: Plan your route structure for deep linking support
6. **Testing**: Test navigation flows with integration tests

## Common Patterns

### Conditional Navigation

```dart
void navigateBasedOnAuth(BuildContext context) {
  final isLoggedIn = sl<AuthService>().isLoggedIn;
  if (isLoggedIn) {
    context.go('/home');
  } else {
    context.go('/login');
  }
}
```

### Navigate and Clear Stack

```dart
// For logout scenarios
context.go('/login');
```

### Navigate with Result

```dart
// Page A
final result = await context.push('/select-item');
if (result != null) {
  // Handle result
}

// Page B
context.pop(selectedItem);
```

## Additional Resources

- [GoRouter Documentation](https://pub.dev/packages/go_router)
- [GoRouter Examples](https://github.com/flutter/packages/tree/main/packages/go_router/example)
- [Deep Linking Guide](https://docs.flutter.dev/development/ui/navigation/deep-linking)

