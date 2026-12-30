// File: 16.Dark_Light_Switch.dart
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const DarkLightSwitchApp());
}

class DarkLightSwitchApp extends StatefulWidget {
  const DarkLightSwitchApp({super.key});

  @override
  State<DarkLightSwitchApp> createState() => _DarkLightSwitchAppState();
}

class _DarkLightSwitchAppState extends State<DarkLightSwitchApp> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dark Light Switch',
      themeMode: _themeMode,
      theme: ThemeData(
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(title: const Text('Dark / Light Switch')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Select ThemeMode'),
              const SizedBox(height: 16),
              SegmentedButton<ThemeMode>(
                segments: const [
                  ButtonSegment(value: ThemeMode.light, label: Text('Light')),
                  ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
                  ButtonSegment(value: ThemeMode.system, label: Text('System')),
                ],
                selected: {_themeMode},
                onSelectionChanged: (selection) {
                  setState(() => _themeMode = selection.first);
                },
              ),
              const SizedBox(height: 24),
              Text('Current: $_themeMode'),
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ThemeMode)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ Column ➔ [ 🎯 ThemeMode ]

📌 ThemeMode-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - MaterialApp-এর theme ও darkTheme-এর মধ্যে কোনটি ব্যবহার হবে তা নিয়ন্ত্রণ করা।
   - system, light, dark মান সমর্থন করে।
   - system মানে ডিভাইসের বর্তমান brightness অনুসরণ করা।
   - রানটাইমে themeMode পরিবর্তন করে ডার্ক/লাইট সুইচ করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - themeMode: MaterialApp-এ ThemeMode সেট করা হয়।
   - theme: light theme ThemeData।
   - darkTheme: dark theme ThemeData।
   - brightness: ThemeData-এর brightness নির্ধারণ করে।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - ThemeMode.system
   - ThemeMode.light
   - ThemeMode.dark
   - Runtime switching with setState

4. Child Relationship:
   - ThemeMode একটি enum, Widget নয়।
   - MaterialApp-এর themeMode property-এর মাধ্যমে প্রয়োগ করা হয়।

5. State Management:
   - ThemeMode পরিবর্তনের জন্য StatefulWidget + setState ব্যবহার করা হয়।
   - বাস্তব app-এ Provider/Riverpod/Bloc ব্যবহার করা যায়।

6. গুরুত্বপূর্ণ বিষয়:
   - themeMode সেট না করলে default ThemeMode.system।
   - darkTheme প্রদান না করলে dark মোডে theme ব্যবহার হয়।
   - useMaterial3: true দিয়ে Material 3 সক্রিয় করা যায়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - ThemeMode enum-এর মানগুলো চেনা।
   - MaterialApp-এ theme/darkTheme/themeMode ব্যবহার করতে পারা।
   - রানটাইমে ডার্ক/লাইট সুইচ করতে পারা।
   - ThemeData দিয়ে light/dark theme তৈরি করতে পারা।
*/
/*
================================================================================
🇧🇩 3. MATERIALAPP / THEMEMODE – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

MaterialApp(
  // themeMode
  // Type: ThemeMode
  // Default: ThemeMode.system
  // Values:
  // ThemeMode.system
  // ThemeMode.light
  // ThemeMode.dark
  themeMode: ThemeMode.system,

  // theme (light)
  // Type: ThemeData?
  // Default: null (uses ThemeData.light())
  theme: null,

  // darkTheme
  // Type: ThemeData?
  // Default: null (uses theme)
  darkTheme: null,

  // highContrastTheme
  // Type: ThemeData?
  // Default: null
  highContrastTheme: null,

  // highContrastDarkTheme
  // Type: ThemeData?
  // Default: null
  highContrastDarkTheme: null,
);
*/
/*
================================================================================
🇧🇩 4. THEMEDATA – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

ThemeData(
  // 1. brightness
  // Type: Brightness
  // Default: Brightness.light
  // Values: Brightness.light, Brightness.dark
  brightness: Brightness.light,

  // 2. colorScheme
  // Type: ColorScheme?
  // Default: null (derived from primaryColor etc.)
  colorScheme: null,

  // 3. useMaterial3
  // Type: bool
  // Default: true (in recent Flutter)
  // Values: true, false
  useMaterial3: true,

  // 4. primaryColor
  // Type: Color?
  // Default: null
  primaryColor: null,

  // 5. scaffoldBackgroundColor
  // Type: Color?
  // Default: null
  scaffoldBackgroundColor: null,

  // 6. appBarTheme
  // Type: AppBarTheme?
  // Default: null
  appBarTheme: null,

  // 7. textTheme
  // Type: TextTheme?
  // Default: null
  textTheme: null,

  // 8. iconTheme
  // Type: IconThemeData?
  // Default: null
  iconTheme: null,

  // 9. cardTheme
  // Type: CardTheme?
  // Default: null
  cardTheme: null,

  // 10. buttonTheme
  // Type: ButtonThemeData?
  // Default: null
  buttonTheme: null,

  // 11. floatingActionButtonTheme
  // Type: FloatingActionButtonThemeData?
  // Default: null
  floatingActionButtonTheme: null,

  // 12. inputDecorationTheme
  // Type: InputDecorationTheme?
  // Default: null
  inputDecorationTheme: null,

  // 13. dividerColor
  // Type: Color?
  // Default: null
  dividerColor: null,

  // 14. fontFamily
  // Type: String?
  // Default: null
  fontFamily: null,

  // 15. visualDensity
  // Type: VisualDensity?
  // Default: VisualDensity.adaptivePlatformDensity
  visualDensity: null,
);
*/
/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Light/Dark theme with ColorScheme.fromSeed

ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
  useMaterial3: true,
);

📌 B. Toggle via setState

setState(() => _themeMode = ThemeMode.dark);

📌 C. Persist theme preference (example idea)
   - Use shared_preferences to save ThemeMode choice.

📌 D. Important Related Widgets:
   - MaterialApp
   - ThemeData
   - ColorScheme
   - Theme (widget)
   - ThemeMode

📌 E. Practice Tasks:
   1. Add a Switch to toggle light/dark.
   2. Use system theme by default.
   3. Persist selection with shared_preferences.
   4. Apply custom AppBarTheme per mode.
   5. Test highContrastTheme.

================================================================================
*/