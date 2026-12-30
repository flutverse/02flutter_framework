// File: 06.AppBarTheme.dart
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const AppBarThemePracticeApp());
}

class AppBarThemePracticeApp extends StatelessWidget {
  const AppBarThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            centerTitle: true,
            elevation: 4,
            scrolledUnderElevation: 2,
          ),
        ),
        home: const AppBarThemePracticeHome(),
      );
}

class AppBarThemePracticeHome extends StatelessWidget {
  const AppBarThemePracticeHome({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('06.AppBarTheme Practice'),
          actions: const [Icon(Icons.settings)],
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text('AppBarTheme configured globally'),
              SizedBox(height: 12),
              Text('Scroll down to see scrolledUnderElevation'),
            ],
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: AppBarTheme)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ AppBar ➔ [ 🎯 AppBarTheme ]

📌 AppBarTheme-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - AppBar-এর background, foreground, title alignment, elevation ইত্যাদি globally theme করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - backgroundColor: Color? = null
   - foregroundColor: Color? = null
   - centerTitle: bool? = null
   - elevation: double? = null
   - scrolledUnderElevation: double? = null

3. প্রধান বৈশিষ্ট্য (Key Features):
   - ThemeData.appBarTheme এর মাধ্যমে সব AppBar-এ consistent style প্রয়োগ হয়।
   - SystemUiOverlayStyle companion দিয়ে status bar icon brightness নিয়ন্ত্রণ করা যায়।

4. Child Relationship:
   - AppBarTheme সরাসরি child নেয় না; AppBar widget-এ apply হয়।

5. State Management:
   - StatelessWidget; theme rebuild-এ update হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - Material 3-এ scrolledUnderElevation গুরুত্বপূর্ণ।
   - systemOverlayStyle দিয়ে status bar color/icons সেট করা যায়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - AppBarTheme ও SystemUiOverlayStyle ব্যবহার আয়ত্ত করা।
================================================================================
*/

/*
================================================================================
🇧🇩 3. APPBARTHEME – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

AppBarTheme(
  // 1. backgroundColor
  // Type: Color?
  // Default: null (falls back to colorScheme.surface)
  // Values: Colors.deepPurple, Colors.white, etc.
  backgroundColor: Colors.deepPurple,

  // 2. foregroundColor
  // Type: Color?
  // Default: null (falls back to colorScheme.onSurface)
  // Values: Colors.white, Colors.black
  foregroundColor: Colors.white,

  // 3. centerTitle
  // Type: bool?
  // Default: null (platform default)
  // Values: true, false
  centerTitle: true,

  // 4. elevation
  // Type: double?
  // Default: null (falls back to 0 in M3)
  // Values: 0, 2, 4, 6
  elevation: 4,

  // 5. scrolledUnderElevation
  // Type: double?
  // Default: null
  // Values: 0, 2, 4
  scrolledUnderElevation: 2,

  // 6. systemOverlayStyle
  // Type: SystemUiOverlayStyle?
  // Default: null
  // Values: SystemUiOverlayStyle.light, SystemUiOverlayStyle.dark
  systemOverlayStyle: SystemUiOverlayStyle.light,
);
*/
/*
================================================================================
🇧🇩 4. SYSTEMUIOVERLAYSTYLE – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

SystemUiOverlayStyle(
  // 1. statusBarColor
  // Type: Color?
  // Default: null
  // Values: Colors.transparent, Colors.deepPurple
  statusBarColor: Colors.transparent,

  // 2. statusBarIconBrightness
  // Type: Brightness?
  // Default: null
  // Values: Brightness.light, Brightness.dark
  statusBarIconBrightness: Brightness.light,

  // 3. statusBarBrightness
  // Type: Brightness?
  // Default: null
  // Values: Brightness.light, Brightness.dark
  statusBarBrightness: Brightness.dark,

  // 4. systemNavigationBarColor
  // Type: Color?
  // Default: null
  // Values: Colors.white, Colors.black
  systemNavigationBarColor: Colors.white,

  // 5. systemNavigationBarIconBrightness
  // Type: Brightness?
  // Default: null
  // Values: Brightness.light, Brightness.dark
  systemNavigationBarIconBrightness: Brightness.dark,
);
*/
/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Apply via ThemeData
   - ThemeData(appBarTheme: const AppBarTheme(...))

📌 B. SystemUiOverlayStyle.light / .dark
   - Use for status bar icon contrast.

📌 G. Important Related Widgets:
   - AppBar, Scaffold, Theme, ThemeData

📌 H. Practice Tasks:
   1. Change centerTitle to false.
   2. Set scrolledUnderElevation to 0.
   3. Use SystemUiOverlayStyle.dark.
   4. Add titleTextStyle.
   5. Add iconTheme.
   6. Test with ListView scroll.
   7. Combine with ColorScheme.

================================================================================
*/
