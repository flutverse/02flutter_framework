// File: 15.M3_Dynamic_Color.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('15.M3 Dynamic Color Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Section 3: Seed-based fallback (no external package required)
            Builder(
              builder: (context) {
                final dynamicScheme = ColorScheme.fromSeed(
                  seedColor: Colors.indigo,
                );
                return Container(
                  color: dynamicScheme.primaryContainer,
                  padding: const EdgeInsets.all(24),
                  child: const Text(
                    'Dynamic color via DynamicColorBuilder',
                    style: TextStyle(color: Colors.white),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            // Section 4: ColorScheme.fromSeed (seed-based Material 3 palette)
            Theme(
              data: ThemeData(
                useMaterial3: true,
                colorScheme: ColorScheme.fromSeed(
                  seedColor: Colors.teal,
                  brightness: Brightness.light,
                ),
              ),
              child: Container(
                color: Theme.of(context).colorScheme.secondaryContainer,
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Static seed color via ColorScheme.fromSeed',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSecondaryContainer,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 Section 2: লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: M3 Dynamic Color)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ Column ➔ [ 🎯 DynamicColorBuilder / ColorScheme.fromSeed ]

📌 M3 Dynamic Color-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - Material 3 Dynamic Color দিয়ে ইউজার ডিভাইসের ওয়লপেপার থেকে রঙ নেওয়া।
   -ColorScheme.fromSeed দিয়ে বীজ রঙ (seed color) থেকে সেমান্টিক প্যালেট তৈরি করা।
2. প্যারামিটার ম্যাপিং:
   - DynamicColorBuilder: lightDynamic ও darkDynamic ColorScheme রিটার্ন করে।
   - ColorScheme.fromSeed: seedColor, brightness প্যারামিটার দিয়ে ColorScheme তৈরি করে।
================================================================================
*/

/*
================================================================================
Section 3: DynamicColorBuilder – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
- builder: Widget Function(BuildContext, ColorScheme? lightDynamic, ColorScheme? darkDynamic) (required)
- dynamicColorLight: ColorScheme? = null
- dynamicColorDark: ColorScheme? = null
- useMaterial3: bool = false
================================================================================
*/

/*
================================================================================
Section 4: ColorScheme.fromSeed – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
- seedColor: Color (required)
- brightness: Brightness = Brightness.light
- primary: Color? = null
- onPrimary: Color? = null
- secondary: Color? = null
- onSecondary: Color? = null
- tertiary: Color? = null
- onTertiary: Color? = null
- error: Color? = null
- onError: Color? = null
- background: Color? = null
- onBackground: Color? = null
- surface: Color? = null
- onSurface: Color? = null
- surfaceVariant: Color? = null
- onSurfaceVariant: Color? = null
- inverseSurface: Color? = null
- onInverseSurface: Color? = null
- inversePrimary: Color? = null
- surfaceTint: Color? = null
- outline: Color? = null
- outlineVariant: Color? = null
- shadow: Color? = null
- scrim: Color? = null
- surfaceContainerHighest: Color? = null
- surfaceContainerHigh: Color? = null
- surfaceContainer: Color? = null
- surfaceContainerLow: Color? = null
- surfaceContainerLowest: Color? = null
================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
🔗 Related: ThemeData, ColorScheme, DynamicColorBuilder, Platform
📝 Practice Tasks:
1. ColorScheme.fromSeed-এ tertiary রঙ যোগ করুন।
2. DynamicColorBuilder-এ darkDynamic হ্যান্ডেল করুন।
💡 Snippet:
```dart
ColorScheme.fromSeed(seedColor: Colors.indigo, brightness: Brightness.light)
```
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: M3 Dynamic Color)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 M3 Dynamic Color ]

📌 M3 Dynamic Color-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - M3 Dynamic Color কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `dart`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `mainAxisSize`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `builder`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `seedColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `color`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `padding`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `style`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `height`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - M3 Dynamic Color-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. M3 DYNAMIC COLOR – API / CONFIGURATION REFERENCE
================================================================================

M3 Dynamic Color:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. dart: এই ফাইলে ব্যবহৃত named argument
  // 3. package: এই ফাইলে ব্যবহৃত named argument
  // 4. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 6. mainAxisSize: এই ফাইলে ব্যবহৃত named argument
  // 7. builder: এই ফাইলে ব্যবহৃত named argument
  // 8. seedColor: এই ফাইলে ব্যবহৃত named argument
  // 9. color: এই ফাইলে ব্যবহৃত named argument
  // 10. padding: এই ফাইলে ব্যবহৃত named argument
  // 11. style: এই ফাইলে ব্যবহৃত named argument
  // 12. height: এই ফাইলে ব্যবহৃত named argument
  // 13. data: এই ফাইলে ব্যবহৃত named argument
  // 14. useMaterial3: এই ফাইলে ব্যবহৃত named argument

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
   - `M3 Dynamic Color`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, dart, package, backgroundColor, foregroundColor` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - M3 Dynamic Color, TextStyle, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে M3 Dynamic Color-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
