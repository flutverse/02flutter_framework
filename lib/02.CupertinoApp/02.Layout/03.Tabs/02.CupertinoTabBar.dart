// File: 02.CupertinoTabBar.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => const CupertinoApp(
        debugShowCheckedModeBanner: false,
        theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
        home: TabBarDemo(),
      );
}

class TabBarDemo extends StatefulWidget {
  const TabBarDemo({super.key});

  @override
  State<TabBarDemo> createState() => _TabBarDemoState();
}

class _TabBarDemoState extends State<TabBarDemo> {
  int _selectedIndex = 0;

  static const _labels = ['Home', 'Library', 'Settings'];
  static const _icons = [
    CupertinoIcons.house,
    CupertinoIcons.book,
    CupertinoIcons.settings,
  ];

  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(
          middle: Text('CupertinoTabBar'),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: Text(
                    _labels[_selectedIndex],
                    style: const TextStyle(fontSize: 26),
                  ),
                ),
              ),
              CupertinoTabBar(
                currentIndex: _selectedIndex,
                onTap: (index) => setState(() => _selectedIndex = index),
                activeColor: CupertinoColors.systemTeal,
                inactiveColor: CupertinoColors.systemGrey,
                items: List.generate(
                  _labels.length,
                  (index) => BottomNavigationBarItem(
                    icon: Icon(_icons[index]),
                    label: _labels[index],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই উদাহরণে CupertinoTabBar দিয়ে Home, Library ও Settings tab দেখানো হয়েছে।
কোনো tab চাপলে selected index বদলায় এবং উপরের content update হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. StatefulWidget selected tab-এর index ধরে রাখে।
2. currentIndex বর্তমানে নির্বাচিত tab নির্দেশ করে।
3. onTap নতুন index দেয়; setState UI rebuild করে।
4. items প্রতিটি tab-এর icon ও label নির্ধারণ করে।
5. activeColor ও inactiveColor selected/unselected tab-এর রং নির্ধারণ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOTABBAR
================================================================================
CupertinoTabBar হলো iOS-style bottom tab bar। এটি নিজে tab-এর page content
পরিচালনা করে না; selected tab-এর index ও tap callback সরবরাহ করে।
সাধারণত CupertinoTabScaffold-এর tabBar property-তে এটি ব্যবহার করা হয়।
এখানে standalone demo হিসেবে Column-এর নিচে রাখা হয়েছে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- items: List<BottomNavigationBarItem>; tab item-এর তালিকা (required)।
- currentIndex: int; selected tab index।
- onTap: ValueChanged<int>?; tab tap callback।
- activeColor: Color; selected item-এর রং।
- inactiveColor: Color; unselected item-এর রং।
- backgroundColor: Color?; bar background।
- iconSize: double; icon-এর size।
- height: double?; bar height।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- BottomNavigationBarItem: icon, label ও optional activeIcon নির্ধারণ করে।
- CupertinoTabScaffold: tab bar ও tab content একত্রে পরিচালনা করে।
- CupertinoTabController: tab selection programmatically নিয়ন্ত্রণ করে।
- setState: local state পরিবর্তনের পর widget rebuild করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- selected index বদলে tab content পরিবর্তন করুন।
- activeIcon যোগ করে selected icon আলাদা দেখান।
- label বাদ দিলে tab-এর accessibility label বিবেচনা করুন।
- বাস্তব app-এ CupertinoTabScaffold ব্যবহার করে tab content যুক্ত করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoTabBar
- CupertinoTabScaffold
- CupertinoTabController
- BottomNavigationBarItem
- StatefulWidget
- State

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. নতুন একটি tab যোগ করুন।
2. activeColor ও inactiveColor পরিবর্তন করুন।
3. প্রতিটি tab-এর জন্য আলাদা content দেখান।
4. activeIcon দিয়ে selected state-এর icon পরিবর্তন করুন।
================================================================================
*/