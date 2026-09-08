// File: 01.CupertinoTextStyles.dart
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
        title: const Text('CupertinoTextStyles Practice'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: CupertinoTheme(
          // 🏷️ data: Cupertino theme configuration
          // 🔹 Default: inherited CupertinoThemeData
          // 📋 All Options: [CupertinoThemeData]
          data: CupertinoThemeData(
            // 🏷️ textTheme: iOS text style collection
            // 🔹 Default: CupertinoTextThemeData()
            // 📋 All Options: [CupertinoTextThemeData]
            textTheme: const CupertinoTextThemeData(
              // 🏷️ primaryColor: action text-এর মূল রং
              // 🔹 Default: CupertinoColors.systemBlue
              // 📋 All Options: [Color বা CupertinoDynamicColor]
              primaryColor: CupertinoColors.systemIndigo,
              // 🏷️ textStyle: সাধারণ Cupertino লেখার style
              // 🔹 Default: iOS system text style
              // 📋 All Options: [TextStyle বা null]
              textStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
              // 🏷️ navTitleTextStyle: navigation title-এর style
              // 🔹 Default: iOS navigation title style
              // 📋 All Options: [TextStyle বা null]
              navTitleTextStyle: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          child: Builder(
            builder: (context) => Text(
              'Cupertino typography',
              // 🏷️ style: Cupertino theme থেকে text style
              // 🔹 Default: ambient DefaultTextStyle
              // 📋 All Options: [TextStyle বা null]
              style: CupertinoTheme.of(context).textTheme.navTitleTextStyle,
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 আর্কিটেকচারাল সামারি (Learning Widget: CupertinoTextThemeData)
================================================================================
📌 উইজেট ট্রি:
   MaterialApp ➔ Scaffold ➔ AppBar + Center ➔ CupertinoTheme ➔ Text

📌 মূল উদ্দেশ্য:
   CupertinoTextThemeData দিয়ে iOS-এর সাধারণ লেখা ও navigation title-এর
   typography এক জায়গায় সংজ্ঞায়িত করে descendant Text-এ প্রয়োগ করা।

📌 প্যারামিটার ম্যাপিং:
   primaryColor রঙের ভিত্তি, textStyle সাধারণ লেখা এবং navTitleTextStyle
   navigation title-এর visual hierarchy নিয়ন্ত্রণ করে।
================================================================================
*/
