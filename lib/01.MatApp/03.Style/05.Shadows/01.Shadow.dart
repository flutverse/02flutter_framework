// File: 01.Shadow.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(title: const Text('01.Shadow'), backgroundColor: Colors.deepPurple, foregroundColor: Colors.white),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Text('Text Shadow', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, shadows: [Shadow(color: Colors.deepPurple, blurRadius: 8, offset: Offset(3, 3)), Shadow(color: Colors.orange, blurRadius: 16, offset: Offset(-2, -2))])),
          const SizedBox(height: 24),
          Container(width: 200, height: 100, decoration: ShapeDecoration(shape: const RoundedRectangleBorder(), color: Colors.white, shadows: const [BoxShadow(color: Colors.black38, blurRadius: 10, offset: Offset(4, 6))]), child: const Center(child: Text('Shape Shadow'))),
          const SizedBox(height: 16),
          const Text('Multiple: sharp + soft', style: TextStyle(fontSize: 20, shadows: [Shadow(color: Colors.black54, blurRadius: 2, offset: Offset(1, 1)), Shadow(color: Colors.black26, blurRadius: 12, offset: Offset(4, 8))])),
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
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Text.style.shadows / ShapeDecoration.shadows ]

📌 Shadow এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য: Text বা Shape এর পিছনে ছায়া/গভীরতা তৈরি করা — BoxShadow এর base class। TextStyle.shadows ও ShapeDecoration.shadows-এ সরাসরি ব্যবহৃত হয়।
2. প্যারামিটার ম্যাপিং: color = ছায়ার রঙ, offset = কোন দিকে সরে যাবে, blurRadius = কতটা blur হবে।

💡 ছোট key points:
   - List<Shadow> দিয়ে multiple layer করা যায় (আগেরটা উপরে আঁকা হয়)।
   - blurRadius 0 = sharp shadow, offset 0,0 + বড় blur = glow effect।
================================================================================
*/

/*
================================================================================
Section 3: Shadow – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
const Shadow({
  Color color = const Color(0xff000000), // Type: Color | Default: black (0xff000000) | Values: any Color, opacity দিয়ে soft করা যায়
  Offset offset = Offset.zero,           // Type: Offset | Default: (0,0) | Values: Offset(x, y) logical px, +x right, +y down
  double blurRadius = 0.0,               // Type: double | Default: 0.0 (no blur) | Values: 0.0 .. ∞, বড় = বেশি diffuse
})
- lerp(a, b, t): দুটি Shadow interpolation (animation-এ ব্যবহৃত) — color, offset, blurRadius তিনটিই lerp হয়।
- == / hashCode: color+offset+blurRadius based।
================================================================================
*/

/*
================================================================================
Section 4: Color / BlurStyle – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
Color / BlurStyle companion:
- Shadow.color: Color (default black), সাধারণত Colors.black38 / black.withOpacity(0.3) ব্যবহার করা হয় soft shadow-এর জন্য।
- BlurStyle (dart:ui, BoxShadow-এর জন্য): normal (default, gaussian blur), solid, inner, outer — enum values: BlurStyle.normal, .solid, .inner, .outer
- Offset: const Offset.zero (0,0), Offset(dx, dy) — x right+, y down+।
================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
```dart
// Glow text
TextStyle(shadows: [Shadow(color: Colors.yellow, blurRadius: 20, offset: Offset.zero)])

// Layered shadow — sharp edge + soft ambient
shadows: [Shadow(color: Colors.black, blurRadius: 2, offset: Offset(1, 1)), Shadow(color: Colors.black26, blurRadius: 12, offset: Offset(4, 8))]

// Transparent color দিয়ে subtle shadow
Shadow(color: Colors.black.withOpacity(0.15), blurRadius: 24, offset: Offset(0, 8))
```

🔗 Related Widgets: BoxShadow, TextStyle, RichText, ShapeDecoration, BoxDecoration, Material elevation

📝 Practice Tasks:
1. offset (0,0) + blurRadius 20 দিয়ে glow effect তৈরি করুন।
2. ৩টি Shadow layer দিয়ে realistic elevation shadow replicate করুন।
3. AnimatedContainer-এ boxShadow animation দিয়ে hover effect বানান।
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: Shadow)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 Shadow ]

📌 Shadow-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Shadow কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `mainAxisSize`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `style`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `fontSize`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `fontWeight`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `shadows`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `color`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `blurRadius`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `offset`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - Shadow-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. SHADOW – API / CONFIGURATION REFERENCE
================================================================================

Shadow:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. mainAxisSize: এই ফাইলে ব্যবহৃত named argument
  // 6. style: এই ফাইলে ব্যবহৃত named argument
  // 7. fontSize: এই ফাইলে ব্যবহৃত named argument
  // 8. fontWeight: এই ফাইলে ব্যবহৃত named argument
  // 9. shadows: এই ফাইলে ব্যবহৃত named argument
  // 10. color: এই ফাইলে ব্যবহৃত named argument
  // 11. blurRadius: এই ফাইলে ব্যবহৃত named argument
  // 12. offset: এই ফাইলে ব্যবহৃত named argument
  // 13. height: এই ফাইলে ব্যবহৃত named argument
  // 14. width: এই ফাইলে ব্যবহৃত named argument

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
   - `Shadow`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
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
   - Shadow, TextStyle, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে Shadow-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
