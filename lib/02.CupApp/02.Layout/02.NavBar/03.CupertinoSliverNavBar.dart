// File: 03.CupertinoSliverNavBar.dart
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
        title: const Text('CupertinoSliverNavigationBar Practice'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          width: 360,
          height: 620,
          child: CustomScrollView(
            slivers: <Widget>[
              const CupertinoSliverNavigationBar(
                // 🏷️ largeTitle: মূল বড় শিরোনাম
                // 🔹 Default: null
                // 📋 All Options: [Widget?, null]
                largeTitle: Text('Messages'),
                // 🏷️ leading: বাম side widget
                // 🔹 Default: null
                // 📋 All Options: [Widget?, null]
                leading: Icon(CupertinoIcons.back),
                // 🏷️ middle: মাঝের ছোট title
                // 🔹 Default: null
                // 📋 All Options: [Widget?, null]
                middle: Text('Inbox'),
                // 🏷️ trailing: ডান side widget
                // 🔹 Default: null
                // 📋 All Options: [Widget?, null]
                trailing: Icon(CupertinoIcons.pen),
                // 🏷️ backgroundColor: sliver head background
                // 🔹 Default: null
                // 📋 All Options: [Color?, null]
                backgroundColor: CupertinoColors.systemBackground,
                // 🏷️ border: sliver border
                // 🔹 Default: Border(bottom: BorderSide(...))
                // 📋 All Options: [Border?, null]
                border: Border(
                  bottom: BorderSide(
                    color: CupertinoColors.systemGrey4,
                    width: 0.5,
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => Container(
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.symmetric(
                      vertical: 4,
                      horizontal: 8,
                    ),
                    decoration: BoxDecoration(
                      color: CupertinoColors.systemGrey6,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text('Message ${index + 1}'),
                  ),
                  childCount: 10,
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
   - iOS-ধাঁচের scroll-aware navigation header তৈরি করে, যেখানে large title collapse/expand হতে পারে।

2. প্যারামিটার ম্যাপিং:
   - largeTitle, middle, leading, trailing চারটি অংশের সমন্বয়ে header data ও actions সাজানো হয়; backgroundColor ও border sliver-এর ভিজ্যুয়াল শৈলী ঠিক করে।
================================================================================
*/
