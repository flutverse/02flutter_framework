import 'package:material_ui/material_ui.dart';

void main() => runApp(const RouteLessonApp());

class RouteLessonApp extends StatelessWidget {
  const RouteLessonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const RouteHomePage(),
    );
  }
}

class RouteHomePage extends StatelessWidget {
  const RouteHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Route and RouteSettings')),
      body: Center(
        child: FilledButton(
          onPressed: () {
            final route = MaterialPageRoute<void>(
              settings: const RouteSettings(
                name: '/details',
                arguments: 'Opened from the home page',
              ),
              builder: (_) => const RouteDetailsPage(),
            );
            Navigator.of(context).push(route);
          },
          child: const Text('Open details route'),
        ),
      ),
    );
  }
}

class RouteDetailsPage extends StatelessWidget {
  const RouteDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final route = ModalRoute.of(context);
    final routeName = route?.settings.name ?? 'Unnamed route';
    final argument = route?.settings.arguments ?? 'No argument';

    return Scaffold(
      appBar: AppBar(title: const Text('Route details')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Route name: $routeName'),
            const SizedBox(height: 8),
            Text('Argument: $argument'),
            const SizedBox(height: 16),
            FilledButton.tonal(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Go back'),
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
MaterialPageRoute<void> একটি Route<void> object তৈরি করে। RouteSettings-এ name
ও arguments পাঠানো হয় এবং destination page ModalRoute.of(context) দিয়ে তা পড়ে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. Route<T> হলো Navigator-এর route stack-এর abstract base class।
2. MaterialPageRoute<T> হলো সাধারণ Material page navigation-এর concrete route।
3. RouteSettings route-এর name ও arguments বহন করে।
4. Navigator.push(route) route stack-এ route যোগ করে।
5. ModalRoute.of(context) current modal route access করে।
6. route.settings.name ও route.settings.arguments route metadata দেয়।
7. Navigator.pop() current route সরিয়ে আগের route দেখায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – ROUTE
================================================================================
Route নিজে Widget নয়; এটি Navigator stack-এর একটি abstract navigation object।
Route<T>-এর generic type T pop করার সময় ফেরত দেওয়া result-এর type নির্ধারণ করে।
MaterialPageRoute, CupertinoPageRoute ও PageRouteBuilder হলো Route-এর concrete
বা specialized implementation। RouteSettings navigation metadata বহন করে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Route<T> (abstract):
- settings: RouteSettings; route metadata।
- navigator: NavigatorState?; যে Navigator route manage করে।
- isActive: bool; route Navigator-এর সঙ্গে যুক্ত কি না।
- isCurrent: bool; route stack-এর top/current route কি না।
- isFirst: bool; route stack-এর first route কি না।
- isLast: bool; route stack-এর last route কি না।
- popped: Future<T?>; route pop result future।
- completed: Future<T?>; route transition completion-এর পরে result future।
- didPop(T? result): bool; route pop handling।
- didComplete(T? result): route completion notify করে।
- dispose(): route resources release করে।

RouteSettings:
RouteSettings({String? name, Object? arguments})
- name: route identifier/path-like name।
- arguments: route-এর সঙ্গে পাঠানো optional data।

ModalRoute.of<T>(BuildContext context) → ModalRoute<T>?
- current modal route lookup করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Navigator: route stack manage করে।
- NavigatorState: push/pop operations সরবরাহ করে।
- MaterialPageRoute<T>: Material page transition route।
- CupertinoPageRoute<T>: Cupertino-style route।
- PageRouteBuilder<T>: custom transition route।
- RouteSettings: route name ও arguments।
- ModalRoute<T>: modal route base class।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- RouteSettings.name পরিবর্তন করে route identify করুন।
- arguments-এ custom object পাঠিয়ে destination page-এ পড়ুন।
- Navigator.push<T>()-এর Future<T?> await করে pop result receive করুন।
- MaterialPageRoute ও PageRouteBuilder তুলনা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- Route<T>
- RouteSettings
- ModalRoute<T>
- PageRoute<T>
- MaterialPageRoute<T>
- CupertinoPageRoute<T>
- Navigator
- NavigatorState

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. RouteSettings.name হিসেবে '/profile' পাঠান।
2. arguments হিসেবে user ID-এর বদলে একটি sample label পাঠিয়ে দেখুন।
3. Details page থেকে result pop করে Home page-এ receive করুন।
4. Route<T> এবং MaterialPageRoute<T>-এর পার্থক্য ব্যাখ্যা করুন।
*/
