import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

final GoRouter _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const DeepLinkHomePage(),
    ),
    GoRoute(
      path: '/article/:slug',
      builder: (context, state) => ArticlePage(
        slug: state.pathParameters['slug']!,
        source: state.uri.queryParameters['source'],
      ),
    ),
  ],
);

void main() => runApp(const GoRouterDeepLinkLessonApp());

class GoRouterDeepLinkLessonApp extends StatelessWidget {
  const GoRouterDeepLinkLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        routerConfig: _router,
      );
}

class DeepLinkHomePage extends StatelessWidget {
  const DeepLinkHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Deep Link / Web URL')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => context.go(
              '/article/flutter-router?source=home',
            ),
            child: const Text('Open article URL'),
          ),
        ),
      );
}

class ArticlePage extends StatelessWidget {
  const ArticlePage({super.key, required this.slug, this.source});

  final String slug;
  final String? source;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Article')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Article slug: $slug'),
              Text('Source: ${source ?? 'direct link'}'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => context.go('/'),
                child: const Text('Home'),
              ),
            ],
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
/article/:slug route path parameter এবং ?source= query parameter parse করে।
এই URL browser address bar বা app link থেকে open করা যায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. :slug dynamic path parameter।
2. state.pathParameters['slug'] matched slug দেয়।
3. state.uri.queryParameters['source'] query value দেয়।
4. context.go() URL location update করে।
5. MaterialApp.router browser URL ও Router integration দেয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – DEEP LINK & WEB URL
================================================================================
Deep link app-এর নির্দিষ্ট content-এ direct navigation করে। go_router path
template, query parameters ও browser URL-এর সঙ্গে route state synchronize করে।
Native app links-এর জন্য Android/iOS platform association configuration-ও লাগে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
GoRoute:
- path: '/article/:slug'
- builder: (BuildContext, GoRouterState) → Widget

GoRouterState:
- pathParameters → Map<String, String>
- uri → Uri
- matchedLocation → String
- extra → Object?
- error → Exception?

GoRouter:
- initialLocation
- routes
- redirect
- errorBuilder

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- GoRouter: route configuration।
- GoRoute: URL route pattern।
- GoRouterState: route parameters।
- Uri: path/query parser।
- context.go(): location navigation।
- context.push(): stack navigation।
- MaterialApp.router: router integration।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- /article/:slug path parameter ব্যবহার করো।
- ?source=notification query parameter পাঠাও।
- errorBuilder দিয়ে invalid URL handle করো।
- Flutter web-এ refresh ও browser Back/Forward test করো।
- Android App Links/iOS Universal Links আলাদাভাবে configure করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- GoRouter
- GoRoute
- GoRouterState
- Uri
- RouteInformation
- MaterialApp.router

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. /article/flutter-router URL open করো।
2. slug page-এ display করো।
3. query parameter থেকে source display করো।
4. Browser refresh ও Back/Forward test করো।
================================================================================
*/