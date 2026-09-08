// File: 05.CupertinoTextThemeData.dart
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
        title: const Text('CupertinoTextThemeData Practice'),
        // 🏷️ backgroundColor: অ্যাপ বারের ব্যাকগ্রাউন্ড
        // 🔹 Default: ThemeData.primaryColor
        // 📋 All Options: [Color?, null]
        backgroundColor: Colors.deepOrange,
        // 🏷️ foregroundColor: শিরোনাম ও আইকনের রঙ
        // 🔹 Default: null
        // 📋 All Options: [Color?, null]
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: CupertinoTheme(
          // 🏷️ data: Cupertino text theme সেট করার জন্য ব্যবহার
          // 🔹 Default: inherited CupertinoThemeData
          // 📋 All Options: [CupertinoThemeData]
          data: const CupertinoThemeData(
            // 🏷️ primaryColor: মূল একশন টেক্সটের রঙ
            // 🔹 Default: CupertinoColors.systemBlue
            // 📋 All Options: [Color, CupertinoDynamicColor]
            primaryColor: CupertinoColors.systemBlue,
            // 🏷️ textTheme: Cupertino text style collection
            // 🔹 Default: CupertinoTextThemeData()
            // 📋 All Options: [CupertinoTextThemeData]
            textTheme: CupertinoTextThemeData(
              // 🏷️ textStyle: সাধারণ টেক্সটের style
              // 🔹 Default: iOS system style
              // 📋 All Options: [TextStyle?, null]
              textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              // 🏷️ navTitleTextStyle: navigation title-এর style
              // 🔹 Default: iOS navigation title style
              // 📋 All Options: [TextStyle?, null]
              navTitleTextStyle: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
              // 🏷️ actionTextStyle: button/action text-এর style
              // 🔹 Default: iOS action style
              // 📋 All Options: [TextStyle?, null]
              actionTextStyle: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          child: Builder(
            builder: (context) {
              final theme = CupertinoTheme.of(context);
              return Container(
                width: 320,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: CupertinoColors.systemGroupedBackground,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: theme.primaryColor.withAlpha(100),
                    width: 1.2,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      'Text Theme Demo',
                      // 🏷️ style: Cupertino text theme থেকে style নেয়া
                      // 🔹 Default: default text
                      // 📋 All Options: [TextStyle?, null]
                      style: theme.textTheme.navTitleTextStyle,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Typography is controlled by CupertinoTextThemeData.',
                      // 🏷️ style: সাধারণ লেখা স্টাইল
                      // 🔹 Default: default text
                      // 📋 All Options: [TextStyle?, null]
                      style: theme.textTheme.textStyle,
                    ),
                    const SizedBox(height: 16),
                    CupertinoButton(
                      // 🏷️ onPressed: বাটনে ক্লিক হলে কার্যক্রম
                      // 🔹 Default: null
                      // 📋 All Options: [VoidCallback]
                      onPressed: () {},
                      // 🏷️ color: বাটনের প্রধান রঙ
                      // 🔹 Default: null
                      // 📋 All Options: [Color?, null]
                      color: theme.primaryColor,
                      child: Text(
                        'Button',
                        // 🏷️ style: action text style
                        // 🔹 Default: default button text
                        // 📋 All Options: [TextStyle?, null]
                        style: theme.textTheme.actionTextStyle,
                      ),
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
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CupertinoTextThemeData)
================================================================================
📌 উইজেট ট্রি:
   MaterialApp ➔ Scaffold ➔ AppBar + Center ➔ CupertinoTheme ➔ Container ➔ Column

📌 CupertinoTextThemeData-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - iOS-ধাঁচের টেক্সটের ভিজ্যুয়াল hierarchy কন্ট্রোল করে।
2. প্যারামিটার ম্যাপিং:
   - textStyle, navTitleTextStyle, actionTextStyle ব্যবহার করে বিভিন্ন text context-এর
     look consistent রাখা যায়।
================================================================================
*/
