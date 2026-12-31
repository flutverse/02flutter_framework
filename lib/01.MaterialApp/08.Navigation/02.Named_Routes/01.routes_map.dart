import 'package:material_ui/material_ui.dart';

void main() => runApp(const RoutesMapLessonApp());

class RoutesMapLessonApp extends StatelessWidget {
  const RoutesMapLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        initialRoute: '/',
        routes: {
          '/': (_) => const RoutesMapHomePage(),
          '/details': (_) => const RoutesMapDetailsPage(),
        },
      );
}

class RoutesMapHomePage extends StatelessWidget {
  const RoutesMapHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Named routes map')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/details'),
            child: const Text('Open details'),
          ),
        ),
      );
}

class RoutesMapDetailsPage extends StatelessWidget {
  const RoutesMapDetailsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Details')),
        body: const Center(child: Text('Created from MaterialApp.routes')),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
MaterialApp.routes map-এ '/' ও '/details' named route define করা হয়েছে।
Button pushNamed('/details') দিয়ে details page খোলে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. routes হলো route name থেকে WidgetBuilder-এর map।
2. initialRoute initial route নির্ধারণ করে।
3. Navigator.pushNamed() named route push করে।
4. route builder destination widget তৈরি করে।
5. routes map ছোট static route table-এর জন্য সুবিধাজনক।

================================================================================
🇧🇩 3. LEARNING TOPIC – MATERIALAPP.ROUTES
================================================================================
Named route string identifier দিয়ে navigation করতে দেয়। Route map centralize
করে, তবে বড় app-এ arguments, deep links ও complex routing-এর জন্য onGenerateRoute
বা Router/go_router বিবেচনা করো।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
MaterialApp({
  Map<String, WidgetBuilder> routes = const <String, WidgetBuilder>{},
  String? initialRoute,
  ...
})

- routes: named route builders।
- initialRoute: startup route।
- Navigator.pushNamed<T>(BuildContext context, String routeName, {Object? arguments})
- Navigator.popAndPushNamed<T, TO>(BuildContext context, String routeName, {TO? result, Object? arguments})

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- RouteSettings: route name ও arguments।
- onGenerateRoute: dynamic route generation।
- onUnknownRoute: unknown route fallback।
- NavigatorState: route stack operations।
- MaterialPageRoute: page transition route।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- route builder-এ constructor arguments pass করো।
- route names constant file-এ রাখো।
- routes map ও onGenerateRoute compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- MaterialApp
- Navigator
- RouteSettings
- WidgetBuilder
- MaterialPageRoute
- NavigatorState

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. '/profile' route যোগ করো।
2. Named route arguments pass করো।
3. একই route Navigator.pop() দিয়ে close করো।
4. routes map ও onGenerateRoute compare করো।
================================================================================
*/