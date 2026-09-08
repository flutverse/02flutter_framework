// File: 01.CupertinoTheme.dart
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
        // 🏷️ title: অ্যাপ বারের শিরোনাম
        // 🔹 Default: null
        // 📋 All Options: [Widget?, null]
        title: const Text('CupertinoTheme Practice'),
        // 🏷️ backgroundColor: অ্যাপ বারের ব্যাকগ্রাউন্ড রঙ
        // 🔹 Default: ThemeData.primaryColor
        // 📋 All Options: [Color?, null]
        backgroundColor: Colors.deepPurple,
        // 🏷️ foregroundColor: শিরোনাম ও আইকনের রঙ
        // 🔹 Default: null
        // 📋 All Options: [Color?, null]
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: CupertinoTheme(
          // 🏷️ data: Cupertino widget subtree-র জন্য থিম কনফিগারেশন
          // 🔹 Default: inherited CupertinoThemeData
          // 📋 All Options: [CupertinoThemeData]
          data: CupertinoThemeData(
            // 🏷️ brightness: আলো/অন্ধকার মোড
            // 🔹 Default: Brightness.light
            // 📋 All Options: [Brightness.light, Brightness.dark]
            brightness: Brightness.light,
            // 🏷️ primaryColor: প্রধান অ্যাকশন রঙ
            // 🔹 Default: CupertinoColors.systemBlue
            // 📋 All Options: [Color, CupertinoDynamicColor]
            primaryColor: CupertinoColors.systemTeal,
            // 🏷️ scaffoldBackgroundColor: স্ক্যাফোল্ডের বেস ব্যাকগ্রাউন্ড
            // 🔹 Default: CupertinoColors.systemGroupedBackground
            // 📋 All Options: [Color, CupertinoDynamicColor]
            scaffoldBackgroundColor: CupertinoColors.systemGroupedBackground,
          ),
          child: Builder(
            builder: (context) {
              final theme = CupertinoTheme.of(context);
              return Container(
                width: 300,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: theme.scaffoldBackgroundColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: theme.primaryColor.withAlpha(120),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      'iOS Theme Active',
                      // 🏷️ style: Cupertino text theme-এর স্টাইল প্রয়োগ
                      // 🔹 Default: DefaultTextStyle
                      // 📋 All Options: [TextStyle?, null]
                      style: theme.textTheme.navTitleTextStyle,
                    ),
                    const SizedBox(height: 12),
                    CupertinoButton(
                      // 🏷️ onPressed: বাটনে ক্লিক হলে ফাংশন চলবে
                      // 🔹 Default: null
                      // 📋 All Options: [VoidCallback]
                      onPressed: () {},
                      // 🏷️ color: বাটনের পূর্ণ রঙ
                      // 🔹 Default: null
                      // 📋 All Options: [Color?, null]
                      color: theme.primaryColor,
                      child: const Text('Continue'),
                    ),
                  ],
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
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoTheme)
================================================================================
📌 উইজেট ট্রি:
   MaterialApp ➔ Scaffold ➔ AppBar + Center ➔ CupertinoTheme ➔ Container ➔ Column

📌 CupertinoTheme-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - Cupertino widgets-কে একটি কেন্দ্রীভূত iOS-ধাঁচের theme প্রদান করে।
2. প্যারামিটার ম্যাপিং:
   - data দ্বারা brightness, primaryColor, scaffoldBackgroundColor ইত্যাদি নির্ধারণ করা হয়;
   - child subtree-তে CupertinoTheme.of(context) দিয়ে সেই মান ব্যবহার করা হয়।
================================================================================
*/
