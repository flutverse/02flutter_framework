import 'package:material_ui/material_ui.dart';

void main() => runApp(const OnGenerateRouteLessonApp());

class OnGenerateRouteLessonApp extends StatelessWidget {
  const OnGenerateRouteLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        initialRoute: '/',
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/':
              return MaterialPageRoute<void>(
                settings: settings,
                builder: (_) => const OnGenerateRouteHomePage(),
              );
            case '/details':
              final message = settings.arguments as String? ?? 'Generated details page';
              return MaterialPageRoute<void>(
                settings: settings,
                builder: (_) => OnGenerateRouteDetailsPage(message: message),
              );
            default:
              return null;
          }
        },
      );
}

class OnGenerateRouteHomePage extends StatelessWidget {
  const OnGenerateRouteHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('onGenerateRoute')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamed(
              context,
              '/details',
              arguments: 'Route generated with arguments',
            ),
            child: const Text('Generate details route'),
          ),
        ),
      );
}

class OnGenerateRouteDetailsPage extends StatelessWidget {
  const OnGenerateRouteDetailsPage({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Generated details')),
        body: Center(child: Text(message)),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
MaterialApp.onGenerateRoute route name ও arguments দেখে route object তৈরি করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. RouteSettings.name requested route name দেয়।
2. switch দিয়ে route name match করা হয়।
3. settings.arguments destination data বহন করে।
4. MaterialPageRoute destination page তৈরি করে।
5. Unknown name হলে null return হয়; onUnknownRoute থাকলে সেটি fallback হতে পারে।

================================================================================
🇧🇩 3. LEARNING TOPIC – ONGENERATEROUTE
================================================================================
Dynamic route generation-এর জন্য onGenerateRoute ব্যবহার হয়। Static routes map
এর চেয়ে flexible; arguments, route validation ও centralized route creation করা যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
RouteFactory:
Route<dynamic>? Function(RouteSettings settings)

MaterialApp.onGenerateRoute → RouteFactory?
- settings: requested route metadata।
- return: matching Route; না থাকলে null।

RouteSettings:
- name → String?
- arguments → Object?

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- MaterialPageRoute<T>: page route।
- RouteSettings: route name/arguments।
- Navigator.pushNamed(): route generation trigger করে।
- onUnknownRoute: unresolved route fallback।
- routes: static route map।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- arguments type validate করো; unsafe cast এড়াও।
- route names constants হিসেবে রাখো।
- authentication guard দিয়ে protected route handle করো।
- unknown route-এর জন্য onUnknownRoute configure করো।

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
1. '/profile' route generate করো।
2. arguments দিয়ে user ID পাঠাও।
3. invalid route-এ null return করো।
4. onUnknownRoute fallback যোগ করো।
================================================================================
*/