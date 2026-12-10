// File: 05.TextDecorStyle.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('05.TextDecorStyle Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text('Solid', style: TextStyle(decoration: TextDecoration.underline, decorationStyle: TextDecorationStyle.solid, fontSize: 24)),
            Text('Double', style: TextStyle(decoration: TextDecoration.underline, decorationStyle: TextDecorationStyle.double, fontSize: 24)),
            Text('Dotted', style: TextStyle(decoration: TextDecoration.underline, decorationStyle: TextDecorationStyle.dotted, fontSize: 24)),
            Text('Dashed', style: TextStyle(decoration: TextDecoration.underline, decorationStyle: TextDecorationStyle.dashed, fontSize: 24)),
            Text('Wavy', style: TextStyle(decoration: TextDecoration.underline, decorationStyle: TextDecorationStyle.wavy, fontSize: 24)),
          ],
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

📌 TextDecorationStyle-এর মূল কাজ ও ভূমিকা (Purpose of TextDecorationStyle):
1. উদ্দেশ্য (Purpose):
   - টেক্সট ডেকোরেশন রেখার ধরন (solid, double, dotted, dashed, wavy) সাজানো।
   - underline/overline/lineThrough রেখার ভিজ্যুয়াল স্টাইল নির্ধারণ করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - solid: একটি অবিচ্ছিন্ন রেখা (ডিফল্ট)।
   - double: দুটি সমান্তরাল রেখা।
   - dotted: দ 시장 ক deu গাছের মতো ডট রেখা।
   - dashed: দ 시장 ক deu গাছের মতো ড্যাশ রেখা।
   - wavy: তরঙ্গাকার রেখা।
================================================================================
*/

/*
================================================================================
Section 3: TextDecorationStyle – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
- solid: static const TextDecorationStyle = TextDecorationStyle._(0)  (continuous line)
- double: static const TextDecorationStyle = TextDecorationStyle._(1)  (two parallel lines)
- dotted: static const TextDecorationStyle = TextDecorationStyle._(2)  (dotted line)
- dashed: static const TextDecorationStyle = TextDecorationStyle._(3)  (dashed line)
- wavy: static const TextDecorationStyle = TextDecorationStyle._(4)  (wavy line)
================================================================================
*/

/*
================================================================================
Section 4: TextStyle – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
- inherit: bool = true
- color: Color? = null
- fontSize: double? = null
- fontWeight: FontWeight? = null
- fontStyle: FontStyle? = null
- letterSpacing: double? = null
- decoration: TextDecoration? = null
- decorationColor: Color? = null
- decorationStyle: TextDecorationStyle? = null
- decorationThickness: double? = null
- backgroundColor: Color? = null
- shadows: List<Shadow>? = null
- height: double? = null
- locale: Locale? = null
- fontFamily: String? = null
- transform: TextTransform? = null
================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
🔗 Related Widgets: Text, TextStyle, TextDecoration, RichText, DefaultTextStyle
📝 Practice Tasks:
1. underline এর साथ TextDecorationStyle.wavy ব্যবহার করুন।
2. dotted স্টাইলের রেখা তৈরি করুন।
3. decorationColor-এ লাল রঙ দিয়ে দাগ টানুন।
💡 Snippet:
```dart
TextStyle(decoration: TextDecoration.underline, decorationStyle: TextDecorationStyle.wavy, decorationColor: Colors.deepPurple)
```
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: TextDecorStyle)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 TextDecorStyle ]

📌 TextDecorStyle-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - TextDecorStyle কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `mainAxisAlignment`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `style`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `decoration`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `decorationStyle`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `fontSize`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `solid`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `double`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `dotted`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - TextDecorStyle-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. TEXTDECORSTYLE – API / CONFIGURATION REFERENCE
================================================================================

TextDecorStyle:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. mainAxisAlignment: এই ফাইলে ব্যবহৃত named argument
  // 6. style: এই ফাইলে ব্যবহৃত named argument
  // 7. decoration: এই ফাইলে ব্যবহৃত named argument
  // 8. decorationStyle: এই ফাইলে ব্যবহৃত named argument
  // 9. fontSize: এই ফাইলে ব্যবহৃত named argument
  // 10. solid: এই ফাইলে ব্যবহৃত named argument
  // 11. double: এই ফাইলে ব্যবহৃত named argument
  // 12. dotted: এই ফাইলে ব্যবহৃত named argument
  // 13. dashed: এই ফাইলে ব্যবহৃত named argument
  // 14. wavy: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – TEXTDECORSTYLE
================================================================================

TextDecorStyle:
  // এই ফাইলে শনাক্ত companion/configuration type: TextDecorStyle
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `TextDecorStyle`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, backgroundColor, foregroundColor, mainAxisAlignment` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - TextDecorStyle, TextDecorStyle, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে TextDecorStyle-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
