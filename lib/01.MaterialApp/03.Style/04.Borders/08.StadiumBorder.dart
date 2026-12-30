// File: 08.StadiumBorder.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(title: const Text('08.StadiumBorder'), backgroundColor: Colors.deepPurple, foregroundColor: Colors.white),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          FilledButton(
            style: FilledButton.styleFrom(shape: const StadiumBorder(side: BorderSide(color: Colors.deepPurple, width: 2))),
            onPressed: () {}, child: const Text('Stadium Button'),
          ),
          const SizedBox(height: 16),
          Container(width: 220, height: 80, decoration: ShapeDecoration(shape: const StadiumBorder(), color: Colors.deepPurple.shade100), child: const Center(child: Text('Pill / Stadium shape'))),
          const SizedBox(height: 16),
          FilledButton(
            style: FilledButton.styleFrom(shape: const StadiumBorder()),
            onPressed: () {}, child: const Text('Default Stadium'),
          ),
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
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 FilledButton.styleFrom(shape: StadiumBorder) / ShapeDecoration ]

📌 StadiumBorder এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য: Pill / capsule আকৃতি তৈরি করা — ছোট side গুলো semicircular, লম্বা side গুলো straight। Material Button-এর ডিফল্ট shape এটাই (Material 2/3)।
2. প্যারামিটার ম্যাপিং: শুধু side parameter আছে; radius = min(width, height) / 2 auto-calculated, manual radius দেওয়ার দরকার নেই।

💡 ছোট key points:
   - width == height হলে এটি CircleBorder এর মতো দেখায়।
   - Chip, Button, SearchBar, SegmentedButton এর জন্য ডিফল্ট ব্যবহৃত হয়।
================================================================================
*/

/*
================================================================================
Section 3: StadiumBorder – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
StadiumBorder({
  BorderSide side = BorderSide.none,  // Type: BorderSide | Default: BorderSide.none | Values: BorderSide(color:, width:, style: solid/none)
})
- কোনো radius parameter নেই; দুই প্রান্তের radius = short side / 2।
- Inherited: ShapeBorder.dimensions = EdgeInsets.fromBorderSide(side) (border width অনুযায়ী padding/inset)।
- TextDirection প্রভাব নেই — shape সম্পূর্ণ symmetric।
================================================================================
*/

/*
================================================================================
Section 4: BorderSide – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
BorderSide({
  Color color = const Color(0xff000000), // Default: black
  double width = 1.0,                     // Default: 1.0
  BorderStyle style = BorderStyle.solid,  // Values: solid, none
})
const BorderSide.none = BorderSide(width: 0.0, style: BorderStyle.none)
const BorderSide.strokeAlignInside = -1.0 | strokeAlignCenter = 0.0 | strokeAlignOutside = 1.0
ShapeBorder side-তে dashed/dotted কাজ করে না — শুধু solid/none।
================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
```dart
// Pill button via styleFrom
ElevatedButton(style: ElevatedButton.styleFrom(shape: const StadiumBorder()), onPressed: () {}, child: const Text('Tap'))

// Stadium chip
Chip(shape: const StadiumBorder(side: BorderSide(color: Colors.grey)), label: const Text('Chip'))

// Compare: RoundedRectangleBorder(radius: 999) vs StadiumBorder একই ফল, কিন্তু Stadium responsive
```

🔗 Related Widgets: CircleBorder, RoundedRectangleBorder, Chip, FilledButton, SearchBar, SegmentedButton

📝 Practice Tasks:
1. একই আকারের Container-এ StadiumBorder, CircleBorder, RoundedRectangleBorder(radius: 40) তুলনা করুন।
2. side width 0, 2, 6 পরিবর্তন করে inner content padding/shrink লক্ষ্য করুন।
3. MaterialApp theme-এ FilledButtonThemeData(shape: StadiumBorder) সেট করে global করুন।
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: StadiumBorder)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 StadiumBorder ]

📌 StadiumBorder-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - StadiumBorder কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `mainAxisSize`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `style`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `shape`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `side`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `color`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `width`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `onPressed`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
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
   - StadiumBorder-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. STADIUMBORDER – API / CONFIGURATION REFERENCE
================================================================================

StadiumBorder:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. mainAxisSize: এই ফাইলে ব্যবহৃত named argument
  // 6. style: এই ফাইলে ব্যবহৃত named argument
  // 7. shape: এই ফাইলে ব্যবহৃত named argument
  // 8. side: এই ফাইলে ব্যবহৃত named argument
  // 9. color: এই ফাইলে ব্যবহৃত named argument
  // 10. width: এই ফাইলে ব্যবহৃত named argument
  // 11. onPressed: এই ফাইলে ব্যবহৃত named argument
  // 12. height: এই ফাইলে ব্যবহৃত named argument
  // 13. decoration: এই ফাইলে ব্যবহৃত named argument
  // 14. points: এই ফাইলে ব্যবহৃত named argument

  // নোট:
  // উপরের তালিকাটি এই ফাইলে শনাক্ত হওয়া configuration-কে নির্দেশ করে।
  // এটি Flutter SDK-এর সম্পূর্ণ constructor signature দাবি করে না।
  // Required positional arguments, inherited members এবং version-specific
  // parameters জানতে সংশ্লিষ্ট Flutter API documentation দেখুন।

================================================================================
🇧🇩 4. RELATED CONFIGURATION CLASS – STADIUMBORDER
================================================================================

StadiumBorder:
  // এই ফাইলে শনাক্ত companion/configuration type: StadiumBorder
  // এর property set সংশ্লিষ্ট SDK class-এর উপর নির্ভরশীল।
  // সাধারণত style, behavior, controller, delegate বা theme class
  // মূল widget/topic-এর আচরণ কনফিগার করে।
  // Section 1-এ companion object থাকলে সেটির property-গুলো পরিবর্তন করে পরীক্ষা করুন。

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic use
   - `StadiumBorder`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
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
   - StadiumBorder, StadiumBorder, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে StadiumBorder-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
