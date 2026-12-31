import 'package:material_ui/material_ui.dart';

void main() => runApp(const RouteInfoParserLessonApp());

class RouteInfoParserLessonApp extends StatefulWidget {
  const RouteInfoParserLessonApp({super.key});

  @override
  State<RouteInfoParserLessonApp> createState() =>
      _RouteInfoParserLessonAppState();
}

class _RouteInfoParserLessonAppState extends State<RouteInfoParserLessonApp> {
  late final ItemRouteInformationParser _parser;
  late final ItemRouterDelegate _delegate;

  @override
  void initState() {
    super.initState();
    _parser = ItemRouteInformationParser();
    _delegate = ItemRouterDelegate();
  }

  @override
  Widget build(BuildContext context) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        routeInformationParser: _parser,
        routerDelegate: _delegate,
      );
}

class ItemRoutePath {
  const ItemRoutePath.home()
      : itemId = null,
        isUnknown = false;

  const ItemRoutePath.item(this.itemId) : isUnknown = false;

  const ItemRoutePath.unknown()
      : itemId = null,
        isUnknown = true;

  final String? itemId;
  final bool isUnknown;

  bool get isHome => itemId == null && !isUnknown;
}

class ItemRouteInformationParser
    extends RouteInformationParser<ItemRoutePath> {
  @override
  Future<ItemRoutePath> parseRouteInformation(
    RouteInformation routeInformation,
  ) async {
    final segments = routeInformation.uri.pathSegments;

    if (segments.isEmpty) return const ItemRoutePath.home();

    if (segments.length == 2 && segments.first == 'item') {
      return ItemRoutePath.item(segments[1]);
    }

    return const ItemRoutePath.unknown();
  }

  @override
  RouteInformation restoreRouteInformation(ItemRoutePath configuration) {
    if (configuration.itemId != null) {
      return RouteInformation(
        uri: Uri(path: '/item/${configuration.itemId}'),
      );
    }
    return RouteInformation(
      uri: Uri(path: configuration.isUnknown ? '/not-found' : '/'),
    );
  }
}

class ItemRouterDelegate extends RouterDelegate<ItemRoutePath>
    with ChangeNotifier, PopNavigatorRouterDelegateMixin<ItemRoutePath> {
  @override
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  ItemRoutePath _configuration = const ItemRoutePath.home();

  @override
  ItemRoutePath get currentConfiguration => _configuration;

  void _showItem(String id) {
    _configuration = ItemRoutePath.item(id);
    notifyListeners();
  }

  void _goHome() {
    _configuration = const ItemRoutePath.home();
    notifyListeners();
  }

  @override
  Future<void> setNewRoutePath(ItemRoutePath configuration) async {
    _configuration = configuration;
    notifyListeners();
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Page<dynamic>>[
      MaterialPage<void>(
        key: const ValueKey('home'),
        child: ItemHomePage(onOpenItem: () => _showItem('42')),
      ),
      if (_configuration.itemId != null)
        MaterialPage<void>(
          key: ValueKey('item-${_configuration.itemId}'),
          child: ItemDetailsPage(
            itemId: _configuration.itemId!,
            onBack: _goHome,
          ),
        ),
      if (_configuration.isUnknown)
        MaterialPage<void>(
          key: const ValueKey('not-found'),
          child: NotFoundPage(onBack: _goHome),
        ),
    ];

    return Navigator(
      key: navigatorKey,
      pages: pages,
      onDidRemovePage: (page) {
        if (page.key == ValueKey<String>('item-${_configuration.itemId}') ||
            page.key == const ValueKey('not-found')) {
          _goHome();
        }
      },
    );
  }
}

class ItemHomePage extends StatelessWidget {
  const ItemHomePage({super.key, required this.onOpenItem});

  final VoidCallback onOpenItem;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('RouteInformationParser')),
        body: Center(
          child: ElevatedButton(
            onPressed: onOpenItem,
            child: const Text('Open item 42'),
          ),
        ),
      );
}

class ItemDetailsPage extends StatelessWidget {
  const ItemDetailsPage({super.key, required this.itemId, required this.onBack});

  final String itemId;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Item details')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Parsed item ID: $itemId'),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: onBack, child: const Text('Home')),
            ],
          ),
        ),
      );
}

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Unknown route')),
        body: Center(
          child: ElevatedButton(onPressed: onBack, child: const Text('Home')),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
RouteInformationParser incoming URI path থেকে ItemRoutePath configuration
তৈরি করে। /item/42 path থেকে item ID 42 parse হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. RouteInformation.uri current URI দেয়।
2. parseRouteInformation URI segments পড়ে configuration তৈরি করে।
3. ItemRoutePath typed route state বহন করে।
4. restoreRouteInformation configuration-কে URI-তে ফেরত নেয়।
5. RouterDelegate parsed configuration অনুযায়ী Page list তৈরি করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – ROUTEINFORMATIONPARSER
================================================================================
RouteInformationParser<T> platform route information—যেমন browser URL বা
incoming deep link—কে app-এর typed route configuration-এ রূপান্তর করে।
restoreRouteInformation উল্টোভাবে configuration থেকে URL তৈরি করে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
RouteInformationParser<T>:
- parseRouteInformation(RouteInformation routeInformation) → Future<T>
- restoreRouteInformation(T configuration) → RouteInformation??

RouteInformation:
- uri → Uri
- state → Object?

Uri:
- path → String
- pathSegments → List<String>
- queryParameters → Map<String, String>

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Router<T>: parser ও delegate coordinate করে।
- RouterDelegate<T>: configuration থেকে page stack তৈরি করে।
- RouteInformationProvider: current route information সরবরাহ করে।
- RouteInformationReportingType: URL reporting behavior।
- MaterialApp.router: Router-based app root।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- /item/42?tab=reviews থেকে query parameter parse করো।
- Invalid ID validation যোগ করো।
- restoreRouteInformation দিয়ে browser URL restore করো।
- Browser Back/Forward test করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- RouteInformationParser<T>
- RouteInformation
- ItemRoutePath
- Uri
- Router<T>
- RouterDelegate<T>
- MaterialApp.router

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. /item/42 path parse করো।
2. item ID configuration-এ রাখো।
3. Unknown path-এর জন্য not-found page দেখাও।
4. Query parameter parse ও restore করো।
================================================================================
*/