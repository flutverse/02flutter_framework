import 'package:material_ui/material_ui.dart';

void main() => runApp(const RouterDelegateLessonApp());

class RouterDelegateLessonApp extends StatefulWidget {
  const RouterDelegateLessonApp({super.key});

  @override
  State<RouterDelegateLessonApp> createState() =>
      _RouterDelegateLessonAppState();
}

class _RouterDelegateLessonAppState extends State<RouterDelegateLessonApp> {
  late final DemoRouteInformationParser _parser;
  late final DemoRouterDelegate _delegate;

  @override
  void initState() {
    super.initState();
    _parser = DemoRouteInformationParser();
    _delegate = DemoRouterDelegate();
  }

  @override
  Widget build(BuildContext context) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        routeInformationParser: _parser,
        routerDelegate: _delegate,
      );
}

class DemoRouteInformationParser extends RouteInformationParser<String> {
  @override
  Future<String> parseRouteInformation(RouteInformation routeInformation) async {
    final path = routeInformation.uri.path;
    return path.isEmpty ? '/' : path;
  }

  @override
  RouteInformation restoreRouteInformation(String configuration) {
    return RouteInformation(uri: Uri.parse(configuration));
  }
}

class DemoRouterDelegate extends RouterDelegate<String>
    with ChangeNotifier, PopNavigatorRouterDelegateMixin<String> {
  @override
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  String _path = '/';

  @override
  String get currentConfiguration => _path;

  void _goTo(String path) {
    _path = path;
    notifyListeners();
  }

  @override
  Future<void> setNewRoutePath(String configuration) async {
    _path = configuration == '/details' ? '/details' : '/';
    notifyListeners();
  }

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      pages: <Page<dynamic>>[
        MaterialPage<void>(
          key: const ValueKey('/'),
          child: RouterHomePage(onOpenDetails: () => _goTo('/details')),
        ),
        if (_path == '/details')
          MaterialPage<void>(
            key: const ValueKey('/details'),
            child: RouterDetailsPage(onBack: () => _goTo('/')),
          ),
      ],
      onDidRemovePage: (page) {
        if (page.key == const ValueKey('/details')) {
          _goTo('/');
        }
      },
    );
  }
}

class RouterHomePage extends StatelessWidget {
  const RouterHomePage({super.key, required this.onOpenDetails});

  final VoidCallback onOpenDetails;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('RouterDelegate')),
        body: Center(
          child: ElevatedButton(
            onPressed: onOpenDetails,
            child: const Text('Open details page'),
          ),
        ),
      );
}

class RouterDetailsPage extends StatelessWidget {
  const RouterDetailsPage({super.key, required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Details')),
        body: Center(
          child: ElevatedButton(
            onPressed: onBack,
            child: const Text('Return home'),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
MaterialApp.router-এর RouterDelegate route configuration অনুযায়ী Navigator.pages
তৈরি করে। Home থেকে Details-এ গেলে delegate configuration update করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. RouterDelegate app-এর route state ও page stack তৈরি করে।
2. currentConfiguration বর্তমান route configuration expose করে।
3. setNewRoutePath incoming route configuration apply করে।
4. build() Navigator ও Page list তৈরি করে।
5. notifyListeners() route state পরিবর্তন Router-কে জানায়।
6. onDidRemovePage page pop হলে page list update করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – ROUTERDELEGATE
================================================================================
RouterDelegate হলো declarative navigation-এর মূল controller। এটি app-এর
navigation state থেকে Navigator.pages তৈরি করে এবং platform route information
পরিবর্তন হলে নতুন configuration গ্রহণ করে। Imperative Navigator.push/pop-এর
বদলে এখানে page stack state-driven হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
RouterDelegate<T>:
- currentConfiguration → T?
- setNewRoutePath(T configuration) → Future<void>
- setInitialRoutePath(T configuration) → Future<void>
- build(BuildContext context) → Widget
- popRoute() → Future<bool>
- setRestoredRoutePath(T configuration) → Future<void>

PopNavigatorRouterDelegateMixin<T>:
- navigatorKey → GlobalKey<NavigatorState>

Navigator.pages:
- List<Page<dynamic>>; declarative route stack।
- onDidRemovePage: removed Page callback।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Router<T>: RouterDelegate ও RouteInformationParser connect করে।
- RouteInformationParser<T>: URI থেকে configuration parse করে।
- RouteInformation: platform route location।
- Page<T>: declarative route description।
- MaterialPage<T>: Material route page।
- Navigator: Page list থেকে route stack তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- _path-এ '/profile' যোগ করো।
- Unknown path-এর জন্য not-found page তৈরি করো।
- Browser Back/Forward দিয়ে route state পরীক্ষা করো।
- RouterDelegate ও Navigator imperative API compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- RouterDelegate<T>
- PopNavigatorRouterDelegateMixin<T>
- RouteInformationParser<T>
- RouteInformation
- Navigator
- Page<T>
- MaterialPage<T>

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Home থেকে Details page open করো।
2. Browser Back দিয়ে Home-এ ফেরো।
3. Profile page যোগ করো।
4. Unknown path handle করো।
================================================================================
*/