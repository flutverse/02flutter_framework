// File: 01.CupertinoPageRoute.dart
import 'package:cupertino_ui/cupertino_ui.dart';
void main() => runApp(const PageRouteApp());
class PageRouteApp extends StatelessWidget {
  const PageRouteApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: RouteHomePage());
}
class RouteHomePage extends StatelessWidget {
  const RouteHomePage({super.key});
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Page Route')),
    child: SafeArea(child: Center(
      child: CupertinoButton.filled(
        onPressed: () => Navigator.of(context).push(
          CupertinoPageRoute<void>(
            title: 'Details',
            settings: const RouteSettings(name: '/details'),
            builder: (context) => const RouteDetailsPage(),
          ),
        ),
        child: const Text('Open details'),
      ),
    )),
  );
}
class RouteDetailsPage extends StatelessWidget {
  const RouteDetailsPage({super.key});
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Details')),
    child: const Center(child: Text('Opened with CupertinoPageRoute')),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoPageRoute দিয়ে Home থেকে Details page-এ iOS-style route transition
সহ navigation করা হয়েছে। Back gesture বা navigation bar back button দিয়ে
আগের page-এ ফেরা যায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. Navigator.of(context).push() নতুন route stack-এ যোগ করে।
2. CupertinoPageRoute iOS-style page transition দেয়।
3. builder destination page তৈরি করে।
4. title previous route-এর back button label তৈরিতে কাজে লাগতে পারে।
5. RouteSettings.name route শনাক্ত করতে সাহায্য করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOPAGEROUTE
================================================================================
CupertinoPageRoute হলো PageRoute-এর Cupertino implementation। এটি iOS-style
transition এবং সাধারণত edge-swipe back gesture সমর্থন করে। Route একটি page
কে Navigator stack-এ উপস্থাপন করে; এটি নিজে Navigator নয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- builder: WidgetBuilder; destination page builder, required।
- title: String?; previous route-এর back button title-এর জন্য।
- settings: RouteSettings?; route metadata।
- maintainState: bool; inactive route state ধরে রাখবে কি না।
- fullscreenDialog: bool; fullscreen dialog transition behavior।
- allowSnapshotting: bool; transition snapshot behavior control।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Navigator.push(): route stack-এ route যোগ করে।
- Navigator.pop(): current route বন্ধ করে।
- RouteSettings: route name ও arguments ধারণ করে।
- PageRoute: page route abstraction।
- CupertinoPageScaffold: Cupertino page layout।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- title বাদ দিয়ে back button label পরীক্ষা করুন।
- settings.name দিয়ে route identify করুন।
- fullscreenDialog true করে transition তুলনা করুন।
- Navigator.pop(context, result) দিয়ে data ফেরত দিন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoPageRoute
- PageRoute
- Navigator
- RouteSettings
- CupertinoPageScaffold
- BuildContext
- WidgetBuilder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Third page যোগ করুন।
2. route name '/profile' করুন।
3. details page থেকে result ফেরত দিন।
4. fullscreenDialog behavior পরীক্ষা করুন।
================================================================================
*/