import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const ClipRectPracticeApp());
}

class ClipRectPracticeApp extends StatelessWidget {
  const ClipRectPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ClipRect Widget Practice')),
        body: Center(
          child: ClipRect(
            clipBehavior: Clip.antiAlias,
            child: Container(
              width: 220,
              height: 120,
              color: Colors.deepPurple,
              child: const Text(
                "Clipped",
                style: TextStyle(fontSize: 42, color: Colors.white),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ClipRect)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ClipRect ]

📌 ClipRect-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Child widget-কে rectangular region-এ clip করা।
   - Overflowing content কাটা ফেলা।
   - Custom rectangular clipper support।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - child: Widget - যে widget clip হবে।
   - clipBehavior: Clip - clipping quality (none, hardEdge, antiAlias, antiAliasWithSaveLayer)।

3. principal বৈশিষ্ট্য (Key Features):
   - Rectangular Clipping
   - Clip Behavior Control

4. Child Relationship:
   - ClipRect একটি SingleChildRenderObjectWidget।
   - child property থাকে।

5. State Management:
   - ClipRect একটি StatelessWidget।
   - Parent rebuild হলে clip পরিবর্তিত হতে পারে।

6. গুরুত্বপূর্ণ বিষয়:
   - ClipRect constructor-এ কোনো clipper নেই। (custom clippingের জন্য ClipPath ব্যবহার করুন)
   - Clip.antiAlias smooth edges দেয়।
   - clipBehavior default ক্লাemas। (সাধারণত Clip.none)
   - CustomClipper<Rect> and Rect: companion ক্লাস-for custom rectangular clipping concept।

📌 Companion:
   - CustomClipper<Rect> - custom rectangular clipper define করার জন্য।
   - Rect - rectangular ক্লিপিং region।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Rectangular clipping বোঝা।
   - Clip behavior নির্বাচন।
   - Custom clipper ব্যবহার।
================================================================================
*/

/*
================================================================================
🇧🇩 3. CLIPRECT – API / CONFIGURATION NOTES
================================================================================

ClipRect:
  // এই topic-এর মূল API ও configuration Section 1-এর ব্যবহারের সঙ্গে মিলিয়ে দেখুন।
  // Clip-related widgets-এর ক্ষেত্রে:
  // clipper: CustomClipper<T>?
  // clipBehavior: Clip (Clip.none, Clip.hardEdge, Clip.antiAlias,
  //              Clip.antiAliasWithSaveLayer)
  // child: Widget (যেখানে constructor-এ child গ্রহণ করা হয়)
  // প্রতিটি property-এর null/default behavior সংশ্লিষ্ট constructor অনুযায়ী যাচাই করুন。
*/

/*
================================================================================
🇧🇩 4. CLIPPING CONFIGURATION – MAIN VALUES
================================================================================

// Clip:
  // Clip.none
  // Clip.hardEdge
  // Clip.antiAlias
  // Clip.antiAliasWithSaveLayer

// CustomClipper<T> (যেখানে প্রযোজ্য):
  // getClip(Size size): clipping geometry তৈরি করে
  // shouldReclip(covariant oldClipper): পুরোনো clipper-এর সঙ্গে তুলনা করে
*/

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic ClipRect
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
