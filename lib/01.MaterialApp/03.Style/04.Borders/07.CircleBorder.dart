// File: 07.CircleBorder.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(title: const Text('07.CircleBorder'), backgroundColor: Colors.deepPurple, foregroundColor: Colors.white),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 160, height: 160, decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.deepPurple)),
          const SizedBox(height: 16),
          FilledButton(
            style: FilledButton.styleFrom(shape: const CircleBorder(side: BorderSide(color: Colors.deepPurple, width: 2)), padding: const EdgeInsets.all(28)),
            onPressed: () {},
            child: const Text('CircleBorder'),
          ),
          const SizedBox(height: 16),
          Container(width: 180, height: 100, decoration: ShapeDecoration(color: Colors.deepPurple.shade100, shape: const CircleBorder(side: BorderSide(color: Colors.deepPurple, width: 3))), child: const Center(child: Text('ShapeDecoration + CircleBorder'))),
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
   MaterialApp ➔ Scaffold ➔ Center ➔ Container decoration / DecoratedBox / Button.styleFrom(shape:)

📌 CircleBorder -এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য: কোনো widget কে 완벽한 বৃত্ত (circle) আকৃতি দেওয়া। BoxShape.circle এর সবচেয়ে বড় radius এর সমান oval হয়, কিন্তু CircleBorder সবসময় পূর্ণ circle clip করে — width > height হলেও ellipse হয় না।
2. প্যারামিটার ম্যাপিং: side দিয়ে border রঙ/প্রস্থ নির্ধারিত, eccentricity দিয়ে circle থেকে সামান্য oval বানানো যায় (0 = perfect circle, 1 = rectangle-like squircle)।

💡 ছোট key points:
   - ShapeDecoration এর shape হিসাবে বা Material/FilledButton shape হিসাবে ব্যবহার।
   - Circle avatar, icon button, FAB এর জন্য উপযুক্ত।
================================================================================
*/

/*
================================================================================
Section 3: CircleBorder – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
CircleBorder({
  BorderSide side = BorderSide.none,   // Type: BorderSide | Default: BorderSide.none | Values: BorderSide(color:, width:, style:)
  double eccentricity = 0.0,            // Type: double | Default: 0.0 | Values: 0.0 (perfect circle) .. 1.0 (almost rectangle)
})
- side: বৃত্তের border। BorderSide.none হলে কোনো border নেই (width 0, transparent)।
- eccentricity: 0 হলে circle, বাড়ালে corners বেশি squarish হয়।
- কোনো radius parameter নেই — radius সম্পূর্ণ rect size থেকে auto-computed।
- Inherited ShapeBorder: BorderSide? borderSide, BorderRadius? getOuterPath... (side getter)
================================================================================
*/

/*
================================================================================
Section 4: BorderSide – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
BorderSide({
  Color color = const Color(0xff000000), // Type: Color | Default: black | Values: any Color
  double width = 1.0,                     // Type: double | Default: 1.0 logical px | Values: 0.0 .. ∞
  BorderStyle style = BorderStyle.solid,  // Type: enum | Values: solid, none
})
const BorderSide.none = BorderSide(width: 0.0, style: BorderStyle.none)  // কোনো border নেই
const BorderSide.strokeAlignInside = -1.0                                  // stroke পুরোপুরি ভেতরে
const BorderSide.strokeAlignCenter = 0.0                                   // stroke মাঝে (half in/half out)
const BorderSide.strokeAlignOutside = 1.0                                  // stroke পুরোপুরি বাইরে
// Note: BorderStyle শুধু solid/none সমর্থন করে এখানে (dashed ইত্যাদি ShapeBorder side-এ কাজ করে না)
================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
```dart
// Circle avatar button
IconButton(style: IconButton.styleFrom(shape: const CircleBorder(side: BorderSide(color: Colors.deepPurple, width: 2))), icon: const Icon(Icons.person), onPressed: () {})

// Perfect circle container even when not square
Container(width: 200, height: 100, decoration: ShapeDecoration(shape: const CircleBorder(), color: Colors.orange)) // ellipse-like clamp

// Eccentricity trick — squircle
ShapeDecoration(shape: const CircleBorder(eccentricity: 0.7), color: Colors.teal)
```

🔗 Related Widgets: BoxShape.circle, StadiumBorder, RoundedRectangleBorder, ClipOval, CircleAvatar, FloatingActionButton

📝 Practice Tasks:
1. 200x100 Container কে CircleBorder দিয়ে দেখুন — circle না ellipse হয় debugPaintSizeEnabled দিয়ে verify করুন।
2. eccentricity 0.0, 0.5, 1.0 পরিবর্তন করে পার্থক্য লক্ষ্য করুন।
3. CircleBorder(side: BorderSide(width: 4)) ব্যবহার করে FAB আকৃতি বদলান।
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: CircleBorder)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 CircleBorder ]

📌 CircleBorder-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - CircleBorder কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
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
   - `color`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `style`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `side`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - CircleBorder-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. CIRCLEBORDER – API / CONFIGURATION REFERENCE
================================================================================

CircleBorder:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. mainAxisSize: এই ফাইলে ব্যবহৃত named argument
  // 6. width: এই ফাইলে ব্যবহৃত named argument
  // 7. height: এই ফাইলে ব্যবহৃত named argument
  // 8. decoration: এই ফাইলে ব্যবহৃত named argument
  // 9. shape: এই ফাইলে ব্যবহৃত named argument
  // 10. color: এই ফাইলে ব্যবহৃত named argument
  // 11. style: এই ফাইলে ব্যবহৃত named argument
  // 12. side: এই ফাইলে ব্যবহৃত named argument
  // 13. padding: এই ফাইলে ব্যবহৃত named argument
  // 14. onPressed: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – CIRCLEBORDER
================================================================================

CircleBorder:
  // এই ফাইলে শনাক্ত companion/configuration type: CircleBorder
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `CircleBorder`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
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
   - CircleBorder, CircleBorder, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে CircleBorder-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
