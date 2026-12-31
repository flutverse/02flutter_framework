import 'package:material_ui/material_ui.dart';

void main() => runApp(const NavigatorLessonApp());

class NavigatorLessonApp extends StatelessWidget {
  const NavigatorLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: Navigator(
          initialRoute: '/',
          onGenerateRoute: (settings) {
            switch (settings.name) {
              case '/':
                return MaterialPageRoute<void>(
                  settings: settings,
                  builder: (_) => const NavigatorHomePage(),
                );
              case '/details':
                return MaterialPageRoute<String>(
                  settings: settings,
                  builder: (_) => const NavigatorDetailsPage(),
                );
              default:
                return MaterialPageRoute<void>(
                  settings: settings,
                  builder: (_) => const Scaffold(
                    body: Center(child: Text('Unknown route')),
                  ),
                );
            }
          },
        ),
      );
}

class NavigatorHomePage extends StatefulWidget {
  const NavigatorHomePage({super.key});

  @override
  State<NavigatorHomePage> createState() => _NavigatorHomePageState();
}

class _NavigatorHomePageState extends State<NavigatorHomePage> {
  String _result = 'No result returned';

  Future<void> _openDetails() async {
    final result = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(
        settings: const RouteSettings(name: '/details'),
        builder: (_) => const NavigatorDetailsPage(),
      ),
    );

    if (!mounted || result == null) return;
    setState(() => _result = result);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Navigator Home')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_result),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _openDetails,
                child: const Text('Push details route'),
              ),
            ],
          ),
        ),
      );
}

class NavigatorDetailsPage extends StatelessWidget {
  const NavigatorDetailsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Details Route')),
        body: Center(
          child: FilledButton(
            onPressed: () => Navigator.of(context).pop('Details completed'),
            child: const Text('Pop and return result'),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Navigator একটি route stack পরিচালনা করে। এই example-এ onGenerateRoute দিয়ে
home ও details route তৈরি করা হয়েছে। Details route থেকে pop করার সময় String
result ফেরত পাঠানো হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. MaterialApp-এর home-এ explicit Navigator widget তৈরি করা হয়েছে।
2. initialRoute '/' দিয়ে প্রথম route নির্ধারণ করা হয়েছে।
3. onGenerateRoute RouteSettings.name দেখে Route তৈরি করে।
4. Navigator.of(context) nearest NavigatorState দেয়।
5. push<String>() নতুন route stack-এর উপরে যোগ করে এবং Future<String?> দেয়।
6. pop('Details completed') current route সরিয়ে result ফেরত পাঠায়।
7. mounted check asynchronous navigation result-এর পরে State নিরাপদ রাখে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – NAVIGATOR
================================================================================
Navigator হলো StatefulWidget, যা Route-এর stack এবং navigation history পরিচালনা
করে। নতুন page দেখাতে push, আগের page-এ ফিরতে pop এবং route replace/remove করতে
Navigator-এর অন্যান্য API ব্যবহার করা হয়। MaterialApp সাধারণত root Navigator
নিজে তৈরি করে; nested navigation flow-এর জন্য আলাদা Navigator ব্যবহার করা যায়।

Navigator-এর দুটি navigation model:
- Imperative: push/pop/pushNamed-এর মাধ্যমে Route stack পরিবর্তন।
- Declarative: pages list পরিবর্তনের মাধ্যমে route stack configure করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Navigator constructor:
Navigator({
  Key? key,
  List<Page<dynamic>> pages = const <Page<dynamic>>[],
  PopPageCallback? onPopPage, // deprecated; use onDidRemovePage
  String? initialRoute,
  RouteListFactory onGenerateInitialRoutes =
      Navigator.defaultGenerateInitialRoutes,
  RouteFactory? onGenerateRoute,
  RouteFactory? onUnknownRoute,
  TransitionDelegate transitionDelegate =
      const DefaultTransitionDelegate<dynamic>(),
  bool reportsRouteUpdateToEngine = false,
  Clip clipBehavior = Clip.hardEdge,
  List<NavigatorObserver> observers = const <NavigatorObserver>[],
  bool requestFocus = true,
  String? restorationScopeId,
  TraversalEdgeBehavior routeTraversalEdgeBehavior =
      kDefaultRouteTraversalEdgeBehavior,
  TraversalEdgeBehavior routeDirectionalTraversalEdgeBehavior =
      kDefaultRouteDirectionalTraversalEdgeBehavior,
  DidRemovePageCallback? onDidRemovePage,
})

Important constructor parameters:
- pages: List<Page<dynamic>>; declarative route configuration।
- initialRoute: String?; initial named route।
- onGenerateInitialRoutes: RouteListFactory; initial route stack তৈরি করে।
- onGenerateRoute: RouteFactory?; named route-এর Route তৈরি করে।
- onUnknownRoute: RouteFactory?; unknown route fallback।
- observers: List<NavigatorObserver>; navigation event observe করে।
- transitionDelegate: TransitionDelegate; page-based route transition resolve করে।
- restorationScopeId: String?; route history restoration enable করে।
- onDidRemovePage: DidRemovePageCallback?; page-based route remove হলে callback।
- onPopPage: PopPageCallback?; deprecated legacy page callback।

Static lookup/navigation methods:
1. Navigator.of(BuildContext context, {bool rootNavigator = false})
   → NavigatorState
   - Nearest অথবা root NavigatorState দেয়।

2. Navigator.maybeOf(BuildContext context, {bool rootNavigator = false})
   → NavigatorState?
   - Navigator না থাকলে null দেয়।

3. Navigator.canPop(BuildContext context) → bool
   - Current Navigator route pop করতে পারে কি না জানায়।

4. Navigator.push<T>(BuildContext context, Route<T> route)
   → Future<T?>
   - নতুন Route push করে।

5. Navigator.pop<T extends Object?>(BuildContext context, [T? result])
   → void
   - Current Route pop করে এবং optional result ফেরত দেয়।

6. Navigator.maybePop<T extends Object?>(BuildContext context, [T? result])
   → Future<bool>
   - Route-এর pop disposition বিবেচনা করে pop attempt করে।

7. Navigator.pushReplacement<T, TO>(BuildContext context, Route<T> newRoute,
   {TO? result}) → Future<T?>
   - Current route replace করে।

8. Navigator.pushAndRemoveUntil<T>(BuildContext context, Route<T> newRoute,
   RoutePredicate predicate) → Future<T?>
   - নতুন route push করে predicate false হওয়া পর্যন্ত আগের route remove করে।

9. Navigator.popUntil(BuildContext context, RoutePredicate predicate) → void
   - Predicate true হওয়া পর্যন্ত route pop করে।

10. Navigator.pushNamed<T>(BuildContext context, String routeName,
    {Object? arguments}) → Future<T?>
    - Named route push করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- NavigatorState: Navigator widget-এর mutable state এবং instance navigation API।
- Route<T>: Navigator stack-এর একটি navigation entry।
- Page<T>: declarative navigation-এ Route configuration।
- RouteSettings: route name ও arguments বহন করে।
- RouteFactory: RouteSettings থেকে Route তৈরি করার callback type।
- RoutePredicate: route remove/pop condition callback।
- MaterialPageRoute<T>: Material page transition-সহ route।
- NavigatorObserver: push/pop/replace event observe করে।
- TransitionDelegate<T>: declarative route transition resolve করে।
- PopScope<T>: route pop allow/block ও result observe করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- NavigatorObserver দিয়ে didPush/didPop event log করুন।
- pushReplacement দিয়ে current route replace করুন।
- pushAndRemoveUntil দিয়ে login-এর পরে back stack clear করুন।
- RouteSettings.arguments দিয়ে route data পাঠান।
- nested Navigator দিয়ে tab-এর নিজস্ব navigation history তৈরি করুন।
- pages API ব্যবহার করলে onDidRemovePage callback-এ pages list update করুন।
- restorationScopeId দিয়ে state restoration configure করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- Navigator
- NavigatorState
- Route<T>
- Page<T>
- RouteSettings
- MaterialPageRoute<T>
- NavigatorObserver
- TransitionDelegate<T>
- PopScope<T>
- Router<T>

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. তিনটি page তৈরি করে push/pop navigation করুন।
2. Route থেকে String result ফেরত পাঠান।
3. NavigatorObserver দিয়ে navigation event observe করুন।
4. pushReplacement ও pushAndRemoveUntil-এর পার্থক্য পরীক্ষা করুন।
5. একটি nested Navigator তৈরি করে আলাদা route history রাখুন।
6. Named route ও imperative route navigation তুলনা করুন।
================================================================================
*/
