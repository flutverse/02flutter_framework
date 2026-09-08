// File: 04.Independent_Tab_Stacks.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('Independent Tab Stacks Practice'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          width: 380,
          height: 640,
          child: CupertinoTabScaffold(
            controller: CupertinoTabController(initialIndex: 0),
            tabBar: CupertinoTabBar(
              currentIndex: 0,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.home),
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
              builder: (context) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Tab ${index + 1}',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 18),
                    CupertinoButton.filled(
                      onPressed: () {},
                      child: const Text('Open detail'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoTabScaffold)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ SizedBox ➔ CupertinoTabScaffold

📌 CupertinoTabScaffold-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - প্রতিটি tab-কে আলাদা navigator stack হিসেবে পরিচালনা করে স্বতন্ত্র state ও navigation history ধরে রাখে।

2. প্যারামিটার ম্যাপিং:
   - controller tab selection নির্ধারণ করে, tabBar tab strip রেন্ডার করে, আর tabBuilder প্রতিটি tab-এর ভেতরের view stack তৈরি করে।
================================================================================
*/
