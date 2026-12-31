import 'package:material_ui/material_ui.dart';

void main() => runApp(const RouterDeepLinksLessonApp());

class RouterDeepLinksLessonApp extends StatefulWidget {
  const RouterDeepLinksLessonApp({super.key});

  @override
  State<RouterDeepLinksLessonApp> createState() =>
      _RouterDeepLinksLessonAppState();
}

class _RouterDeepLinksLessonAppState extends State<RouterDeepLinksLessonApp> {
  late final ArticleRouteParser _parser;
  late final ArticleRouterDelegate _delegate;

  @override
  void initState() {
    super.initState();
    _parser = ArticleRouteParser();
    _delegate = ArticleRouterDelegate();
  }

  @override
  Widget build(BuildContext context) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        routeInformationParser: _parser,
        routerDelegate: _delegate,
      );
}

class ArticleRouteConfig {
  const ArticleRouteConfig.home()
      : slug = null,
        source = null,
        isUnknown = false;

  const ArticleRouteConfig.article(this.slug, {this.source})
      : isUnknown = false;

  const ArticleRouteConfig.unknown()
      : slug = null,
        source = null,
        isUnknown = true;

  final String? slug;
  final String? source;
  final bool isUnknown;
}

class ArticleRouteParser extends RouteInformationParser<ArticleRouteConfig> {
  @override
  Future<ArticleRouteConfig> parseRouteInformation(
    RouteInformation routeInformation,
  ) async {
    final uri = routeInformation.uri;
    final segments = uri.pathSegments;

    if (segments.isEmpty) return const ArticleRouteConfig.home();

    if (segments.length == 2 && segments.first == 'article') {
      return ArticleRouteConfig.article(
        segments[1],
        source: uri.queryParameters['source'],
      );
    }

    return const ArticleRouteConfig.unknown();
  }

  @override
  RouteInformation restoreRouteInformation(ArticleRouteConfig configuration) {
    if (configuration.slug != null) {
      return RouteInformation(
        uri: Uri(
          path: '/article/${configuration.slug}',
          queryParameters:
              configuration.source == null ? null : {'source': configuration.source!},
        ),
      );
    }
    return RouteInformation(
      uri: Uri(path: configuration.isUnknown ? '/not-found' : '/'),
    );
  }
}

class ArticleRouterDelegate extends RouterDelegate<ArticleRouteConfig>
    with ChangeNotifier, PopNavigatorRouterDelegateMixin<ArticleRouteConfig> {
  @override
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  ArticleRouteConfig _configuration = const ArticleRouteConfig.home();

  @override
  ArticleRouteConfig get currentConfiguration => _configuration;

  void _openArticle(String slug) {
    _configuration = ArticleRouteConfig.article(slug, source: 'in-app');
    notifyListeners();
  }

  void _goHome() {
    _configuration = const ArticleRouteConfig.home();
    notifyListeners();
  }

  @override
  Future<void> setNewRoutePath(ArticleRouteConfig configuration) async {
    _configuration = configuration;
    notifyListeners();
  }

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      pages: <Page<dynamic>>[
        MaterialPage<void>(
          key: const ValueKey('home'),
          child: ArticleHomePage(
            onOpenArticle: () => _openArticle('flutter-router'),
          ),
        ),
        if (_configuration.slug != null)
          MaterialPage<void>(
            key: ValueKey('article-${_configuration.slug}'),
            child: ArticleDetailsPage(
              slug: _configuration.slug!,
              source: _configuration.source,
              onBack: _goHome,
            ),
          ),
        if (_configuration.isUnknown)
          MaterialPage<void>(
            key: const ValueKey('not-found'),
            child: ArticleNotFoundPage(onBack: _goHome),
          ),
      ],
      onDidRemovePage: (page) {
        if (page.key == const ValueKey('not-found') ||
            page.key == ValueKey<String>('article-${_configuration.slug}')) {
          _goHome();
        }
      },
    );
  }
}

class ArticleHomePage extends StatelessWidget {
  const ArticleHomePage({super.key, required this.onOpenArticle});

  final VoidCallback onOpenArticle;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Deep Links')),
        body: Center(
          child: ElevatedButton(
            onPressed: onOpenArticle,
            child: const Text('Open Flutter Router article'),
          ),
        ),
      );
}

class ArticleDetailsPage extends StatelessWidget {
  const ArticleDetailsPage({
    super.key,
    required this.slug,
    required this.source,
    required this.onBack,
  });

  final String slug;
  final String? source;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Article')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Article slug: $slug'),
              Text('Opened from: ${source ?? 'direct link'}'),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: onBack, child: const Text('Home')),
            ],
          ),
        ),
      );
}

class ArticleNotFoundPage extends StatelessWidget {
  const ArticleNotFoundPage({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Article not found')),
        body: Center(
          child: ElevatedButton(onPressed: onBack, child: const Text('Home')),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Router parser /article/flutter-router?source=in-app URL parse করে slug ও source
configuration-এ রাখে। Browser address bar-এর direct deep link-ও একই parser পায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. URI pathSegments থেকে article slug নেওয়া হয়।
2. queryParameters থেকে source নেওয়া হয়।
3. ArticleRouteConfig typed deep-link state রাখে।
4. restoreRouteInformation configuration থেকে URL পুনরায় তৈরি করে।
5. RouterDelegate parsed config অনুযায়ী article page দেখায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – ROUTER DEEP LINKS
================================================================================
Deep link হলো app-এর নির্দিষ্ট content বা location-এ সরাসরি পৌঁছানোর URL।
Router architecture incoming URL-কে typed configuration-এ parse করে এবং
browser URL restore/report করার পথও দেয়। Web URL, app links ও notification links
একই route model ব্যবহার করতে পারে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
RouteInformationParser<T>:
- parseRouteInformation(RouteInformation) → Future<T>
- restoreRouteInformation(T) → RouteInformation??

RouteInformation:
- uri → Uri
- state → Object?

Uri:
- pathSegments → List<String>
- queryParameters → Map<String, String>
- path → String
- query → String

RouterDelegate<T>:
- currentConfiguration → T?
- setNewRoutePath(T) → Future<void>
- build(BuildContext) → Widget

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- MaterialApp.router: Router-based app setup।
- Router<T>: parser ও delegate connect করে।
- RouteInformationProvider: incoming location provide করে।
- RouterDelegate<T>: pages build করে।
- Navigator.pages: declarative page stack।
- Deep linking: app/web URL থেকে route resolve।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- /article/<slug> path ব্যবহার করো।
- ?source=notification query parameter parse করো।
- Invalid slug validation যোগ করো।
- Browser refresh ও Back/Forward test করো।
- Android App Links/iOS Universal Links configuration আলাদাভাবে করতে হয়।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- RouteInformationParser<T>
- RouteInformation
- Uri
- Router<T>
- RouterDelegate<T>
- Navigator
- Page<T>

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. /article/flutter-router URL open করো।
2. source query parameter parse করো।
3. Unknown slug-এর জন্য not-found page দেখাও।
4. Browser Back/Forward navigation test করো।
================================================================================
*/