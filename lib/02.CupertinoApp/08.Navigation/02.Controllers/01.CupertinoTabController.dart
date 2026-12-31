// File: 01.CupertinoTabController.dart
import 'package:flutter/cupertino.dart';
void main() => runApp(const TabControllerApp());
class TabControllerApp extends StatelessWidget {
  const TabControllerApp({super.key});
  @override
  Widget build(BuildContext context) => const CupertinoApp(
    debugShowCheckedModeBanner: false,
    theme: const CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
    home: TabControllerPage());
}
class TabControllerPage extends StatefulWidget {
  const TabControllerPage({super.key});
  @override
  State<TabControllerPage> createState() => _TabControllerPageState();
}
class _TabControllerPageState extends State<TabControllerPage> {
  late final CupertinoTabController _controller;
  @override
  void initState() {
    super.initState();
    _controller = CupertinoTabController(initialIndex: 1);
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) => CupertinoTabScaffold(
    controller: _controller,
    tabBar: const CupertinoTabBar(items: [
      BottomNavigationBarItem(icon: Icon(CupertinoIcons.home), label: 'Home'),
      BottomNavigationBarItem(icon: Icon(CupertinoIcons.chat_bubble_2), label: 'Chat'),
      BottomNavigationBarItem(icon: Icon(CupertinoIcons.settings), label: 'Settings'),
    ]),
    tabBuilder: (context, index) => CupertinoTabView(
      builder: (context) => CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: Text(['Home', 'Chat', 'Settings'][index]),
        ),
        child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('Current tab index: ' + index.toString()),
          const SizedBox(height: 12),
          CupertinoButton.filled(
            onPressed: () => _controller.index = (index + 1) % 3,
            child: const Text('Select next tab'),
          ),
        ])),
      ),
    ),
  );
}
/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoTabController দিয়ে CupertinoTabScaffold-এর selected tab programmatically
পরিবর্তন করা হয়েছে। Controller initState-এ তৈরি এবং dispose-এ release হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoTabController(initialIndex: 1) দ্বিতীয় tab select করে শুরু করে।
2. controller property controller-কে CupertinoTabScaffold-এ যুক্ত করে।
3. controller.index বর্তমান tab index read/write করে।
4. tabBar-এ tab icon ও label নির্ধারণ করা হয়েছে।
5. tabBuilder index অনুযায়ী tab content তৈরি করে।
6. dispose-এ controller release করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOTABCONTROLLER
================================================================================
CupertinoTabController হলো ChangeNotifier-ভিত্তিক controller, যা
CupertinoTabScaffold-এর selected tab index নিয়ন্ত্রণ করে। এটি StatefulWidget-এর
State-এ তৈরি করে lifecycle শেষে dispose করতে হয়। Controller ছাড়া scaffold
নিজস্ব tab state-ও পরিচালনা করতে পারে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- CupertinoTabController({int initialIndex = 0}): controller তৈরি করে।
- index: int; selected tab index read/write।
- addListener(): index পরিবর্তন observe করে।
- removeListener(): listener সরায়।
- dispose(): controller resource release করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoTabScaffold: tab bar ও tab content host করে।
- CupertinoTabBar: bottom tab navigation bar।
- CupertinoTabView: প্রতিটি tab-এর নিজস্ব Navigator দেয়।
- ChangeNotifier: listener notification mechanism।
- State.initState()/dispose(): controller lifecycle।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- initialIndex 0 ও 2 দিয়ে পরীক্ষা করুন।
- controller.addListener() দিয়ে tab change observe করুন।
- tab switch button বাদ দিয়ে tab bar থেকে নির্বাচন করুন।
- tab index valid range-এর মধ্যে রাখুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoTabController
- CupertinoTabScaffold
- CupertinoTabBar
- CupertinoTabView
- ChangeNotifier
- BottomNavigationBarItem
- State

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. চারটি tab তৈরি করুন।
2. একটি button দিয়ে নির্দিষ্ট tab select করুন।
3. listener দিয়ে selected index দেখান।
4. controller dispose করার প্রয়োজন ব্যাখ্যা করুন।
================================================================================
*/