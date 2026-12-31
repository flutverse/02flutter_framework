import 'package:material_ui/material_ui.dart';

void main() => runApp(const PushNamedLessonApp());

class PushNamedLessonApp extends StatelessWidget {
  const PushNamedLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        initialRoute: '/',
        routes: {
          '/': (_) => const PushNamedHomePage(),
          '/details': (_) => const PushNamedDetailsPage(),
        },
      );
}

class PushNamedHomePage extends StatelessWidget {
  const PushNamedHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Navigator.pushNamed')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/details'),
            child: const Text('Push named route'),
          ),
        ),
      );
}

class PushNamedDetailsPage extends StatelessWidget {
  const PushNamedDetailsPage({super.key});

  @override
  Widget build(BuildContext context) =>  Scaffold(
        appBar: AppBar(title: Text('Details')),
        body: Center(child: Text('Opened with pushNamed')),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Navigator.pushNamed(context, '/details') routes map-এর details builder চালিয়ে
নতুন route push করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. context থেকে nearest Navigator পাওয়া যায়।
2. '/details' route name হিসেবে pass হয়।
3. Named route current route-এর উপরে push হয়।
4. Back করলে আগের route ফিরে আসে।

================================================================================
🇧🇩 3. LEARNING TOPIC – NAVIGATOR.PUSHNAMED
================================================================================
Named route push করে route name দিয়ে destination identify করা হয়। এটি
Navigator.push(MaterialPageRoute(...))-এর বিকল্প route lookup mechanism।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Navigator.pushNamed<T extends Object?>(
  BuildContext context,
  String routeName, {
  Object? arguments,
}) → Future<T?>

- context: Navigator lookup।
- routeName: target named route।
- arguments: optional route data।
- return: pushed route pop হলে result Future complete হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Navigator.pop(): current route pop।
- Navigator.popAndPushNamed(): current route pop করে named route push।
- Navigator.pushReplacementNamed(): current route replace।
- ModalRoute.of(context): current route access।
- RouteSettings.arguments: route arguments read।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- arguments দিয়ে object পাঠাও।
- destination page-এ ModalRoute.of(context)?.settings.arguments পড়ো।
- Unknown route handling configure করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- Navigator
- NavigatorState
- RouteSettings
- ModalRoute
- MaterialApp
- WidgetBuilder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. '/profile' named route তৈরি করো।
2. pushNamed দিয়ে arguments পাঠাও।
3. destination page-এ arguments read করো।
4. pushNamed ও push compare করো।
================================================================================
*/