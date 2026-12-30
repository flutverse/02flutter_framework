// File: 06.ColorScheme.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('06.ColorScheme Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Container(
          width: 260,
          height: 200,
          color: ColorScheme.of(context).surface,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'ColorScheme Demo',
                style: TextStyle(
                  color: ColorScheme.of(context).onSurface,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                width: 60,
                height: 60,
                color: ColorScheme.of(context).primary,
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
🇧🇩 Section 2: লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget Focused Explanation)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ColorScheme ]

📌 ColorScheme-এর মূল কাজ ও ভূমিকা (Purpose of ColorScheme):
1. উদ্দেশ্য (Purpose):
   - Material দর্শনের রঙের প্যালেট (color palette) সংগঠিত করা।
   - primary, secondary, surface, background, error ইত্যাদি রঙের.role-এ ভাগ করা।
   - dark/light theme-switch হবে এই scheme-এ।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - ColorsdeepPurple- এর মতো একসেট রঙ নিচের প্রতিটি ক্ষেত্রে প্রয়োগ করা যায়:
     primary (প্রাথমিক ব্র্যান্ড রঙ), secondary (দ্বিতীয়окой রঙ),
     surface (পৃষ্ঠের রঙ), background (পটভূমি রঙ),
     onPrimary, onSecondary, onSurface, onBackground (টেক্সট/আইকন রঙ),
     error (ত্রুটির রঙ), onError, brightness (উজ্জ্বলতা/ডার্ক মোড)
================================================================================
*/

/*
================================================================================
Section 3: ColorScheme – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
- brightness: Brightness = Brightness.light  (values: Brightness.light, Brightness.dark)
- primary: Color = Colors.blue  (values: any Color)
- onPrimary: Color = Colors.white  (values: any Color)
- primaryContainer: Color  (values: any Color)
- onPrimaryContainer: Color  (values: any Color)
- secondary: Color = Colors.blue  (values: any Color)
- onSecondary: Color = Colors.white  (values: any Color)
- secondaryContainer: Color  (values: any Color)
- onSecondaryContainer: Color  (values: any Color)
- tertiary: Color  (values: any Color)
- onTertiary: Color  (values: any Color)
- tertiaryContainer: Color  (values: any Color)
- onTertiaryContainer: Color  (values: any Color)
- error: Color = Colors.red  (values: any Color)
- onError: Color = Colors.white  (values: any Color)
- errorContainer: Color  (values: any Color)
- onErrorContainer: Color  (values: any Color)
- background: Color  (values: any Color)
- onBackground: Color  (values: any Color)
- surface: Color = Colors.white  (values: any Color)
- onSurface: Color = Colors.black  (values: any Color)
- surfaceVariant: Color  (values: any Color)
- onSurfaceVariant: Color  (values: any Color)
- outline: Color  (values: any Color)
- outlineVariant: Color  (values: any Color)
- shadow: Color  (values: any Color)
- scrim: Color  (values: any Color)
- inverseSurface: Color  (values: any Color)
- onInverseSurface: Color  (values: any Color)
- inversePrimary: Color  (values: any Color)
- surfaceTint: Color  (values: any Color)
================================================================================
*/

/*
================================================================================
Section 4: Color – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
- red: int = 0  (values: 0-255)
- green: int = 0  (values: 0-255)
- blue: int = 0  (values: 0-255)
- alpha: int = 255  (values: 0-255)
- value: int = 0xFF000000  (packed ARGB)
- opacity: double = 1.0  (values: 0.0-1.0)
================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
🔗 Related Widgets: ThemeData, Theme, MaterialApp, CupertinoTheme, Colors
📝 Practice Tasks:
1. ColorScheme.of(context)-এ রয়েছে primary রঙ ব্যবহার করে একটি Button রঙিন করা।
2. dark ও light ThemeMode মধ্যে swapped করতে ThemeMode ব্যবহার করা।
3. custom ColorScheme তৈরি করে MaterialApp-এর theme: এ 넘েয়া।
💡 Snippet:
```dart
final scheme = ColorScheme.fromSeed(seedColor: Colors.deepPurple);
MaterialApp(theme: ThemeData(colorScheme: scheme, useMaterial3: true));
```
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: ColorScheme)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 ColorScheme ]

📌 ColorScheme-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - ColorScheme কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `width`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `height`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `color`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `mainAxisAlignment`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `style`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `fontSize`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `fontWeight`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `brightness`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - API / configuration বোঝা
   - Parent-child relationship ও constraints
   - Layout, rendering অথবা interaction-এর প্রভাব
   - Responsive behavior ও edge-case handling
   - Accessibility এবং performance বিবেচনা

4. Child Relationship:
   - এটি Widget হলে child/children গ্রহণ করে কি না তা constructor অনুযায়ী নির্ধারিত হয়।
   - Helper, enum বা controller হলে নিজে Widget tree-তে child node তৈরি করে না।
   - Parent widget-এর মাধ্যমে UI tree-তে ব্যবহার করা হয়।

5. State Management:
   - নিজে stateful হলে controller/state lifecycle ও dispose করার নিয়ম মানতে হবে।
   - অন্যথায় parent state, callback বা controller-এর মাধ্যমে পরিবর্তন নিয়ন্ত্রণ করা হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - Widget, helper class, enum এবং callback এক জিনিস নয়; সঠিক API category শনাক্ত করুন।
   - Default value ও null behavior Flutter SDK version অনুযায়ী যাচাই করুন।
   - Scroll/layout/animation/controller-সম্পর্কিত ক্ষেত্রে performance ও lifecycle গুরুত্বপূর্ণ।

📌 শেখার লক্ষ্য (Learning Objectives):
   - ColorScheme-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. COLORSCHEME – API / CONFIGURATION REFERENCE
================================================================================

ColorScheme:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. width: এই ফাইলে ব্যবহৃত named argument
  // 6. height: এই ফাইলে ব্যবহৃত named argument
  // 7. color: এই ফাইলে ব্যবহৃত named argument
  // 8. mainAxisAlignment: এই ফাইলে ব্যবহৃত named argument
  // 9. style: এই ফাইলে ব্যবহৃত named argument
  // 10. fontSize: এই ফাইলে ব্যবহৃত named argument
  // 11. fontWeight: এই ফাইলে ব্যবহৃত named argument
  // 12. brightness: এই ফাইলে ব্যবহৃত named argument
  // 13. values: এই ফাইলে ব্যবহৃত named argument
  // 14. primary: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – TEXTSTYLE
================================================================================

TextStyle:
  // এই ফাইলে শনাক্ত companion/configuration type: TextStyle
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `ColorScheme`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, backgroundColor, foregroundColor, width` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - ColorScheme, TextStyle, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে ColorScheme-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
