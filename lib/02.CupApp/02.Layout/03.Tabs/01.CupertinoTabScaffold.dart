// File: 01.CupertinoTabScaffold.dart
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
        title: const Text('CupertinoTabScaffold Practice'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          width: 380,
          height: 640,
          child: CupertinoTabScaffold(
            // 🏷️ tabBar: নিচের tab strip তৈরি করে
            // 🔹 Default: required
            // 📋 All Options: [CupertinoTabBar]
            tabBar: CupertinoTabBar(
              currentIndex: 0,
              backgroundColor: CupertinoColors.systemBackground,
              activeColor: CupertinoColors.systemBlue,
              inactiveColor: CupertinoColors.systemGrey,
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.home),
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
            // 🏷️ tabBuilder: প্রতিটি tab-এর content কম্পোজ করে
            // 🔹 Default: required
            // 📋 All Options: [IndexedWidgetBuilder]
            tabBuilder: (context, index) {
              final labels = ['Home', 'Messages', 'Profile'];
              return CupertinoTabView(
                builder: (context) => Center(
                  child: Text(
                    'Tab ${labels[index]}',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            },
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
   - iOS-ধাঁচের bottom tab navigation ব্যবহার করে একাধিক tab-এ আলাদা কনটেন্ট রেন্ডার করা।

2. প্যারামিটার ম্যাপিং:
   - tabBar tab strip সেট করে, tabBuilder প্রতিটি tab-এর inner page তৈরি করে, এবং widget tree tab-based navigation structure গঠন করে।
================================================================================
*/
