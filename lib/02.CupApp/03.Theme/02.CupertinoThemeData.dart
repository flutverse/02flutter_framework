// File: 02.CupertinoThemeData.dart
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
        title: const Text('CupertinoThemeData Practice'),
        // 🏷️ backgroundColor: অ্যাপ বারের ব্যাকগ্রাউন্ড
        // 🔹 Default: ThemeData.primaryColor
        // 📋 All Options: [Color?, null]
        backgroundColor: Colors.indigo,
        // 🏷️ foregroundColor: শিরোনাম ও আইকনের রঙ
        // 🔹 Default: null
        // 📋 All Options: [Color?, null]
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: CupertinoTheme(
          // 🏷️ data: Cupertino subtree-র জন্য নির্দিষ্ট থিম কনফিগারেশন
          // 🔹 Default: inherited CupertinoThemeData
          // 📋 All Options: [CupertinoThemeData]
          data: const CupertinoThemeData(
            // 🏷️ brightness: iOS-এর আলো/অন্ধকার মোড
            // 🔹 Default: Brightness.light
            // 📋 All Options: [Brightness.light, Brightness.dark]
            brightness: Brightness.dark,
            // 🏷️ primaryColor: মূল অ্যাকশন ও বাটনের রঙ
            // 🔹 Default: CupertinoColors.systemBlue
            // 📋 All Options: [Color, CupertinoDynamicColor]
            primaryColor: CupertinoColors.systemPurple,
            // 🏷️ barBackgroundColor: top bar-এর ব্যাকগ্রাউন্ড
            // 🔹 Default: CupertinoColors.systemBar
            // 📋 All Options: [Color, CupertinoDynamicColor]
            barBackgroundColor: CupertinoColors.systemGrey6,
            // 🏷️ scaffoldBackgroundColor: পেজের বেস ব্যাকগ্রাউন্ড
            // 🔹 Default: CupertinoColors.systemGroupedBackground
            // 📋 All Options: [Color, CupertinoDynamicColor]
            scaffoldBackgroundColor: CupertinoColors.systemBackground,
            // 🏷️ textTheme: Cupertino text style সেট
            // 🔹 Default: CupertinoTextThemeData()
            // 📋 All Options: [CupertinoTextThemeData]
            textTheme: CupertinoTextThemeData(
              // 🏷️ textStyle: সাধারণ টেক্সটের স্টাইল
              // 🔹 Default: iOS system style
              // 📋 All Options: [TextStyle?, null]
              textStyle: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: CupertinoColors.white,
              ),
              // 🏷️ navTitleTextStyle: নেভিগেশন টাইটেলের স্টাইল
              // 🔹 Default: iOS title style
              // 📋 All Options: [TextStyle?, null]
              navTitleTextStyle: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: CupertinoColors.white,
              ),
            ),
          ),
          child: Builder(
            builder: (context) {
              final theme = CupertinoTheme.of(context);
              return Container(
                width: 320,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: theme.scaffoldBackgroundColor,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: theme.primaryColor.withAlpha(120),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      'Theme Data Overview',
                      // 🏷️ style: Cupertino theme স্টাইলের মাধ্যমে টেক্সট প্রদর্শন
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
                      child: const Text('Update Theme'),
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
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoThemeData)
================================================================================
📌 উইজেট ট্রি:
   MaterialApp ➔ Scaffold ➔ AppBar + Center ➔ CupertinoTheme ➔ Container ➔ CupertinoButton

📌 CupertinoThemeData-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - Cupertino widgets-কে iOS-ধাঁচের মূল মান (brightness, colors, text styles) দিয়ে সাজানো।
2. প্যারামিটার ম্যাপিং:
   - brightness, primaryColor, barBackgroundColor, scaffoldBackgroundColor, textTheme
     সবই widget subtree-কে সামঞ্জস্যপূর্ণ look প্রদান করে।
================================================================================
*/
