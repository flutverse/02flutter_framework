import 'package:flutter/material.dart';

void main() => runApp(const MaterialPageRouteLessonApp());

class MaterialPageRouteLessonApp extends StatelessWidget {
  const MaterialPageRouteLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const MaterialPageRouteHomePage(),
      );
}

class MaterialPageRouteHomePage extends StatefulWidget {
  const MaterialPageRouteHomePage({super.key});

  @override
  State<MaterialPageRouteHomePage> createState() =>
      _MaterialPageRouteHomePageState();
}

class _MaterialPageRouteHomePageState extends State<MaterialPageRouteHomePage> {
  String _result = 'No result yet';

  Future<void> _openPage() async {
    final result = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(
        settings: const RouteSettings(name: '/material-details'),
        builder: (_) => const MaterialPageRouteDetailsPage(),
      ),
    );

    if (!mounted || result == null) return;
    setState(() => _result = result);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('MaterialPageRoute')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                onPressed: _openPage,
                child: const Text('Push Material page'),
              ),
              const SizedBox(height: 12),
              Text('Returned result: $_result'),
            ],
          ),
        ),
      );
}

class MaterialPageRouteDetailsPage extends StatelessWidget {
  const MaterialPageRouteDetailsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Material details')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.of(context).pop('Completed'),
            child: const Text('Return result'),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
MaterialPageRoute দিয়ে Details page push হয়। Details page pop করার সময় String
result return করে, Home page সেই result receive করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. MaterialPageRoute destination page ও Material transition define করে।
2. settings route name/arguments রাখে।
3. Navigator.push<String>() result Future দেয়।
4. Navigator.pop('Completed') result return করে।
5. mounted check async gap-এর পরে State safety নিশ্চিত করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – MATERIALPAGEROUTE
================================================================================
MaterialPageRoute হলো Material Design page transition route। এটি page widget
builder, route settings, state retention ও fullscreen dialog configuration
support করে। সাধারণ Material app navigation-এ এটি ব্যবহার হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
MaterialPageRoute<T>({
  required WidgetBuilder builder,
  RouteSettings? settings,
  bool maintainState = true,
  bool fullscreenDialog = false,
  bool allowSnapshotting = true,
  bool? barrierDismissible,
})

- builder: destination page builder।
- settings: route metadata।
- maintainState: inactive route state retain করবে কি না।
- fullscreenDialog: fullscreen dialog presentation।
- allowSnapshotting: transition snapshotting allow করবে কি না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- PageRoute<T>: page route base class।
- RouteSettings: route name ও arguments।
- Navigator.push<T>(): page push।
- Navigator.pop<T>(): result সহ route pop।
- CupertinoPageRoute<T>: Cupertino transition counterpart।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- maintainState false করে route state behavior পরীক্ষা করো।
- fullscreenDialog true করে presentation দেখো।
- pushReplacement ও push compare করো।
- RouteSettings.name ModalRoute থেকে read করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- MaterialPageRoute<T>
- PageRoute<T>
- Route<T>
- RouteSettings
- Navigator
- ModalRoute<T>

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Details route push করো।
2. Pop-এর সময় String result পাঠাও।
3. Home page-এ result দেখাও।
4. RouteSettings.name inspect করো।
================================================================================
*/