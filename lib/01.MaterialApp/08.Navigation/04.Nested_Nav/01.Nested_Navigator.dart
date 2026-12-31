import 'package:material_ui/material_ui.dart';

void main() => runApp(const NestedNavigatorLessonApp());

class NestedNavigatorLessonApp extends StatelessWidget {
  const NestedNavigatorLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: NestedNavigatorHostPage(),
      );
}

class NestedNavigatorHostPage extends StatefulWidget {
  const NestedNavigatorHostPage({super.key});

  @override
  State<NestedNavigatorHostPage> createState() =>
      _NestedNavigatorHostPageState();
}

class _NestedNavigatorHostPageState extends State<NestedNavigatorHostPage> {
  final GlobalKey<NavigatorState> _nestedNavigatorKey =
      GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nested Navigator')),
      body: Column(
        children: [
          Expanded(
            child: Navigator(
              key: _nestedNavigatorKey,
              initialRoute: '/nested-home',
              onGenerateRoute: (settings) {
                switch (settings.name) {
                  case '/nested-home':
                    return MaterialPageRoute<void>(
                      builder: (_) => NestedHomePage(
                        navigatorKey: _nestedNavigatorKey,
                      ),
                      settings: settings,
                    );
                  case '/nested-details':
                    return MaterialPageRoute<void>(
                      builder: (_) => NestedDetailsPage(
                        navigatorKey: _nestedNavigatorKey,
                      ),
                      settings: settings,
                    );
                  default:
                    return MaterialPageRoute<void>(
                      builder: (_) => const Scaffold(
                        body: Center(child: Text('Nested route not found')),
                      ),
                      settings: settings,
                    );
                }
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const RootLevelPage(),
                ),
              ),
              child: const Text('Open root-level page'),
            ),
          ),
        ],
      ),
    );
  }
}

class NestedHomePage extends StatelessWidget {
  const NestedHomePage({super.key, required this.navigatorKey});

  final GlobalKey<NavigatorState> navigatorKey;

  @override
  Widget build(BuildContext context) => Center(
        child: ElevatedButton(
          onPressed: () => navigatorKey.currentState?.pushNamed('/nested-details'),
          child: const Text('Open nested details'),
        ),
      );
}

class NestedDetailsPage extends StatelessWidget {
  const NestedDetailsPage({super.key, required this.navigatorKey});

  final GlobalKey<NavigatorState> navigatorKey;

  @override
  Widget build(BuildContext context) => Center(
        child: ElevatedButton(
          onPressed: () => navigatorKey.currentState?.pop(),
          child: const Text('Pop nested route'),
        ),
      );
}

class RootLevelPage extends StatelessWidget {
  const RootLevelPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Root Navigator')),
        body: const Center(child: Text('This page belongs to the root Navigator.')),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
App-এর root Navigator-এর ভিতরে আরেকটি Navigator তৈরি করা হয়েছে। Nested page
নিজস্ব route push/pop করে; host page থেকে root-level page push করা যায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. MaterialApp root Navigator তৈরি করে।
2. body-এর Navigator হলো nested Navigator।
3. GlobalKey<NavigatorState> nested stack access করে।
4. nestedNavigatorKey.currentState?.pushNamed() nested route push করে।
5. Navigator.of(context) host context থেকে root Navigator access করে।
6. দুটি Navigator-এর stack আলাদা থাকে।

================================================================================
🇧🇩 3. LEARNING TOPIC – NESTED NAVIGATOR
================================================================================
Nested Navigator হলো একটি Navigator-এর subtree-তে আরেকটি Navigator। Tab,
checkout, onboarding বা multi-step flow-এর নিজস্ব route history রাখতে এটি
ব্যবহার করা যায়। সঠিক BuildContext বা navigatorKey নির্বাচন করা জরুরি।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Navigator({
  Key? key,
  String? initialRoute,
  RouteFactory? onGenerateRoute,
  RouteFactory? onUnknownRoute,
  ...
})

GlobalKey<NavigatorState>:
- currentState → NavigatorState?
- currentContext → BuildContext?

NavigatorState:
- push(Route<T>) → Future<T?>
- pushNamed(String, {Object? arguments}) → Future<T?>
- pop([result]) → void
- maybePop([result]) → Future<bool>

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- MaterialApp: root Navigator owner।
- Navigator.of(context): nearest Navigator।
- Navigator.maybeOf(context): optional nearest Navigator।
- RouteSettings: route name/arguments।
- MaterialPageRoute: nested page route।
- ShellRoute: shell UI সহ nested Navigator।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- Nested Navigator-এর initialRoute পরিবর্তন করো।
- rootNavigator: true দিয়ে dialog root Navigator-এ দেখাও।
- Nested Navigator-এর observer configure করো।
- Tab-এর জন্য আলাদা Navigator key ব্যবহার করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- Navigator
- NavigatorState
- GlobalKey<NavigatorState>
- Route<T>
- RouteSettings
- MaterialPageRoute<T>
- NavigatorObserver

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Nested stack-এ আরও একটি route যোগ করো।
2. Nested route pop করে host page-এ থাকো।
3. Root-level page push করো।
4. Root ও nested Navigator-এর current route compare করো।
================================================================================
*/