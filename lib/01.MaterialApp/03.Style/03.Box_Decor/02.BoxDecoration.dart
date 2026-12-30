// File: 02.BoxDecoration.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.BoxDecoration Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.deepPurple.shade100,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(2, 4),
              ),
            ],
          ),
          position: DecorationPosition.background,
          child: const Padding(
            padding: EdgeInsets.all(32),
            child: Text('BoxDecoration'),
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
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 DecoratedBox ]

📌 BoxDecoration-এর মূল কাজ ও ভূমিকা (Purpose of BoxDecoration):
1. উদ্দেশ্য (Purpose):
   - বক্সের রং, বর্ডার, বর্ডার রেডিয়াস, গ্র্যাডিয়েন্ট, শ্যাডো, ইমেজ ইত্যাদি সাজানো।
   - Container বা DecoratedBox এর decoration ফিল্ডে ব্যবহার করা হয়।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - color: বক্সের বেস রঙ।
   - gradient: লিনিয়ার/রেডিয়াল/সুইপ গ্র্যাডিয়েন্ট।
   - border: বক্সের চারপাশের বর্ডার।
   - borderRadius: কোণা ব dedicó (radius)।
   - boxShadow: বক্সের দিয়ে শ্যাডো/ডেপথ ইফেক্ট।
   - backgroundBlendMode: রং ও গ্র্যাডিয়েন্টের মিক্সিং মোড।
   - backgroundColor: ডেকোরেশনের ভেতরের রঙ (bg color)।
   - shape: বক্সের আকার (rectangle / circle)।
   - image: ডেকোরেশন ইমেজ (DecorationImage)।
================================================================================
*/

/*
================================================================================
Section 3: BoxDecoration – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
- color: Color? = null  (values: any Color or null)
- decorationPosition: DecorationPosition = DecorationPosition.background  (values: background, foreground)
- image: DecorationImage? = null  (values: any DecorationImage or null)
- colorFilter: ColorFilter? = null  (values: any ColorFilter or null)
- backgroundBlendMode: BlendMode? = null  (values: any BlendMode or null)
- border: Border? = null  (values: any Border or null)
- borderRadius: BorderRadius? = null  (values: any BorderRadius or null)
- boxShadow: List<BoxShadow>? = null  (values: list of BoxShadow or null)
- gradient: Gradient? = null  (values: any Gradient or null)
- backgroundColor: Color? = null  (values: any Color or null)
- shape: BoxShape = BoxShape.rectangle  (values: BoxShape.rectangle, BoxShape.circle)
- isComplex: bool = false  (values: true, false)
================================================================================
*/

/*
================================================================================
Section 4: DecoratedBox – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
- decoration: Decoration = const BoxDecoration()  (values: any Decoration)
- decorationPosition: DecorationPosition = DecorationPosition.background  (values: background, foreground)
- child: Widget? = null  (values: any Widget or null)
================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
🔗 Related Widgets: DecoratedBox, Container, BoxShadow, BorderRadius, Border, DecorationImage, Gradient
📝 Practice Tasks:
1. BoxDecoration-এ gradient + borderRadius একসাথে দিন।
2. boxShadow দিয়ে depth ইফেক্ট যোগ করুন।
3. shape: BoxShape.circle দিয়ে বক্সকে বৃত্তাকার করুন।
💡 Snippet:
```dart
BoxDecoration(
  color: Colors.blue.shade100,
  borderRadius: BorderRadius.circular(16),
  boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 8)],
)
```
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: BoxDecoration)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 BoxDecoration ]

📌 BoxDecoration-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - BoxDecoration কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `decoration`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `color`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `borderRadius`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `boxShadow`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `blurRadius`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `offset`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `position`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `padding`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - BoxDecoration-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. BOXDECORATION – API / CONFIGURATION REFERENCE
================================================================================

BoxDecoration:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. decoration: এই ফাইলে ব্যবহৃত named argument
  // 6. color: এই ফাইলে ব্যবহৃত named argument
  // 7. borderRadius: এই ফাইলে ব্যবহৃত named argument
  // 8. boxShadow: এই ফাইলে ব্যবহৃত named argument
  // 9. blurRadius: এই ফাইলে ব্যবহৃত named argument
  // 10. offset: এই ফাইলে ব্যবহৃত named argument
  // 11. position: এই ফাইলে ব্যবহৃত named argument
  // 12. padding: এই ফাইলে ব্যবহৃত named argument
  // 13. gradient: এই ফাইলে ব্যবহৃত named argument
  // 14. border: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – BOXDECORATION
================================================================================

BoxDecoration:
  // এই ফাইলে শনাক্ত companion/configuration type: BoxDecoration
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `BoxDecoration`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, backgroundColor, foregroundColor, decoration` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - BoxDecoration, BoxDecoration, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে BoxDecoration-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
