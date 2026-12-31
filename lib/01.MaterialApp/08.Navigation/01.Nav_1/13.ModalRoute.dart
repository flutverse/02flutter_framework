import 'package:material_ui/material_ui.dart';

void main() => runApp(const ModalRouteLessonApp());

class ModalRouteLessonApp extends StatelessWidget {
  const ModalRouteLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const ModalRouteHomePage(),
      );
}

class ModalRouteHomePage extends StatelessWidget {
  const ModalRouteHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('ModalRoute')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                settings: const RouteSettings(name: '/modal-details'),
                builder: (_) => const ModalRouteDetailsPage(),
              ),
            ),
            child: const Text('Open route details'),
          ),
        ),
      );
}

class ModalRouteDetailsPage extends StatelessWidget {
  const ModalRouteDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final route = ModalRoute.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Current ModalRoute')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Name: ${route?.settings.name ?? 'Unnamed'}'),
            Text('Current: ${route?.isCurrent ?? false}'),
            Text('First: ${route?.isFirst ?? false}'),
            Text('Can pop: ${route?.canPop ?? false}'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Pop route'),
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
Details page-এ ModalRoute.of(context) দিয়ে current route access করে name,
isCurrent, isFirst ও canPop state দেখানো হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. ModalRoute.of(context) nearest ModalRoute দেয়।
2. settings route metadata।
3. isCurrent current visible route কি না।
4. isFirst Navigator stack-এর first route কি না।
5. canPop route stack pop করা সম্ভব কি না।
6. Navigator.pop() current route close করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – MODALROUTE
================================================================================
ModalRoute হলো route base class যা modal barrier, transitions, focus scope,
semantics ও route lifecycle behavior দেয়। MaterialPageRoute, DialogRoute ও
PopupRoute-এর মতো route type ModalRoute hierarchy-এর অংশ।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
ModalRoute.of<T>(BuildContext context) → ModalRoute<T>?

Important properties:
- settings → RouteSettings
- isCurrent → bool
- isFirst → bool
- canPop → bool
- barrierDismissible → bool
- barrierColor → Color?
- animation → Animation<double>?
- secondaryAnimation → Animation<double>?
- isActive → bool

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Route<T>: route base।
- PageRoute<T>: page route।
- PopupRoute<T>: popup modal route।
- DialogRoute<T>: dialog route।
- RouteSettings: route metadata।
- Navigator: route stack manager।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- ModalRoute.of(context)?.settings.arguments read করো।
- isCurrent ও isActive compare করো।
- barrierDismissible dialog behavior observe করো।
- RouteObserver দিয়ে route lifecycle listen করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- ModalRoute<T>
- Route<T>
- PageRoute<T>
- PopupRoute<T>
- DialogRoute<T>
- RouteSettings
- Navigator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. RouteSettings.name inspect করো।
2. isCurrent ও isFirst display করো।
3. ModalRoute arguments read করো।
4. DialogRoute ও PopupRoute-এর সঙ্গে compare করো।
================================================================================
*/