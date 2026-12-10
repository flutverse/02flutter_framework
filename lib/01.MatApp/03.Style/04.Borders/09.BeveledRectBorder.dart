// File: 09.BeveledRectBorder.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(title: const Text('09.BeveledRectBorder'), backgroundColor: Colors.deepPurple, foregroundColor: Colors.white),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 220, height: 110,
            decoration: ShapeDecoration(
              shape: const BeveledRectangleBorder(side: BorderSide(color: Colors.deepPurple, width: 3), borderRadius: BorderRadius.all(Radius.circular(20))),
              color: Colors.deepPurple.shade100,
            ),
            child: const Center(child: Text('Beveled Rectangle')),
          ),
          const SizedBox(height: 16),
          FilledButton(style: FilledButton.styleFrom(shape: const BeveledRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16)))), onPressed: () {}, child: const Text('Beveled Button')),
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
   MaterialApp ➔ Scaffold ➔ Center ➔ ShapeDecoration(shape: BeveledRectangleBorder) / Button shape

📌 BeveledRectangleBorder এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য: কোণগুলো কেটে (chamfered) bevel আকৃতি দেওয়া — rounded নয়, straight diagonal cut। Card/Button-এ industrial / engraved লুক দেয়।
2. প্যারামিটার ম্যাপিং: side = border, borderRadius = প্রতিটি corner-এর cut size (Radius.circular)। বড় radius মানে বড় cut।

💡 ছোট key points:
   - RoundedRectangleBorder হলো curve, Beveled হলো straight chamfer — একই radius value-তে লুক আলাদা।
   - MaterialApp-এ Dialog shape হিসাবে কখনো ব্যবহৃত হয়।
================================================================================
*/

/*
================================================================================
Section 3: BeveledRectangleBorder – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
const BeveledRectangleBorder({
  BorderSide side = BorderSide.none,                       // Type: BorderSide | Default: BorderSide.none | Values: BorderSide(color:, width:)
  BorderRadiusGeometry borderRadius = BorderRadius.zero,   // Type: BorderRadiusGeometry | Default: BorderRadius.zero | Values: BorderRadius.all(Radius.circular(x)), BorderRadius.only(...)
})
- borderRadius এর প্রতিটি corner Radius নির্দেশ করে chamfer এর দৈর্ঘ্য (x ও y একই হলে 45° cut)।
- Radius.elliptical(x, y) ব্যবহার করলে non-45° bevel সম্ভব।
- Inherited: dimensions = EdgeInsets.fromBorderSide(side)।
================================================================================
*/

/*
================================================================================
Section 4: Radius – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
Radius.circular(double radius)   // x == y == radius | e.g. Radius.circular(20)
Radius.elliptical(double x, double y) // আলাদা x/y | e.g. Radius.elliptical(30, 10)
const Radius.zero                // x == 0, y == 0 (শার্প corner)
- Type: Radius (dart:ui) | x: double, y: double
BorderRadius.all(Radius.circular(16)) // সব corner-এ একই radius
BorderRadius.only(topLeft: Radius.circular(20)) // নির্দিষ্ট corner
================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
```dart
const BeveledRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(24)), side: BorderSide())
// Shadow সহ: Material(shape: BeveledRectangleBorder(...), elevation: 6, child: ...)
Material(shape: BeveledRectangleBorder(borderRadius: BorderRadius.circular(20)), elevation: 8, child: ...)
```

🔗 Related Widgets: RoundedRectangleBorder, ContinuousRectangleBorder, StadiumBorder, CircleBorder, ShapeDecoration, Material

📝 Practice Tasks:
1. radius 10, 30, 50 দিয়ে chamfer size পরিবর্তন observe করুন।
2. Radius.elliptical(40, 10) ব্যবহার করে asymmetric bevel বানান।
3. একই widget-এ Beveled vs Rounded vs Continuous তুলনা করে screenshot নিন।
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: BeveledRectBorder)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 BeveledRectBorder ]

📌 BeveledRectBorder-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - BeveledRectBorder কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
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
   - BeveledRectBorder-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. BEVELEDRECTBORDER – API / CONFIGURATION REFERENCE
================================================================================

BeveledRectBorder:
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
🇧🇩 4. RELATED CONFIGURATION CLASS – BEVELEDRECTBORDER
================================================================================

BeveledRectBorder:
  // এই ফাইলে শনাক্ত companion/configuration type: BeveledRectBorder
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `BeveledRectBorder`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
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
   - BeveledRectBorder, BeveledRectBorder, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে BeveledRectBorder-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
