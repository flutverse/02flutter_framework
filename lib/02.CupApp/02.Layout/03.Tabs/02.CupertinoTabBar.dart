// File: 02.CupertinoTabBar.dart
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
        title: const Text('CupertinoTabBar Practice'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          width: 360,
          child: CupertinoTabBar(
            // 🏷️ items: tab-গুলোর icon + label list
            // 🔹 Default: required
            // 📋 All Options: [List<BottomNavigationBarItem>]
            items: const [
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.book),
                label: 'Library',
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.settings),
                label: 'Settings',
              ),
            ],
            // 🏷️ currentIndex: নির্বাচিত tab index
            // 🔹 Default: 0
            // 📋 All Options: [int]
            currentIndex: 1,
            // 🏷️ onTap: tab change callback
            // 🔹 Default: null
            // 📋 All Options: [ValueChanged<int>?, null]
            onTap: (index) {},
            // 🏷️ backgroundColor: tab bar backdrop
            // 🔹 Default: CupertinoColors.systemBackground
            // 📋 All Options: [Color]
            backgroundColor: CupertinoColors.systemBackground,
            // 🏷️ activeColor: active icon/text color
            // 🔹 Default: CupertinoColors.activeBlue
            // 📋 All Options: [Color]
            activeColor: CupertinoColors.systemBlue,
            // 🏷️ inactiveColor: inactive icon/text color
            // 🔹 Default: CupertinoColors.systemGrey
            // 📋 All Options: [Color]
            inactiveColor: CupertinoColors.systemGrey,
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoTabBar)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ SizedBox ➔ CupertinoTabBar

📌 CupertinoTabBar-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - iOS-ধাঁচের নিচের tab strip তৈরি করে বিভিন্ন section-কে সহজে নেভিগেট করার ব্যবস্থা দেয়।

2. প্যারামিটার ম্যাপিং:
   - items tab-গুলোর তথ্য, currentIndex নির্বাচিত tab, onTap user interaction, এবং activeColor/inactiveColor color system কনট্রোল করে।
================================================================================
*/
