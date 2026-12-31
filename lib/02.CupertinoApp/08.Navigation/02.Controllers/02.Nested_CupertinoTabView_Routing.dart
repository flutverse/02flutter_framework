// File: 02.Nested_CupertinoTabView_Routing.dart
import 'package:flutter/cupertino.dart';
void main() => runApp(const NestedTabsApp());
class NestedTabsApp extends StatelessWidget {
  const NestedTabsApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: const CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: NestedTabsPage());
}
class NestedTabsPage extends StatelessWidget {
  const NestedTabsPage({super.key});
  @override
  Widget build(BuildContext context) => CupertinoTabScaffold(
    tabBar: const CupertinoTabBar(items: [
      BottomNavigationBarItem(icon: Icon(CupertinoIcons.house), label: 'Home'),
      BottomNavigationBarItem(icon: Icon(CupertinoIcons.star_fill), label: 'Favorites'),
    ]),
    tabBuilder: (context, index) => CupertinoTabView(
      routes: {
        '/detail': (context) => DetailPage(tabIndex: index),
      },
      builder: (context) => CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: Text(index == 0 ? 'Home' : 'Favorites'),
        ),
        child: Center(
          child: CupertinoButton.filled(
            onPressed: () => Navigator.of(context).pushNamed('/detail'),
            child: const Text('Open detail'),
          ),
        ),
      ),
    ),
  );
}
class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.tabIndex});
  final int tabIndex;
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
    navigationBar: const CupertinoNavigationBar(middle: Text('Detail')),
    child: Center(child: Text('Detail inside tab ' + tabIndex.toString())),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoTabScaffold-এর প্রতিটি tab-এ CupertinoTabView দেওয়া হয়েছে। প্রতিটি
tab-এর নিজস্ব Navigator ও '/detail' route রয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoTabScaffold tab navigation host করে।
2. tabBuilder নির্বাচিত tab-এর content তৈরি করে।
3. CupertinoTabView প্রতিটি tab-কে আলাদা Navigator দেয়।
4. routes map named route '/detail' configure করে।
5. Navigator.pushNamed() current tab-এর Navigator-এ detail route push করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – NESTED CUPERTINOTABVIEW ROUTING
================================================================================
CupertinoTabView প্রতিটি tab-এর জন্য পৃথক navigation stack সরবরাহ করে। ফলে
একটি tab-এর detail page push করলে অন্য tab-এর stack প্রভাবিত হয় না। Tab
পরিবর্তনের পর আগের tab-এর navigation state বজায় রাখতে CupertinoTabScaffold-এর
tabBuilder-এ CupertinoTabView ব্যবহার করা একটি প্রচলিত pattern।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
CupertinoTabView:
- builder: WidgetBuilder; tab root page builder।
- routes: Map<String, WidgetBuilder>; named route map।
- onGenerateRoute: RouteFactory?; dynamic route generation।
- onUnknownRoute: RouteFactory?; unknown route handler।
- navigatorKey: GlobalKey<NavigatorState>?; nested Navigator access।
- defaultTitle: String?; default route title।
- restorationScopeId: String?; state restoration scope।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoTabScaffold: tab container।
- CupertinoTabBar: tab bar UI।
- Navigator.pushNamed(): named route push করে।
- CupertinoPageRoute: Cupertino route transition।
- GlobalKey<NavigatorState>: nested Navigator access।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- প্রতিটি tab-এ আলাদা named route যোগ করুন।
- tab পরিবর্তন করে আগের stack state পরীক্ষা করুন।
- onGenerateRoute দিয়ে dynamic route তৈরি করুন।
- navigatorKey দিয়ে tab-এর Navigator control করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoTabScaffold
- CupertinoTabView
- CupertinoTabBar
- Navigator
- CupertinoPageRoute
- RouteSettings
- GlobalKey<NavigatorState>

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Favorites tab-এ পৃথক detail route তৈরি করুন।
2. প্রতিটি tab-এ দুই স্তরের navigation যোগ করুন।
3. tab switch করে navigation stack persistence পরীক্ষা করুন।
4. unknown route-এর handler যোগ করুন।
================================================================================
*/