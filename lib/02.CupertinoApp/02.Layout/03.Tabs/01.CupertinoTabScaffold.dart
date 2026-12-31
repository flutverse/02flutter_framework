// File: 01.CupertinoTabScaffold.dart
import 'package:cupertino_ui/cupertino_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) =>  CupertinoApp(
        debugShowCheckedModeBanner: false,
        theme: CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
        home: CupertinoTabScaffold(
          tabBar: CupertinoTabBar(
            items: [
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.house),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.chat_bubble_2),
                label: 'Messages',
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.person),
                label: 'Profile',
              ),
            ],
          ),
          tabBuilder: _buildTab,
        ),
      );

  static Widget _buildTab(BuildContext context, int index) {
    const labels = ['Home', 'Messages', 'Profile'];
    const icons = [
      CupertinoIcons.house_fill,
      CupertinoIcons.chat_bubble_2_fill,
      CupertinoIcons.person_fill,
    ];

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(labels[index]),
      ),
      child: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icons[index], size: 48),
              const SizedBox(height: 12),
              Text(
                labels[index],
                style: const TextStyle(fontSize: 24),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoTabScaffold দিয়ে bottom tab navigation তৈরি করা হয়। এখানে Home,
Messages ও Profile—তিনটি tab রয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. tabBar property-তে CupertinoTabBar দেওয়া হয়েছে।
2. items তালিকায় প্রতিটি tab-এর icon ও label নির্ধারণ করা হয়েছে।
3. tabBuilder বর্তমান tab index পায় এবং সেই tab-এর page ফেরত দেয়।
4. প্রতিটি tab-এর content আলাদা CupertinoPageScaffold-এ দেখানো হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOTABSCAFFOLD
================================================================================
CupertinoTabScaffold হলো Cupertino-style bottom tab navigation-এর scaffold।
এটি tab bar এবং tab content-এর সমন্বয় করে। tabBuilder একটি IndexedWidgetBuilder;
এটি BuildContext ও tab index গ্রহণ করে Widget ফেরত দেয়।
প্রতিটি tab-এর নিজস্ব navigation history দরকার হলে tabBuilder থেকে
CupertinoTabView ফেরত দিন।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- tabBar: CupertinoTabBar; bottom tab bar (required)।
- tabBuilder: IndexedWidgetBuilder; নির্বাচিত tab-এর content তৈরি করে (required)।
- resizeToAvoidBottomInset: bool; keyboard-এর জন্য content resize হবে কি না।
- backgroundColor: Color?; scaffold-এর background color।
- controller: CupertinoTabController?; selected tab index নিয়ন্ত্রণ করে।

CupertinoTabBar-এর প্রাসঙ্গিক properties:
- items: BottomNavigationBarItem-এর তালিকা।
- currentIndex: নির্বাচিত tab index।
- onTap: tab নির্বাচন callback।
- activeColor / inactiveColor: selected ও unselected icon/text-এর রং।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoTabView: প্রতিটি tab-এর জন্য পৃথক Navigator সরবরাহ করে।
- CupertinoTabController: selected tab নিয়ন্ত্রণ করে।
- BottomNavigationBarItem: tab-এর icon, label ও optional content।
- IndexedWidgetBuilder: index অনুযায়ী Widget তৈরি করার callback type।
- Navigator: route navigation পরিচালনা করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- tab সংখ্যা পরিবর্তন করে items ও tabBuilder-এর index mapping মিলিয়ে রাখুন।
- CupertinoTabController দিয়ে programmatically tab পরিবর্তন অনুশীলন করুন।
- প্রতিটি tab-এ CupertinoTabView ব্যবহার করে independent navigation stack তৈরি করুন।
- tab content-এর state ধরে রাখার আচরণ পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoTabScaffold
- CupertinoTabBar
- CupertinoTabView
- CupertinoTabController
- BottomNavigationBarItem
- CupertinoPageScaffold
- Navigator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. নতুন একটি Settings tab যোগ করুন।
2. tab-এর icon ও label পরিবর্তন করুন।
3. CupertinoTabController দিয়ে tab index পরিবর্তন করুন।
4. প্রতিটি tab-এ আলাদা CupertinoTabView বসিয়ে navigation পরীক্ষা করুন।
================================================================================
*/