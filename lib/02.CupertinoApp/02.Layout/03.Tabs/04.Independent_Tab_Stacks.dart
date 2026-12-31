// File: 04.Independent_Tab_Stacks.dart
import 'package:flutter/cupertino.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
        debugShowCheckedModeBanner: false,
        theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
        home: IndependentTabsPage(),
      );
}

class IndependentTabsPage extends StatefulWidget {
  const IndependentTabsPage({super.key});

  @override
  State<IndependentTabsPage> createState() => _IndependentTabsPageState();
}

class _IndependentTabsPageState extends State<IndependentTabsPage> {
  late final CupertinoTabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = CupertinoTabController(initialIndex: 0);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CupertinoTabScaffold(
        controller: _tabController,
        tabBar: const CupertinoTabBar(
          items: [
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.house),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.mail),
              label: 'Inbox',
            ),
            BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.settings),
              label: 'Settings',
            ),
          ],
        ),
        tabBuilder: (context, index) => CupertinoTabView(
          builder: (context) => CupertinoPageScaffold(
            navigationBar: CupertinoNavigationBar(
              middle: Text(['Home', 'Inbox', 'Settings'][index]),
            ),
            child: SafeArea(
              child: Center(
                child: CupertinoButton.filled(
                  onPressed: () => Navigator.of(context).push(
                    CupertinoPageRoute<void>(
                      builder: (context) => const TabDetailPage(),
                    ),
                  ),
                  child: const Text('Open detail'),
                ),
              ),
            ),
          ),
        ),
      );
}

class TabDetailPage extends StatelessWidget {
  const TabDetailPage({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: Text('Tab detail'),
        ),
        child: Center(child: Text('This route belongs to the current tab.')),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoTabScaffold-এর প্রতিটি tab-এ CupertinoTabView ব্যবহার করে আলাদা
navigation stack তৈরি করা হয়েছে। Detail page খুলে tab বদলে আবার আগের tab-এ
ফিরে এলে তার navigation history বজায় থাকে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoTabController selected tab-এর index ধরে রাখে।
2. Controller initState-এ তৈরি এবং dispose-এ dispose করা হয়েছে।
3. CupertinoTabScaffold tab bar ও tab content পরিচালনা করে।
4. tabBuilder প্রতিটি index-এর জন্য CupertinoTabView ফেরত দেয়।
5. প্রতিটি CupertinoTabView নিজস্ব Navigator stack দেয়।
6. Navigator.push বর্তমান tab-এর stack-এ detail route যোগ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – INDEPENDENT TAB NAVIGATION STACKS
================================================================================
একাধিক tab-যুক্ত app-এ প্রতিটি tab-এর আলাদা navigation history দরকার হতে পারে।
CupertinoTabScaffold-এর tabBuilder থেকে CupertinoTabView ফেরত দিলে প্রতিটি tab
নিজস্ব Navigator পায়। ফলে এক tab-এর route অন্য tab-এর route stack-কে প্রভাবিত
করে না। CupertinoTabController হলো ChangeNotifier; নিজে তৈরি করলে dispose করতে
হবে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
CupertinoTabScaffold:
- controller: CupertinoTabController?; selected tab নিয়ন্ত্রণ করে।
- tabBar: CupertinoTabBar; bottom tab bar।
- tabBuilder: IndexedWidgetBuilder; প্রতিটি tab-এর root widget তৈরি করে।

CupertinoTabController:
- initialIndex: int; প্রাথমিক নির্বাচিত tab।
- index: int; বর্তমান selected tab index।
- index property পরিবর্তন করে programmatically tab বদলানো যায়।

CupertinoTabView:
- builder: WidgetBuilder; tab-এর root page তৈরি করে।
- routes: named route builder map।
- navigatorKey: nested Navigator-এর GlobalKey।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Navigator.push: route stack-এ নতুন route যোগ করে।
- CupertinoPageRoute: Cupertino page transition।
- State.initState: State object প্রথম তৈরি হলে চলে।
- State.dispose: State object সরানোর আগে resource cleanup করে।
- ChangeNotifier.dispose: listener notification বন্ধ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- Detail page থেকে back করে একই tab-এ ফিরে আসুন।
- একাধিক tab-এ আলাদা route push করে history তুলনা করুন।
- controller.index পরিবর্তন করে programmatically tab switch করুন।
- প্রতিটি tab-এর scroll position ও local state বজায় থাকে কি না পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoTabScaffold
- CupertinoTabBar
- CupertinoTabView
- CupertinoTabController
- Navigator
- CupertinoPageRoute
- ChangeNotifier

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Settings tab-এ একটি detail route যোগ করুন।
2. controller দিয়ে tab index programmatically পরিবর্তন করুন।
3. প্রতিটি tab-এ একাধিক route push করে independent history পরীক্ষা করুন।
4. tab বদলানোর পর আগের tab-এর route stack বজায় থাকে কি না যাচাই করুন।
================================================================================
*/