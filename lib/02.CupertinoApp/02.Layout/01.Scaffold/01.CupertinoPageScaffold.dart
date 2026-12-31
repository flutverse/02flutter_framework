// File: 01.CupertinoPageScaffold.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => CupertinoApp(
        debugShowCheckedModeBanner: false,
        theme: const CupertinoThemeData(
          brightness: Brightness.light,
          primaryColor: CupertinoColors.systemTeal,
        ),
        home: CupertinoPageScaffold(
          navigationBar: const CupertinoNavigationBar(
            middle: Text('Profile'),
          ),
          backgroundColor: CupertinoColors.systemGroupedBackground,
          child: SafeArea(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(CupertinoIcons.person_crop_circle_fill, size: 72),
                  SizedBox(height: 12),
                  Text(
                    'Flutter iOS Layout',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text('CupertinoPageScaffold দিয়ে iOS-ধাঁচের পেজ।'),
                ],
              ),
            ),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
CupertinoPageScaffold একটি Cupertino page-এর মূল কাঠামো তৈরি করে। এখানে
CupertinoApp-এর home হিসেবে এটি ব্যবহার করা হয়েছে; navigation bar, background
এবং page content একসঙ্গে দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. CupertinoApp হলো Cupertino design-এর app-level root।
2. CupertinoNavigationBar পেজের উপরে navigation bar দেখায়।
3. backgroundColor পেজের background নির্ধারণ করে।
4. child হলো পেজের মূল content widget।
5. SafeArea system status/navigation area থেকে content-কে নিরাপদ দূরত্বে রাখে।
6. Center ও Column content সাজায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUPERTINOPAGESCAFFOLD
================================================================================
CupertinoPageScaffold হলো iOS-ধাঁচের একক page layout widget। এটি navigation bar
এবং body content-এর জন্য কাঠামো দেয়। এটি নিজে route management করে না; page
navigation সাধারণত Navigator বা CupertinoTabScaffold-এর মতো parent structure
দিয়ে পরিচালিত হয়।
child বাধ্যতামূলক এবং একটি Widget নেয়। navigationBar ঐচ্ছিক।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
CupertinoPageScaffold-এর গুরুত্বপূর্ণ constructor parameters:

- key: ঐচ্ছিক Widget Key।
- navigationBar: ObstructingPreferredSizeWidget?; সাধারণত CupertinoNavigationBar।
- backgroundColor: Color?; page background-এর রং।
- child: Widget; page-এর মূল content (required)।
- resizeToAvoidBottomInset: bool; keyboard-এর জন্য content resize হবে কি না।
  Default: true।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CupertinoNavigationBar: Cupertino page-এর navigation bar।
- CupertinoApp: Cupertino app-level configuration।
- SafeArea: system intrusions এড়িয়ে content রাখে।
- CupertinoPageTransition: Cupertino route transition-এর API।
- Navigator: route push/pop পরিচালনা করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- navigationBar বাদ দিয়ে page-এর appearance দেখুন।
- backgroundColor পরিবর্তন করে বিভিন্ন CupertinoColors পরীক্ষা করুন।
- child-এ ListView বসিয়ে scrollable page তৈরি করুন।
- keyboard দেখানোর সময় resizeToAvoidBottomInset-এর আচরণ পর্যবেক্ষণ করুন।
- সাধারণত CupertinoPageScaffold-কে নির্দিষ্ট width/height-এ আটকে না রেখে
  app-এর available page space ব্যবহার করতে দিন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- CupertinoPageScaffold
- CupertinoApp
- CupertinoNavigationBar
- ObstructingPreferredSizeWidget
- SafeArea
- Navigator
- CupertinoPageRoute
- CupertinoTabScaffold

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. navigationBar-এর title পরিবর্তন করুন।
2. page background-এর রং পরিবর্তন করুন।
3. child-এর মধ্যে ListView দিয়ে scrollable content তৈরি করুন।
4. একটি TextField যোগ করে keyboard inset আচরণ পরীক্ষা করুন।
5. CupertinoPageRoute দিয়ে দ্বিতীয় page-এ navigation তৈরি করুন।
================================================================================
*/