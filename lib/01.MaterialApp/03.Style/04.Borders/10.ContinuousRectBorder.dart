// File: 10.ContinuousRectBorder.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(title: const Text('10.ContinuousRectBorder'), backgroundColor: Colors.deepPurple, foregroundColor: Colors.white),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 220, height: 110,
            decoration: ShapeDecoration(
              shape: const ContinuousRectangleBorder(side: BorderSide(color: Colors.deepPurple, width: 3), borderRadius: BorderRadius.all(Radius.circular(28))),
              color: Colors.deepPurple.shade100,
            ),
            child: const Center(child: Text('Continuous Rectangle')),
          ),
          const SizedBox(height: 16),
          FilledButton(style: FilledButton.styleFrom(shape: const ContinuousRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20)))), onPressed: () {}, child: const Text('Continuous Button')),
        ]),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 Section 2: লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget Focused Explanation)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ ShapeDecoration(shape: ContinuousRectangleBorder) / Button shape

📌 ContinuousRectangleBorder এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য: iOS/macOS স্টাইলের smooth / squircle corner তৈরি করা — RoundedRectangleBorder এর চেয়ে বেশি natural curve, যেখানে corner tangentialভাবে shape-এর সাথে মেশে। Apple HIG অনুসরণকারী app-এ ব্যবহৃত হয়।
2. প্যারামিটার ম্যাপিং: side ও borderRadius, Rounded এর মতোই, কিন্তু curve algorithm আলাদা (smooth corner)।

💡 ছোট key points:
   - একই radius value-তে Rounded-এর চেয়ে Continuous বেশি বাঁকানো দেখায়।
   - Cupertino widgets ও Material 3 Dialog/Card-এ internal ব্যবহার আছে।
================================================================================
*/

/*
================================================================================
Section 3: ContinuousRectangleBorder – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
const ContinuousRectangleBorder({
  BorderSide side = BorderSide.none,                       // Type: BorderSide | Default: BorderSide.none
  BorderRadiusGeometry borderRadius = BorderRadius.zero,   // Type: BorderRadiusGeometry | Default: BorderRadius.zero | Values: BorderRadius.all(Radius.circular(x)), only(...)
})
- borderRadius: corner curve amount। radius বাড়ালে squircle বেশি pronounced হয়।
- TextDirection: left/right corner resolve করে (RTL-aware, BorderRadiusDirectional হলে)।
- Inherited: dimensions = EdgeInsets.fromBorderSide(side)।
================================================================================
*/

/*
================================================================================
Section 4: Radius – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
Radius.circular(double radius)        // x == y
Radius.elliptical(double x, double y) // আলাদা axes
const Radius.zero                     // 0,0
// BorderRadiusGeometry: BorderRadius (absolute) ও BorderRadiusDirectional (RTL-aware) দুটোই গ্রহণ করে
BorderRadius.all(Radius.circular(28))
BorderRadiusDirectional.only(startTop: Radius.circular(20))
================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
```dart
// iOS-style card
Material(shape: const ContinuousRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(24))), child: ...)

// Side-by-side compare
Row(children: [
  Container(decoration: ShapeDecoration(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)), color: Colors.blue)),
  Container(decoration: ShapeDecoration(shape: ContinuousRectangleBorder(borderRadius: BorderRadius.circular(30)), color: Colors.orange)),
])
```

🔗 Related Widgets: RoundedRectangleBorder, BeveledRectangleBorder, StadiumBorder, CircleBorder, ShapeDecoration, CupertinoPageScaffold

📝 Practice Tasks:
1. একই radius-এ Rounded বনাম Continuous-এর corner zoom করে পার্থক্য নোট করুন।
2. radius 0, 12, 32, 60 দিয়ে smooth curve পরিবর্তন দেখুন।
3. MaterialApp CupertinoTheme-এর সাথে Continuous ব্যবহার করে iOS look replicate করুন।
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: ContinuousRectBorder)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 ContinuousRectBorder ]

📌 ContinuousRectBorder-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - ContinuousRectBorder কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `mainAxisSize`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `width`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `height`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `decoration`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `shape`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `side`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `color`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `borderRadius`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - ContinuousRectBorder-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. CONTINUOUSRECTBORDER – API / CONFIGURATION REFERENCE
================================================================================

ContinuousRectBorder:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. mainAxisSize: এই ফাইলে ব্যবহৃত named argument
  // 6. width: এই ফাইলে ব্যবহৃত named argument
  // 7. height: এই ফাইলে ব্যবহৃত named argument
  // 8. decoration: এই ফাইলে ব্যবহৃত named argument
  // 9. shape: এই ফাইলে ব্যবহৃত named argument
  // 10. side: এই ফাইলে ব্যবহৃত named argument
  // 11. color: এই ফাইলে ব্যবহৃত named argument
  // 12. borderRadius: এই ফাইলে ব্যবহৃত named argument
  // 13. style: এই ফাইলে ব্যবহৃত named argument
  // 14. onPressed: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – CONTINUOUSRECTBORDER
================================================================================

ContinuousRectBorder:
  // এই ফাইলে শনাক্ত companion/configuration type: ContinuousRectBorder
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `ContinuousRectBorder`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
   - প্রথমে সেই উদাহরণে ব্যবহৃত minimum configuration দিয়ে শুরু করুন।

📌 B. Configuration practice
   - Section 1-এ ব্যবহৃত `File, package, backgroundColor, foregroundColor, mainAxisSize` configuration একবারে একটি করে পরিবর্তন করুন।
   - প্রতিটি পরিবর্তনের পর UI/layout/interaction-এর ফলাফল পর্যবেক্ষণ করুন।

📌 C. Parent-child / lifecycle practice
   - একই widget-কে `Padding`, `Center`, `SizedBox` বা উপযুক্ত parent-এর মধ্যে রেখে আচরণ তুলনা করুন।
   - Controller বা callback থাকলে lifecycle এবং rebuild পর্যবেক্ষণ করুন।

📌 D. Edge cases
   - ছোট ও বড় screen, empty content, দীর্ঘ content এবং nested layout-এ পরীক্ষা করুন।
   - Unbounded constraints, overflow এবং accessibility বিবেচনা করুন।

📌 G. Important Related Widgets / APIs:
   - ContinuousRectBorder, ContinuousRectBorder, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে ContinuousRectBorder-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
