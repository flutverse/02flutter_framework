// File: 01.Gradient.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.Gradient Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Container(
          width: 260,
          height: 160,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.orange],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Center(
            child: Text(
              "Gradient",
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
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
   MaterialApp ➔ Scaffold ➔ Center ➔ Container decoration: gradient

📌 Gradient-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য: Linear, radial ও sweep gradient দিয়ে smooth color transition তৈরি করা।
   - Linear: একটি দিক থেকে অন্যটি দিকে রঙের ধীরে ধীরে ভরতর (smooth) ভরতর (smooth) রঙ বদলেয় (color transition)
   - Radial: কেন্দ্র থেকে বাহিরে রঙ বদলেয় (center to edge)
   - Sweep: কুচি থেকে শুরু করে ঘুরে বাজে রঙ বদলেয় (clockwise/counterclockwise)

2. প্যারামিটার ম্যাপিং:
   - colors: রঙের তালিকা (List<Color>), মাঝখানে ২-৪ রঙের জন্য সাধারণ
   - begin: শুরু অবস্থান (Alignment, Rect)
   - end: শেষ অবস্থান (Alignment, Rect)
   - spreadFactor: প্রস্পর ফ্যাক্টর (যদি negative, gradient start/end দিকের বিপরীত হয়)
   - transform: রঙের রূপান্তর (নিম্নে নিম্নে, ঘুরানো, স্কেলিং) — শুধুমাত্র LinearGradient-তে
================================================================================
*/

/*
================================================================================
Section 3: LinearGradient – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
LinearGradient({
  List<Color> colors = const [Colors.blue, Colors.red],
  AlignmentGeometry? begin = Alignment.topLeft,
  AlignmentGeometry? end = Alignment.bottomRight,
  double spreadFactor = 0.0,
  Matrix4? transform,  // only for LinearGradient
})
- colors: রঙের তালিকা, ২-৪ টি রঙের জন্য সাধারণ (3-4 টি রঙের জন্য গুণমানের জন্য)
- begin/end: শুরু ও শেষ অবস্থান, ডিফল্টে topLeft থেকে bottomRight
- spreadFactor: 0.0 = no spread, 1.0 = full spread, -1.0 = reversed spread
- transform: মৌলিক-মৌলিক রূপান্তর (যায় য়ে য়ে য়ে বদলেয়)
================================================================================
*/

/*
================================================================================
Section 4: RadialGradient – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
RadialGradient({
  List<Color> colors = const [Colors.blue, Colors.red],
  AlignmentGeometry? center = Alignment.center,
  double radius = 1.0,  // 0.0 = center only, 1.0 = full container, >1.0 = outside
  Matrix4? transform,   // only for RadialGradient
})
- center: রঙের কেন্দ্র অবস্থান (center, topLeft, etc.)
- radius: কেন্দ্র থেকে বাহিরে রঙ বদলেয়ের দূরত্ব (0.0 = center only, 1.0 = full container)
- transform: রঙের রূপান্তর (রেডিয়াল-রাঙিক, ত্রিকোণমাত্রিক) — রেডিয়াল-রাঙিকে মৌলিক-মৌলিক রূপান্তরও ব্যবহার করা যায়
================================================================================
*/

/*
================================================================================
Section 5: SweepGradient – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
SweepGradient({
  List<Color> colors = const [Colors.blue, Colors.red],
  AlignmentGeometry? startAngle = Alignment.top,
  AlignmentGeometry? endAngle = Alignment.top,
  bool clockwise = true,  // শুরু থেকে শেষ পর্যন্ত ঘুরানো (clockwise = true, counterclockwise = false)
})
- startAngle/endAngle: শুরু ও শেষ অবস্থান (AngleGeometry, যেমন top, right, bottom, left, topLeft, etc.)
- clockwise: শুরু থেকে শেষ পর্যন্ত ঘুরানো (true = top থেকে শুরু করে ঘুরে বাজে, false = বিপরীত)
- startAngle ও endAngle একই হতে পারে (এই ক্ষেত্রে 360° ঘুরানো) — কিন্তু colors-তে ২টি রঙের মধ্যে ১টি রঙের বেশি হতে পারে না
================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
🔗 Related Widgets: Container, LinearGradient, RadialGradient, SweepGradient, ShaderMask, ColorFiltered, GradientMask
📝 Practice Tasks:
1. LinearGradient-এ begin: Alignment.top, end: Alignment.bottom, colors: [Colors.red, Colors.yellow, Colors.green] ব্যবহার করুন।
2. RadialGradient-এ center: Alignment.bottomRight, radius: 0.8, colors: [Colors.purple, Colors.orange] সেট করুন।
3. SweepGradient-এ startAngle: Alignment.topLeft, endAngle: Alignment.bottomRight, clockwise: false ব্যবহার করুন।
💡 Snippet:
```dart
Container(decoration: BoxDecoration(
  gradient: const LinearGradient(
    colors: [Colors.red, Colors.yellow, Colors.green],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  ),
))
```
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: Gradient)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 Gradient ]

📌 Gradient-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Gradient কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `width`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `height`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `decoration`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `gradient`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `colors`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `begin`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `end`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `style`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - Gradient-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. GRADIENT – API / CONFIGURATION REFERENCE
================================================================================

Gradient:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. width: এই ফাইলে ব্যবহৃত named argument
  // 6. height: এই ফাইলে ব্যবহৃত named argument
  // 7. decoration: এই ফাইলে ব্যবহৃত named argument
  // 8. gradient: এই ফাইলে ব্যবহৃত named argument
  // 9. colors: এই ফাইলে ব্যবহৃত named argument
  // 10. begin: এই ফাইলে ব্যবহৃত named argument
  // 11. end: এই ফাইলে ব্যবহৃত named argument
  // 12. style: এই ফাইলে ব্যবহৃত named argument
  // 13. color: এই ফাইলে ব্যবহৃত named argument
  // 14. fontSize: এই ফাইলে ব্যবহৃত named argument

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
   - `Gradient`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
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
   - Gradient, BoxDecoration, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে Gradient-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
