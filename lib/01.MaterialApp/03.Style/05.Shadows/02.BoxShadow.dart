// File: 02.BoxShadow.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(title: const Text('02.BoxShadow'), backgroundColor: Colors.deepPurple, foregroundColor: Colors.white),
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          _card('Single shadow', const [BoxShadow(color: Colors.black38, blurRadius: 14, offset: Offset(4, 6))]),
          const SizedBox(height: 20),
          _card('Layered shadow', const [BoxShadow(color: Colors.black54, blurRadius: 2, offset: Offset(1, 1)), BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(4, 8)), BoxShadow(color: Colors.deepPurple, blurRadius: 20, offset: Offset(0, 10))]),
          const SizedBox(height: 20),
          _card('Spread + inset-like', const [BoxShadow(color: Colors.orange, blurRadius: 8, spreadRadius: 4, offset: Offset(0, 4))]),
        ]),
      ),
    ),
  );
  Widget _card(String label, List<BoxShadow> shadows) => Container(
        width: 220, height: 90,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: shadows),
        child: Center(child: Text(label)),
      );
}

/*
================================================================================
🇧🇩 Section 2: লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget Focused Explanation)
================================================================================
📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ Container(decoration: BoxDecoration(boxShadow:))

📌 BoxShadow এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য: Box/Container এর পিছনে বাস্তবসম্মত ছায়া (elevation) তৈরি করা — Material elevation-এর manual version। Shadow class কে extend করে spreadRadius ও blurStyle যোগ করা হয়েছে।
2. প্যারামিটার ম্যাপিং: color/offset/blurRadius (Shadow থেকে) + spreadRadius (ছায়া কতটা বাইরে ছড়াবে) + blurStyle (blur এর ধরন)।

💡 ছোট key points:
   - boxShadow paint হওয়ার জন্য parent-এ জায়গা থাকতে হবে, নাহলে clip হয়ে যাবে।
   - একাধিক BoxShadow list-এ একসাথে দেওয়া যায় — layered realistic shadow-এর জন্য।
================================================================================
*/

/*
================================================================================
Section 3: BoxShadow – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================
const BoxShadow({
  Color color = const Color(0xff000000), // Type: Color | Default: black | Values: any Color (opacity কমালে হালকা ছায়া)
  Offset offset = Offset.zero,           // Type: Offset | Default: (0,0) | Values: Offset(x,y); (0,4) মানে নিচে
  double blurRadius = 0.0,               // Type: double | Default: 0.0 | Values: 0..∞, বড় = বেশি ছড়ানো/soft
  double spreadRadius = 0.0,             // Type: double | Default: 0.0 | Values: negative = ছোট ছায়া, positive = বড় ছায়া
  BlurStyle blurStyle = BlurStyle.normal,// Type: BlurStyle enum | Default: normal | Values: normal, solid, inner, outer
})
// Inherited from Shadow: color, offset, blurRadius
================================================================================
*/

/*
================================================================================
Section 4: BlurStyle / Color – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
BlurStyle (dart:ui enum):
- normal: gaussian blur (default, সবচেয়ে common)
- solid: offset অনুযায়ী solid colour, blur নেই
- inner: ভেতরের দিকে blur (inset shadow effect)
- outer: বাইরের দিকে blur (normal-এর মতো কিন্তু edge handling আলাদা)

Color companion:
- Color(0xFF000000) = opaque black | Colors.black38 = 38% opacity black
- withOpacity(0.2) দিয়ে Material elevation অনুযায়ী হালকা shadow করা হয়
================================================================================
*/

/*
================================================================================
Section 5: EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
```dart
// Material-like elevation 4
boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.14), blurRadius: 8, offset: Offset(0, 2)), BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 2, offset: Offset(0, 1))]

// Colored glow
boxShadow: [BoxShadow(color: Colors.deepPurple.withOpacity(0.5), blurRadius: 20, spreadRadius: 2)]

// Neumorphism-ish (light + dark)
boxShadow: [BoxShadow(color: Colors.white, blurRadius: 8, offset: Offset(-4, -4)), BoxShadow(color: Colors.grey.shade400, blurRadius: 8, offset: Offset(4, 4))]
```

🔗 Related Widgets: Shadow, BoxDecoration, Material, PhysicalModel, ClipRRect (shadow clip এড়াতে)

📝 Practice Tasks:
1. spreadRadius -10, 0, 10 পরিবর্তন করে shadow size দেখুন।
2. Material elevation 0, 4, 12, 24 এর সাথে BoxShadow manual তুলনা করুন।
3. AnimatedContainer hover-এ shadow লাল→সবুজ animation করুন।
================================================================================
*/

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Topic: BoxShadow)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ ... ➔ [ 🎯 BoxShadow ]

📌 BoxShadow-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - BoxShadow কী সমস্যা সমাধান করে এবং Flutter UI-তে কোথায় ব্যবহার হয় তা বোঝা।
   - প্রয়োজনীয় parent/child constraints, layout বা interaction-এর সঙ্গে এর সম্পর্ক বোঝা।
   - সাধারণ ব্যবহার, গুরুত্বপূর্ণ configuration এবং edge case শনাক্ত করা।

2. প্যারামিটার / কনফিগারেশন ম্যাপিং (Parameter Mapping):
   - `File`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `package`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `backgroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `foregroundColor`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `mainAxisSize`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `color`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `blurRadius`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `offset`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `height`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `spreadRadius`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `width`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।
   - `decoration`: এই ফাইলে ব্যবহৃত named argument; এর কাজ সংশ্লিষ্ট constructor/API অনুযায়ী বুঝতে হবে।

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
   - BoxShadow-এর উদ্দেশ্য ও সঠিক ব্যবহারের ক্ষেত্র ব্যাখ্যা করতে পারা।
   - Section 1-এর runnable example থেকে গুরুত্বপূর্ণ configuration শনাক্ত করা।
   - Parent constraints, state এবং lifecycle-এর প্রভাব বুঝতে পারা।
   - বাস্তব responsive application-এ উপযুক্তভাবে ব্যবহার করতে পারা。

================================================================================
🇧🇩 3. BOXSHADOW – API / CONFIGURATION REFERENCE
================================================================================

BoxShadow:
  // 1. File: এই ফাইলে ব্যবহৃত named argument
  // 2. package: এই ফাইলে ব্যবহৃত named argument
  // 3. backgroundColor: এই ফাইলে ব্যবহৃত named argument
  // 4. foregroundColor: এই ফাইলে ব্যবহৃত named argument
  // 5. mainAxisSize: এই ফাইলে ব্যবহৃত named argument
  // 6. color: এই ফাইলে ব্যবহৃত named argument
  // 7. blurRadius: এই ফাইলে ব্যবহৃত named argument
  // 8. offset: এই ফাইলে ব্যবহৃত named argument
  // 9. height: এই ফাইলে ব্যবহৃত named argument
  // 10. spreadRadius: এই ফাইলে ব্যবহৃত named argument
  // 11. width: এই ফাইলে ব্যবহৃত named argument
  // 12. decoration: এই ফাইলে ব্যবহৃত named argument
  // 13. borderRadius: এই ফাইলে ব্যবহৃত named argument
  // 14. boxShadow: এই ফাইলে ব্যবহৃত named argument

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
   - `BoxShadow`-এর মূল ব্যবহার এই ফাইলের Section 1-এর runnable example-এ দেখানো হয়েছে।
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
   - BoxShadow, BoxDecoration, BuildContext, LayoutBuilder, StatefulWidget
   - Padding
   - SizedBox
   - Center
   - LayoutBuilder

📌 H. Practice Tasks:
   1. Section 1-এর উদাহরণটি রান করে BoxShadow-এর মূল কাজ নিজের ভাষায় লিখুন।
   2. Section 1-এ ব্যবহৃত প্রতিটি named argument আলাদা করে পরিবর্তন করুন।
   3. একই উদাহরণ ছোট ও বড় screen-এ পরীক্ষা করুন।
   4. উপযুক্ত parent widget দিয়ে nesting পরিবর্তন করে ফলাফল তুলনা করুন।
   5. Empty, long এবং boundary-case input দিয়ে পরীক্ষা করুন।
   6. প্রযোজ্য হলে state, callback বা controller lifecycle যাচাই করুন।
   7. বাস্তব application-এর একটি ছোট use case তৈরি করুন এবং accessibility/performance পরীক্ষা করুন।

================================================================================
*/
