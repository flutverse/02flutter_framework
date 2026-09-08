// File: 06.iOS_Auto_DarkMode.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    final systemBrightness = MediaQuery.platformBrightnessOf(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          // 🏷️ title: অ্যাপ বারের শিরোনাম
          // 🔹 Default: null
          // 📋 All Options: [Widget?, null]
          title: const Text('iOS Auto Dark Mode Practice'),
          // 🏷️ backgroundColor: অ্যাপ বারের ব্যাকগ্রাউন্ড
          // 🔹 Default: ThemeData.primaryColor
          // 📋 All Options: [Color?, null]
          backgroundColor: systemBrightness == Brightness.dark
              ? Colors.indigo.shade800
              : Colors.blue,
          // 🏷️ foregroundColor: শিরোনাম ও আইকনের রঙ
          // 🔹 Default: null
          // 📋 All Options: [Color?, null]
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: CupertinoTheme(
            // 🏷️ data: সিস্টেমের platform brightness অনুযায়ী theme সেট করা
            // 🔹 Default: inherited CupertinoThemeData
            // 📋 All Options: [CupertinoThemeData]
            data: CupertinoThemeData(
              // 🏷️ brightness: সিস্টেমের current brightness
              // 🔹 Default: Brightness.light
              // 📋 All Options: [Brightness.light, Brightness.dark]
              brightness: systemBrightness,
              // 🏷️ primaryColor: iOS অ্যাকশন রঙ
              // 🔹 Default: CupertinoColors.systemBlue
              // 📋 All Options: [Color, CupertinoDynamicColor]
              primaryColor: systemBrightness == Brightness.dark
                  ? CupertinoColors.systemTeal
                  : CupertinoColors.systemBlue,
              // 🏷️ scaffoldBackgroundColor: পেজের বেস রঙ
              // 🔹 Default: CupertinoColors.systemGroupedBackground
              // 📋 All Options: [Color, CupertinoDynamicColor]
              scaffoldBackgroundColor: systemBrightness == Brightness.dark
                  ? CupertinoColors.systemGroupedBackground.darkColor
                  : CupertinoColors.systemGroupedBackground,
            ),
            child: Builder(
              builder: (context) {
                final theme = CupertinoTheme.of(context);
                final modeLabel = theme.brightness == Brightness.dark
                    ? 'Dark Mode'
                    : 'Light Mode';

                return Container(
                  width: 330,
                  padding: const EdgeInsets.all(24),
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
                      Icon(
                        CupertinoIcons.sun_max_fill,
                        // 🏷️ color: আইকনের রঙ
                        // 🔹 Default: null
                        // 📋 All Options: [Color?, null]
                        color: theme.primaryColor,
                        size: 42,
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'System Mode: $modeLabel',
                        // 🏷️ style: current brightness-ভিত্তিক text styling
                        // 🔹 Default: DefaultTextStyle
                        // 📋 All Options: [TextStyle?, null]
                        style: theme.textTheme.navTitleTextStyle,
                      ),
                      const SizedBox(height: 10),
                      CupertinoButton(
                        // 🏷️ onPressed: বাটনে ক্লিক হলে কার্যক্রম
                        // 🔹 Default: null
                        // 📋 All Options: [VoidCallback]
                        onPressed: () {},
                        // 🏷️ color: বাটনের প্রধান রঙ
                        // 🔹 Default: null
                        // 📋 All Options: [Color?, null]
                        color: theme.primaryColor,
                        child: const Text('Active Theme'),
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
}

/*
================================================================================
🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: iOS Auto Dark Mode)
================================================================================
📌 উইজেট ট্রি:
   MaterialApp ➔ Scaffold ➔ AppBar + Center ➔ CupertinoTheme ➔ Container ➔ CupertinoButton

📌 iOS Auto Dark Mode-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - MediaQuery.platformBrightnessOf(context) ব্যবহার করে সিস্টেমের আলো/অন্ধকার মোড
     অনুযায়ী CupertinoThemeData স্বয়ংক্রিয়ভাবে আপডেট হয়।
2. প্যারামিটার ম্যাপিং:
   - brightness, primaryColor, scaffoldBackgroundColor ব্যবহার করে theme runtime-এ
     adaptive styling নিশ্চিত করা হয়।
================================================================================
*/
