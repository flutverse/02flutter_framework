import 'package:material_ui/material_ui.dart';

void main() => runApp(const RouteSettingsLessonApp());

class RouteSettingsLessonApp extends StatelessWidget {
  const RouteSettingsLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: RouteSettingsHomePage(),
      );
}

class RouteSettingsHomePage extends StatelessWidget {
  const RouteSettingsHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('RouteSettings')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                settings: const RouteSettings(
                  name: '/details',
                  arguments: 'Opened from the home page',
                ),
                builder: (_) => const RouteSettingsDetailsPage(),
              ),
            ),
            child: const Text('Open details'),
          ),
        ),
      );
}

class RouteSettingsDetailsPage extends StatelessWidget {
  const RouteSettingsDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = ModalRoute.of(context)?.settings;

    return Scaffold(
      appBar: AppBar(title: const Text('Details')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Route name: ${settings?.name ?? 'Unnamed'}'),
            Text('Arguments: ${settings?.arguments ?? 'None'}'),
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
MaterialPageRoute-এর settings parameter-এ RouteSettings পাঠানো হয়। Destination
page ModalRoute.of(context)?.settings থেকে route name ও arguments পড়ে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. RouteSettings route-এর metadata object।
2. name route-এর optional identifier।
3. arguments arbitrary route data বহন করে।
4. MaterialPageRoute.settings route metadata সংরক্ষণ করে।
5. ModalRoute.of(context) current modal route access করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – ROUTESETTINGS
================================================================================
RouteSettings Widget নয়; এটি Route-এর metadata class। Named navigation,
analytics, route observers ও route arguments-এর জন্য এটি ব্যবহার হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
RouteSettings({String? name, Object? arguments})

- name → String?: route identifier।
- arguments → Object?: route-specific data।
- toString() → String: diagnostic representation।

ModalRoute.of<T>(BuildContext context) → ModalRoute<T>?
- Current nearest ModalRoute দেয়।
- settings → RouteSettings।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Route<T>: route base class।
- ModalRoute<T>: modal route implementation।
- MaterialPageRoute<T>: Material page route।
- Navigator.push(): route stack-এ route যোগ করে।
- RouteObserver<T>: route changes observe করে।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- RouteSettings.name দিয়ে analytics event tag করো।
- arguments পাঠানোর আগে type validate করো।
- NavigatorObserver দিয়ে route transitions observe করো।
- Named route ও MaterialPageRoute settings compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- RouteSettings
- Route<T>
- ModalRoute<T>
- MaterialPageRoute<T>
- Navigator
- NavigatorObserver

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. RouteSettings.name '/profile' করো।
2. arguments-এ একটি data object পাঠাও।
3. ModalRoute.of(context) দিয়ে name ও arguments পড়ো।
4. NavigatorObserver দিয়ে route tracking করো।
================================================================================
*/