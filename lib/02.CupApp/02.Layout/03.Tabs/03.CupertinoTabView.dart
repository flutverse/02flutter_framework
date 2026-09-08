// File: 03.CupertinoTabView.dart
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
        title: const Text('CupertinoTabView Practice'),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
      ),
      body: Center(
        child: SizedBox(
          width: 360,
          height: 400,
          child: CupertinoTabView(
            // 🏷️ builder: tab content widget creator
            // 🔹 Default: required
            // 📋 All Options: [WidgetBuilder]
            builder: (context) => const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(CupertinoIcons.folder_fill, size: 60),
                  SizedBox(height: 12),
                  Text(
                    'Tab Content',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                  ),
                ],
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
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoTabView)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ AppBar ➔ Center ➔ SizedBox ➔ CupertinoTabView

📌 CupertinoTabView-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - একটি tab-এর ভেতরের content subtree রেন্ডার করে, যা tab pattern-এ interleaved UI উপস্থাপন করে।

2. প্যারামিটার ম্যাপিং:
   - builder tab content বর্ণনা করে এবং tab-এর ভেতরের widget tree ঠিক করে।
================================================================================
*/
