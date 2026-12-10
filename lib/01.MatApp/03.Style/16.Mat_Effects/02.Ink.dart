import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const InkPracticeApp());
}

class InkPracticeApp extends StatelessWidget {
  const InkPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Ink Widget Practice')),
        body: Center(
          child: Material(
            child: Ink(
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              width: 200,
              height: 100,
              padding: const EdgeInsets.all(16),
              child: const Center(child: Text("Ink background")),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Ink)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ Material ➔ [ 🎯 Ink ]

📌 Ink-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Material-এর মধ্যে decoration আঁকার জন্য Ink ব্যবহার করা।
   - Ink splash/ripple decoration প্রদান করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - decoration: Decoration - ink decoration।
   - width/height: double - আকার।
   - padding: EdgeInsetsGeometry - padding।
   - child: Widget - child widget।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Ink Decoration
   - Ink Splash
   - Material Integration

4. Child Relationship:
   - Ink একটি SingleChildRenderObjectWidget।
   - child প্রদান করা যায়।

5. State Management:
   - Ink একটি StatelessWidget।

6. গুরুত্বপূর্ণ বিষয়:
   - Material parent প্রয়োজন।
   - InkResponse/InkWell-এর ink splash এখানে আঁকা হয়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Ink decoration বোঝা।
   - Material-এর মধ্যে ink ব্যবহার।

================================================================================
🇧🇩 3. INK – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Ink(
  // 1. decoration
  // Type: Decoration?
  // Default: null
  decoration: null,

  // 2. width
  // Type: double?
  // Default: null
  width: null,

  // 3. height
  // Type: double?
  // Default: null
  height: null,

  // 4. padding
  // Type: EdgeInsetsGeometry?
  // Default: null
  padding: null,

  // 5. margin
  // Type: EdgeInsetsGeometry?
  // Default: null
  margin: null,

  // 6. color
  // Type: Color?
  // Default: null
  color: null,

  // 7. child
  // Type: Widget?
  // Default: null
  child: null,
);

================================================================================
🇧🇩 4. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic Ink
Material(child: Ink(child: Text("Hello")));

📌 B. Ink with Decoration
Ink(decoration: BoxDecoration(color: Colors.blue), child: Text("Ink"));

📌 C. Important Related Widgets:
   - Ink
   - Material
   - InkWell
   - InkResponse

📌 D. Practice Tasks:
   1. Create Ink with BoxDecoration.
   2. Set width/height.
   3. Add padding.
   4. Nest inside Material.

================================================================================
*/

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic Ink
   - Section 1-এর example রান করে clipping boundary পর্যবেক্ষণ করুন।

📌 B. Clip behavior comparison
   - Clip.none, Clip.hardEdge এবং Clip.antiAlias তুলনা করুন।
   - জটিল painting থাকলে Clip.antiAliasWithSaveLayer-এর প্রভাব দেখুন।

📌 C. Custom geometry
   - CustomClipper<Path> দিয়ে circle, rounded shape অথবা custom path তৈরি করুন।
   - Widget-এর size বদলালে clip geometry ঠিক থাকে কি না যাচাই করুন।

📌 D. Performance
   - অপ্রয়োজনীয় clipping এড়িয়ে চলুন।
   - বড় subtree-তে saveLayer-এর সম্ভাব্য performance cost বিবেচনা করুন।

📌 G. Important Related APIs:
   - Clip, CustomClipper, ClipPath, ClipRect, ClipRRect, ClipOval, Path, Canvas

📌 H. Practice Tasks:
   1. চার ধরনের Clip behavior পরীক্ষা করুন।
   2. Child-এর আকার parent-এর বাইরে নিয়ে clipping পর্যবেক্ষণ করুন।
   3. CustomClipper দিয়ে বৃত্তাকার clip তৈরি করুন।
   4. Responsive size-এ clipping geometry ঠিক রাখুন।
   5. ClipRect ও ClipRRect-এর পার্থক্য লিখুন।
   6. Anti-aliasing-এর visual difference তুলনা করুন।
   7. Card/avatar design-এ clipping ব্যবহার করুন।
*/
