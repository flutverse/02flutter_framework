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

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: CupertinoThemeData)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   CupertinoApp ➔ CupertinoPageScaffold ➔ ... ➔ [ 🎯 CupertinoThemeData ]

📌 CupertinoThemeData-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - CupertinoThemeData কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Default`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `Options`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `data`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `brightness`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `primaryColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `barBackgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `scaffoldBackgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `textTheme`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - CupertinoThemeData-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. CUPERTINOTHEMEDATA – API / CONFIGURATION REFERENCE
================================================================================

CupertinoThemeData:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. Default: এই ফাইলে ব্যবহৃত named argument
  // 4. Options: এই ফাইলে ব্যবহৃত named argument
  // 5. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 6. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 7. data: এই ফাইলে ব্যবহৃত named argument
  // 8. brightness: এই ফাইলে ব্যবহৃত named argument
  // 9. primaryColor: এই ফাইলে ব্যবহৃত named argument
  // 10. barBackgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 11. scaffoldBackgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 12. textTheme: এই ফাইলে ব্যবহৃত named argument
  // 13. textStyle: এই ফাইলে ব্যবহৃত named argument
  // 14. fontSize: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – CUPERTINOTHEMEDATA
================================================================================

CupertinoThemeData:
  // এই ফাইলে শনাক্ত companion/configuration type: CupertinoThemeData
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `CupertinoThemeData`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, Default, Options, backgroundColor` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - CupertinoThemeData, CupertinoThemeData, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে CupertinoThemeData-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
