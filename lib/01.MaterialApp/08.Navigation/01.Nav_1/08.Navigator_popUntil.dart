import 'package:material_ui/material_ui.dart';

void main() => runApp(const PopUntilLessonApp());

class PopUntilLessonApp extends StatelessWidget {
  const PopUntilLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (_) => const PopUntilHomePage(),
          '/first': (_) => const PopUntilFirstPage(),
          '/second': (_) => const PopUntilSecondPage(),
        },
      );
}

class PopUntilHomePage extends StatelessWidget {
  const PopUntilHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('PopUntil Home')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/first'),
            child: const Text('Open first page'),
          ),
        ),
      );
}

class PopUntilFirstPage extends StatelessWidget {
  const PopUntilFirstPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('First page')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/second'),
            child: const Text('Open second page'),
          ),
        ),
      );
}

class PopUntilSecondPage extends StatelessWidget {
  const PopUntilSecondPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Second page')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.popUntil(
              context,
              ModalRoute.withName('/'),
            ),
            child: const Text('Return to home'),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Home → First → Second route stack তৈরি হয়। Second page থেকে popUntil('/') করলে
First ও Second route pop হয়ে Home route current হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. pushNamed() named route stack-এ যোগ করে।
2. popUntil() predicate check করে route pop করে।
3. ModalRoute.withName('/') root route match করে।
4. Matching route pop হয় না; সেটি current থাকে।

================================================================================
🇧🇩 3. LEARNING TOPIC – NAVIGATOR.POPUNTIL
================================================================================
একাধিক page একসঙ্গে পেছনে সরিয়ে নির্দিষ্ট route-এ ফেরার জন্য popUntil ব্যবহার হয়।
এটি pop() থেকে আলাদা; pop() শুধু top route সরায়, popUntil predicate match না হওয়া
পর্যন্ত pop করে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Navigator.popUntil(
  BuildContext context,
  RoutePredicate predicate,
) → void

- context: Navigator lookup context।
- predicate: যে route-এ পৌঁছালে popping থামবে।
- ModalRoute.withName(String name) → RoutePredicate।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Navigator.pop(): একটি route pop করে।
- Navigator.canPop(): pop সম্ভব কি না check করে।
- Navigator.pushNamed(): named route push করে।
- Route.isFirst: প্রথম route check।
- RouteSettings.name: route name।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- isFirst predicate দিয়ে root route-এ ফেরো।
- withName('/dashboard') দিয়ে dashboard-এ ফেরো।
- Nested Navigator-এ সঠিক Navigator context ব্যবহার করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- Navigator
- RoutePredicate
- ModalRoute
- RouteSettings
- Route<T>
- MaterialApp

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. তিনটি named route push করো।
2. popUntil দিয়ে প্রথম route-এ ফেরো।
3. নির্দিষ্ট named route পর্যন্ত pop করো।
4. pop() ও popUntil() compare করো।
================================================================================
*/