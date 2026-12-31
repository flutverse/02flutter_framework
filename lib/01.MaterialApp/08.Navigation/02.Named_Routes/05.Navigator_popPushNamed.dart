import 'package:material_ui/material_ui.dart';

void main() => runApp(const PopAndPushNamedLessonApp());

class PopAndPushNamedLessonApp extends StatelessWidget {
  const PopAndPushNamedLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        initialRoute: '/',
        routes: {
          '/': (_) => const PopAndPushHomePage(),
          '/next': (_) => const PopAndPushNextPage(),
        },
      );
}

class PopAndPushHomePage extends StatelessWidget {
  const PopAndPushHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Home')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/next'),
            child: const Text('Open next page'),
          ),
        ),
      );
}

class PopAndPushNextPage extends StatelessWidget {
  const PopAndPushNextPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Pop and push named')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.popAndPushNamed(context, '/'),
            child: const Text('Pop this page and push home route'),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
প্রথমে '/next' push হয়। তারপর popAndPushNamed current route pop করে নতুন '/'
route push করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. pushNamed('/next') next route stack-এ যোগ করে।
2. popAndPushNamed() current route pop করে।
3. একই operation-এ নতুন named route push হয়।
4. Optional result popped route-এর result হিসেবে return করা যায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – NAVIGATOR.POPANDPUSHNAMED
================================================================================
Current page সরিয়ে অন্য named page দেখাতে popAndPushNamed ব্যবহার হয়। এটি
pushReplacementNamed-এর সঙ্গে এক নয়; replacement operation-এর transition ও
route lifecycle behavior আলাদা।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Navigator.popAndPushNamed<T extends Object?, TO extends Object?>(
  BuildContext context,
  String routeName, {
  TO? result,
  Object? arguments,
}) → Future<T?>

- context: Navigator lookup।
- routeName: নতুন named route।
- result: popped route-এর result।
- arguments: নতুন route-এর arguments।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Navigator.pushNamed(): named route push।
- Navigator.pushReplacementNamed(): current route replace।
- Navigator.pop(): শুধু current route pop।
- RouteSettings: name ও arguments।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- result parameter পাঠিয়ে previous route result observe করো।
- arguments দিয়ে destination route configure করো।
- popAndPushNamed ও pushReplacementNamed compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- Navigator
- NavigatorState
- RouteSettings
- Route<T>
- MaterialApp

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. '/next' route তৈরি করো।
2. popAndPushNamed দিয়ে '/profile' open করো।
3. result ও arguments ব্যবহার করো।
4. pushReplacementNamed-এর সঙ্গে তুলনা করো।
================================================================================
*/