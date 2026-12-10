// File: 01.TextStyle.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.TextStyle Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Text(
          'TextStyle Demo',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            fontStyle: FontStyle.italic,
            decoration: TextDecoration.underline,
            decorationStyle: TextDecorationStyle.wavy,
            color: Colors.deepPurple,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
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
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Text ]

📌 TextStyle-এর মূল কাজ ও ভূমিকা (Purpose of TextStyle):
1. উদ্দেশ্য (Purpose):
   - টেক্সটের ফন্ট সাইজ, ওয়েট, স্টাইল, ডেকোরেশন, কালার ইত্যাদি কাস্টমাইজ করা।
   - Typography-এ সწর ফন্ট-ওয়েট, ইটালিক, আন্ডারলাইন ও সংলগ্ন স্টাইল প্রয়োগ করা।
   - accessibility-তে টেক্সটের বড় করা অথবা ছোট করা সহজ করে দেয়।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - fontSize: টেক্সটের আকার (pixels/logical pixels)।
   - fontWeight: বোল্ড/নরমাল ওয়েট (w100…w900)।
   - fontStyle: normal/italic।
   - decoration: underline/overline/lineThrough।
   - decorationStyle: solid/double/dotted/dashed/wavy।
   - color: টেক্সটের রঙ।
   - overflow: টেক্সট বড় হলে কীভাবে ছেদন/এলাপসিস করবে।
   - maxLines: সর্বোচ্চ কত লাইন দেখাবে।
================================================================================
*/

/*
================================================================================
Section 3: TextStyle – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
- inherit: bool = true  (values: true, false)
- color: Color? = null  (values: any Color or null)
- fontSize: double? = null  (values: any positive double)
- fontWeight: FontWeight? = null  (values: FontWeight.w100..w900, bold, normal)
- fontStyle: FontStyle? = null  (values: FontStyle.normal, FontStyle.italic)
- letterSpacing: double? = null  (values: any double)
- wordSpacing: double? = null  (values: any double)
- textBaseline: TextBaseline? = null  (values: TextBaseline.alphabetic, TextBaseline.ideographic)
- height: double? = null  (values: any positive double)
- foreground: Paint? = null  (values: any Paint or null)
- background: Paint? = null  (values: any Paint or null)
- shadows: List<Shadow>? = null  (values: list of Shadow or null)
- decoration: TextDecoration? = null  (values: TextDecoration.none, .underline, .overline, .lineThrough)
- decorationColor: Color? = null  (values: any Color or null)
- decorationStyle: TextDecorationStyle? = null  (values: TextDecorationStyle.solid, .double, .dotted, .dashed, .wavy)
- decorationThickness: double? = null  (values: any positive double)
- debugLabel: String? = null  (values: any string or null)
- fontFamily: String? = null  (values: any font family name or null)
- fontFamilyFallback: List<String>? = null  (values: list of font family names or null)
- package: String? = null  (values: package name or null)
- backgroundColor: Color? = null  (values: any Color or null)
- decorationRatio: double? = null  (values: 0.0-1.0)
- textHeightBehavior: TextHeightBehavior? = null  (values: any TextHeightBehavior or null)
- locale: Locale? = null  (values: any Locale or null)
- leading: Distribution? = null  (values: Distribution.uniform, .center, .proportional, .all)
- trailing: Distribution? = null  (values: Distribution.uniform, .center, .proportional, .all)
- caretHeight: double? = null  (values: any double or null)
- caretWidth: double? = null  (values: any double or null)
- forceStrutHeight: bool = false  (values: true, false)
- transform: TextTransform? = null  (values: TextTransform.none, .uppercase, .lowercase)
- fontVariations: List<FontVariation>? = null  (values: list of FontVariation or null)
- fontFeatures: List<FontFeature>? = null  (values: list of FontFeature or null)
================================================================================
*/

/*
================================================================================
Section 4: FontWeight – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
- index: int = 400  (values: 100, 200, 300, 400, 500, 600, 700, 800, 900)
- w100: FontWeight = FontWeight(100)  (thin)
- w200: FontWeight = FontWeight(200)  (extraLight)
- w300: FontWeight = FontWeight(300)  (light)
- w400: FontWeight = FontWeight(400)  (normal)
- w500: FontWeight = FontWeight(500)  (medium)
- w600: FontWeight = FontWeight(600)  (semiBold)
- w700: FontWeight = FontWeight(700)  (bold)
- w800: FontWeight = FontWeight(800)  (extraBold)
- w900: FontWeight = FontWeight(900)  (black)
================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
🔗 Related Widgets: Text, RichText, DefaultTextStyle, TextSpan, FontWeight, FontStyle
📝 Practice Tasks:
1. একই Text এ একসাথে bold ও italic লাগিয়ে দিন।
2. fontSize-কে 40 বাড়িয়ে দেখুন অথবাletterSpacing বাড়িয়ে দেখুন।
3. RichText ব্যবহার করে একই লাইনে ভিন্ন ভিন্ন রঙের টেক্সট লিখুন।
💡 Snippet:
```dart
TextStyle(fontSize: 20, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Colors.deepPurple)
```
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: TextStyle)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 TextStyle ]

📌 TextStyle-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - TextStyle কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `style`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `fontSize`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `fontWeight`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `fontStyle`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `decoration`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `decorationStyle`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `color`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `maxLines`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - TextStyle-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. TEXTSTYLE – API / CONFIGURATION REFERENCE
================================================================================

TextStyle:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. style: এই ফাইলে ব্যবহৃত named argument
  // 6. fontSize: এই ফাইলে ব্যবহৃত named argument
  // 7. fontWeight: এই ফাইলে ব্যবহৃত named argument
  // 8. fontStyle: এই ফাইলে ব্যবহৃত named argument
  // 9. decoration: এই ফাইলে ব্যবহৃত named argument
  // 10. decorationStyle: এই ফাইলে ব্যবহৃত named argument
  // 11. color: এই ফাইলে ব্যবহৃত named argument
  // 12. maxLines: এই ফাইলে ব্যবহৃত named argument
  // 13. overflow: এই ফাইলে ব্যবহৃত named argument
  // 14. inherit: এই ফাইলে ব্যবহৃত named argument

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
   - `TextStyle`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, backgroundColor, foregroundColor, style` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - TextStyle, TextStyle, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে TextStyle-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
