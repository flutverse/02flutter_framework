import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const CupertinoPageRouteLessonApp());

class CupertinoPageRouteLessonApp extends StatelessWidget {
  const CupertinoPageRouteLessonApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
        theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
        home: CupertinoRouteHomePage(),
      );
}

class CupertinoRouteHomePage extends StatelessWidget {
  const CupertinoRouteHomePage({super.key});

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(
          middle: Text('CupertinoPageRoute'),
        ),
        child: Center(
          child: CupertinoButton.filled(
            onPressed: () => Navigator.of(context).push(
              CupertinoPageRoute<void>(
                builder: (_) => const CupertinoPageScaffold(
                  navigationBar: CupertinoNavigationBar(
                    middle: Text('Second page'),
                  ),
                  child: Center(child: Text('iOS-style page transition')),
                ),
              ),
            ),
            child: const Text('Open Cupertino route'),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoApp থেকে CupertinoPageRoute push করা হয়েছে। দ্বিতীয় page-এ iOS-style
page transition এবং Cupertino navigation bar দেখা যায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoApp Cupertino theme ও navigation environment দেয়।
2. Navigator.of(context) nearest NavigatorState নেয়।
3. CupertinoPageRoute নতুন page route তৈরি করে।
4. builder destination widget তৈরি করে।
5. CupertinoPageScaffold iOS-style page structure দেয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOPAGEROUTE
================================================================================
CupertinoPageRoute iOS-style page transition ও route behavior দেয়। এটি
MaterialPageRoute-এর Cupertino counterpart। Route নিজে page widget নয়;
builder দিয়ে destination page তৈরি হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
CupertinoPageRoute<T>({
  required WidgetBuilder builder,
  RouteSettings? settings,
  bool maintainState = true,
  bool fullscreenDialog = false,
  bool allowSnapshotting = true,
  String? title,
})

- builder: destination page builder।
- settings: route name/arguments।
- maintainState: inactive অবস্থায় route state retain করবে।
- fullscreenDialog: fullscreen dialog presentation।
- allowSnapshotting: transition snapshotting allow করবে।
- title: route title metadata।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoApp: Cupertino app root।
- CupertinoPageScaffold: Cupertino page layout।
- CupertinoNavigationBar: navigation bar।
- Navigator.push(): route push।
- PageRoute<T>: page route base class।
- MaterialPageRoute<T>: Material transition counterpart।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- settings: RouteSettings(name: '/details') যোগ করো।
- maintainState false করে inactive route behavior observe করো।
- MaterialPageRoute ও CupertinoPageRoute transition compare করো।
- fullscreenDialog true করে presentation দেখো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- CupertinoPageRoute<T>
- PageRoute<T>
- Navigator
- CupertinoApp
- CupertinoPageScaffold
- CupertinoNavigationBar
- RouteSettings

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. CupertinoApp দিয়ে দুইটি page তৈরি করো।
2. CupertinoPageRoute দিয়ে navigation করো।
3. RouteSettings name যোগ করো।
4. Material ও Cupertino transition compare করো।
================================================================================
*/