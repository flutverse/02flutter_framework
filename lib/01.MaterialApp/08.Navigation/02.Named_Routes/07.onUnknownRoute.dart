import 'package:material_ui/material_ui.dart';

void main() => runApp(const OnUnknownRouteLessonApp());

class OnUnknownRouteLessonApp extends StatelessWidget {
  const OnUnknownRouteLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        initialRoute: '/',
        routes: {
          '/': (_) => const OnUnknownRouteHomePage(),
        },
        onUnknownRoute: (settings) => MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => OnUnknownRouteFallbackPage(routeName: settings.name),
        ),
      );
}

class OnUnknownRouteHomePage extends StatelessWidget {
  const OnUnknownRouteHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('onUnknownRoute')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/missing-page'),
            child: const Text('Open unknown route'),
          ),
        ),
      );
}

class OnUnknownRouteFallbackPage extends StatelessWidget {
  const OnUnknownRouteFallbackPage({super.key, required this.routeName});

  final String? routeName;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Page not found')),
        body: Center(
          child: Text('No route configured for: ${routeName ?? '(unnamed)'}'),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Unknown '/missing-page' route push করলে onUnknownRoute fallback page তৈরি করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. routes map শুধু '/' route define করেছে।
2. pushNamed('/missing-page') unresolved route request করে।
3. onUnknownRoute RouteSettings পায়।
4. settings.name দিয়ে missing route identify করা হয়।
5. MaterialPageRoute fallback page return করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – ONUNKNOWNROUTE
================================================================================
onUnknownRoute হলো named route resolution-এর fallback handler। routes map ও
onGenerateRoute কোনো route resolve করতে না পারলে এটি ব্যবহার হয়। Production
app-এ user-friendly not-found page দেখাও।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
MaterialApp.onUnknownRoute → RouteFactory?
RouteFactory:
Route<dynamic>? Function(RouteSettings settings)

- settings.name: requested route name।
- settings.arguments: route arguments।
- return: fallback Route object।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- onGenerateRoute: dynamic route resolution।
- routes: static route map।
- RouteSettings: route metadata।
- MaterialPageRoute: fallback page route।
- Navigator.pushNamed(): named route request।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- missing route log করো।
- unknown route-এর arguments safely inspect করো।
- custom 404 page তৈরি করো।
- onGenerateRoute ও onUnknownRoute resolution order পরীক্ষা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- MaterialApp
- RouteFactory
- RouteSettings
- Route<T>
- MaterialPageRoute<T>
- Navigator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Unknown route push করো।
2. RouteSettings.name fallback page-এ দেখাও।
3. Custom 404 page design করো।
4. onGenerateRoute-এর সঙ্গে fallback combine করো।
================================================================================
*/