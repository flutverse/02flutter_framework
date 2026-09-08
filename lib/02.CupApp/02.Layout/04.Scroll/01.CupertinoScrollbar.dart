// File: 01.CupertinoScrollbar.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    final scrollController = ScrollController();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('CupertinoScrollbar Practice'),
          backgroundColor: Colors.cyan,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: SizedBox(
            width: 340,
            height: 520,
            child: CupertinoScrollbar(
              // 🏷️ controller: scroll widget-এর controller
              // 🔹 Default: null
              // 📋 All Options: [ScrollController?, null]
              controller: scrollController,
              // 🏷️ thumbVisibility: scroll thumb দৃশ্যমান রাখে
              // 🔹 Default: false
              // 📋 All Options: [true, false]
              thumbVisibility: true,
              // 🏷️ thickness: scrollbar thickness
              // 🔹 Default: 3.0
              // 📋 All Options: [double]
              thickness: 8,
              // 🏷️ radius: scrollbar edge curvature
              // 🔹 Default: Radius.circular(8.0)
              // 📋 All Options: [Radius]
              radius: const Radius.circular(12),
              // 🏷️ child: scrollable content
              // 🔹 Default: required
              // 📋 All Options: [Widget]
              child: ListView.builder(
                itemCount: 30,
                itemBuilder: (context, index) => Container(
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: CupertinoColors.systemGrey6,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('Scroll item ${index + 1}'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoScrollbar)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ SizedBox ➔ CupertinoScrollbar

📌 CupertinoScrollbar-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - iOS-ধাঁচের scroll indicator দেখিয়ে দীর্ঘ list/scrollable content-কে সহজে নেভিগেট করা যায়।

2. প্যারামিটার ম্যাপিং:
   - controller scroll position সংযুক্ত করে, thumbVisibility indicator দৃশ্যমানতা ঠিক করে, thickness ও radius scrollbar-এর ভিজ্যুয়াল আকার ঠিক করে, child scrollable content রেন্ডার করে।
================================================================================
*/
