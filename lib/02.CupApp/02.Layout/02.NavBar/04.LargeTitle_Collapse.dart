// File: 04.LargeTitle_Collapse.dart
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
        title: const Text('Large Title Collapse Practice'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          width: 360,
          height: 620,
          child: CustomScrollView(
            slivers: <Widget>[
              const CupertinoSliverNavigationBar(
                // 🏷️ largeTitle: large title collapse mode
                // 🔹 Default: null
                // 📋 All Options: [Widget?, null]
                largeTitle: Text('Library'),
                // 🏷️ middle: compact title
                // 🔹 Default: null
                // 📋 All Options: [Widget?, null]
                middle: Text('Books'),
                // 🏷️ trailing: right-side compact action
                // 🔹 Default: null
                // 📋 All Options: [Widget?, null]
                trailing: Icon(CupertinoIcons.book_fill),
                // 🏷️ backgroundColor: collapse header backdrop
                // 🔹 Default: null
                // 📋 All Options: [Color?, null]
                backgroundColor: CupertinoColors.systemBackground,
                // 🏷️ stretch: header stretch behavior
                // 🔹 Default: false
                // 📋 All Options: [true, false]
                stretch: true,
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: index.isEven
                          ? CupertinoColors.systemBlue.withValues(alpha: 0.12)
                          : CupertinoColors.systemGrey6,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text('Book item ${index + 1}'),
                  ),
                  childCount: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoSliverNavigationBar)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ SizedBox ➔ CustomScrollView ➔ CupertinoSliverNavigationBar

📌 CupertinoSliverNavigationBar-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - large title collapsing behavior সহ iOS-ধাঁচের sticky header তৈরি করে, বিশেষ করে long list-এ ব্যবহার উপযোগী।

2. প্যারামিটার ম্যাপিং:
   - largeTitle, middle, trailing header-এর ভিজ্যুয়াল hierarchy ঠিক রাখে, stretch header smoothness বাড়ায়, আর backgroundColor header অবস্থা দৃশ্যমান রাখে।
================================================================================
*/
