import 'package:material_ui/material_ui.dart';

void main() => runApp(const InitialRouteLessonApp());

class InitialRouteLessonApp extends StatelessWidget {
  const InitialRouteLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        initialRoute: '/dashboard',
        routes: {
          '/': (_) => const InitialRouteHomePage(),
          '/dashboard': (_) => const InitialRouteDashboardPage(),
        },
      );
}

class InitialRouteHomePage extends StatelessWidget {
  const InitialRouteHomePage({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(
        body: Center(child: Text('Root route')),
      );
}

class InitialRouteDashboardPage extends StatelessWidget {
  const InitialRouteDashboardPage({super.key});

  @override
  Widget build(BuildContext context) =>  Scaffold(
        appBar: AppBar(title: Text('Initial route')),
        body: Center(child: Text('App starts at /dashboard')),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
MaterialApp.initialRoute '/dashboard' হওয়ায় app launch-এর সময় dashboard route
open হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. initialRoute startup route name define করে।
2. routes map route builder provide করে।
3. '/' root route হিসেবে define করা হয়েছে।
4. '/dashboard' startup route।
5. initialRoute navigation stack তৈরি হওয়ার সময় ব্যবহৃত হয়; nested slash path intermediate route-ও তৈরি করতে পারে।

================================================================================
🇧🇩 3. LEARNING TOPIC – INITIALROUTE
================================================================================
initialRoute app-এর প্রথম navigation location নির্ধারণ করে। এটি Navigator.push()
এর বিকল্প নয়; startup-এর সময় initial route stack তৈরির configuration।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
MaterialApp.initialRoute → String?
- Default PlatformDispatcher.defaultRouteName; সাধারণত '/'; platform launch route এটি override করতে পারে।
- Slash দিয়ে শুরু nested path (যেমন '/a/b') হলে default generator '/', '/a', '/a/b' route stack তৈরি করার চেষ্টা করে।
- Intermediate route missing হলে skip হতে পারে; final route missing হলে initialRoute ignore হয়ে '/' fallback হয়।
- initialRoute শুধু Navigator প্রথম তৈরি হওয়ার সময় ব্যবহৃত হয়; পরে বদলালে active stack update হয় না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- MaterialApp.routes: named route builders।
- Navigator.defaultRouteName: default '/' route name।
- RouteSettings: route metadata।
- onGenerateInitialRoutes: initial route stack customize করে।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- '/catalog/item' initial route দিয়ে intermediate route generation বোঝো।
- Authentication state অনুযায়ী startup route select করো।
- Deep link থেকে initial route আসে কি না পরীক্ষা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- MaterialApp
- Navigator
- RouteSettings
- Route
- NavigatorState

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Initial route '/profile' করো।
2. '/' ও '/dashboard' route map-এ রাখো।
3. initialRoute ও home property compare করো।
4. Nested path initial route behavior পরীক্ষা করো।
================================================================================
*/