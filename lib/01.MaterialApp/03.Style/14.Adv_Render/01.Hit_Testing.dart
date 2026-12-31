import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.Hit Testing Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => debugPrint('Hit!'),
          child: Container(
            width: 240,
            height: 140,
            color: Colors.deepPurple,
            child: const Center(
              child: Text('Tap anywhere', style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: GestureDetector / HitTestBehavior)
================================================================================

📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 GestureDetector (behavior: HitTestBehavior) ]

📌 GestureDetector-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - Hit testing নিয়ন্ত্রণ করা (কোন widget ট্যাপ ইভেন্ট গ্রহণ করবে)।
   - HitTestBehavior enum-এর মাধ্যমে ট্যাপ এলাকা নির্ধারণ করা।

2. প্যারামিটার ম্যাপিং:
   - behavior: HitTestBehavior - opaque/translucent/deferToChild।
   - onTap: VoidCallback? - ট্যাপ কলব্যাক।
   - child: Widget? - child widget।

3. প্রধান বৈশিষ্ট্য:
   - HitTestBehavior.opaque: child hit না করলেও নিজে hit-test target হতে পারে।
   - HitTestBehavior.translucent: নিজে hit হয় এবং visually behind target-গুলোকেও hit-test-এ অংশ নিতে দেয়।
   - HitTestBehavior.deferToChild: child hit হলে তবেই এই detector hit হয়।

4. Child Relationship:
   - GestureDetector একটি StatelessWidget; এটি gesture recognizer configuration তৈরি করে।

5. State Management:
   - StatelessWidget; parent rebuild-এ পরিবর্তিত হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - opaque ব্যবহার করলে empty Container-এও ট্যাপ কাজ করে।

📌 শেখার লক্ষ্য:
   - HitTestBehavior enum বোঝা।
   - GestureDetector behavior প্যারামিটার ব্যবহার করা।
================================================================================



================================================================================
🇧🇩 3. GESTUREDETECTOR – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================


// GestureDetector(
//   behavior: HitTestBehavior.deferToChild, // default
//   onTap: null,
//   onDoubleTap: null,
//   onLongPress: null,
//   child: null,
// );


================================================================================
🇧🇩 4. HITTESTBEHAVIOR – ENUM VALUES
================================================================================


// enum HitTestBehavior {
//   deferToChild,  // default: child থাকলে hit, না থাকলে নয়
//   opaque,        // পুরো এলাকা opaque hit
//   translucent,   // translucent: নিচের widget-এও hit প্রবাহিত হয়
// }

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
*/

// 📌 A. Basic GestureDetector with opaque
// GestureDetector(
//   behavior: HitTestBehavior.opaque,
//   onTap: () {},
//   child: Container(width: 100, height: 100, color: Colors.blue),
// );
//
// 📌 B. Translucent behavior
// GestureDetector(
//   behavior: HitTestBehavior.translucent,
//   onTap: () {},
//   child: Container(width: 100, height: 100, color: Colors.transparent),
// );
//
// 📌 Important Related:
//   - GestureDetector
//   - HitTestBehavior
//   - RenderBox.hitTest
//
// 📌 Practice Tasks:
//   1. Opaque behavior-এ empty Container-এ ট্যাপ করুন।
//   2. Translucent behavior-এ নিচের widget-এ hit প্রবাহ দেখুন।
//   3. deferToChild default behavior পর্যবেক্ষণ করুন।
================================================================================
*/