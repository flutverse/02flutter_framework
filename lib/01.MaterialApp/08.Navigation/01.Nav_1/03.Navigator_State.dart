import 'package:material_ui/material_ui.dart';

void main() => runApp(const NavigatorStateLessonApp());

class NavigatorStateLessonApp extends StatefulWidget {
  const NavigatorStateLessonApp({super.key});

  @override
  State<NavigatorStateLessonApp> createState() => _NavigatorStateLessonAppState();
}

class _NavigatorStateLessonAppState extends State<NavigatorStateLessonApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      navigatorKey: _navigatorKey,
      home: NavigatorStateHomePage(navigatorKey: _navigatorKey),
    );
  }
}

class NavigatorStateHomePage extends StatelessWidget {
  const NavigatorStateHomePage({super.key, required this.navigatorKey});

  final GlobalKey<NavigatorState> navigatorKey;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('NavigatorState')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => navigatorKey.currentState?.push(
              MaterialPageRoute<void>(
                builder: (_) => NavigatorStateDetailsPage(
                  navigatorKey: navigatorKey,
                ),
              ),
            ),
            child: const Text('Push with NavigatorState'),
          ),
        ),
      );
}

class NavigatorStateDetailsPage extends StatelessWidget {
  const NavigatorStateDetailsPage({super.key, required this.navigatorKey});

  final GlobalKey<NavigatorState> navigatorKey;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Details')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => navigatorKey.currentState?.pop(),
            child: const Text('Pop with NavigatorState'),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
GlobalKey<NavigatorState> দিয়ে MaterialApp-এর NavigatorState access করে push ও
pop করা হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. GlobalKey<NavigatorState> NavigatorState reference দেয়।
2. MaterialApp.navigatorKey key-টি Navigator-এর সঙ্গে যুক্ত করে।
3. currentState NavigatorState instance দেয়; attach না থাকলে null।
4. push() নতুন Route stack-এ যোগ করে।
5. pop() current Route সরিয়ে দেয়।
6. Nullable access (?) নিরাপদভাবে state unavailable হলে call এড়ায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – NAVIGATORSTATE
================================================================================
NavigatorState হলো Navigator widget-এর mutable state/controller। এটি route
stack-এর imperative operations চালায়। সাধারণ widget-এর মধ্যে Navigator.of(context)
সবচেয়ে সহজ; context-এর বাইরে navigation দরকার হলে navigatorKey কাজে লাগে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- currentState → NavigatorState?
- push<T extends Object?>(Route<T> route) → Future<T?>
- pop<T extends Object?>([T? result]) → void
- maybePop<T extends Object?>([T? result]) → Future<bool>
- canPop() → bool
- pushReplacement<T extends Object?, TO extends Object?>(Route<T> newRoute, {TO? result})
- pushAndRemoveUntil<T extends Object?>(Route<T> newRoute, RoutePredicate predicate)

GlobalKey<NavigatorState>:
- currentState: associated State access।
- currentContext: associated BuildContext access।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Navigator: route stack widget।
- GlobalKey: widget State access।
- MaterialApp.navigatorKey: root Navigator key।
- Route<T>: navigation route base।
- MaterialPageRoute<T>: Material page route।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- navigatorKey.currentState?.canPop() পরীক্ষা করো।
- Route result Future await করো।
- Nested Navigator-এর জন্য আলাদা GlobalKey ব্যবহার করো।
- অপ্রয়োজনে global key ব্যবহার কোরো না; local context-এ Navigator.of(context) যথেষ্ট।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- NavigatorState
- Navigator
- GlobalKey<T>
- Route<T>
- MaterialPageRoute<T>
- MaterialApp

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. navigatorKey দিয়ে route push করো।
2. NavigatorState.pop() দিয়ে route close করো।
3. canPop() দিয়ে back button conditionally enable করো।
4. Nested Navigator-এর জন্য পৃথক key তৈরি করো।
================================================================================
*/