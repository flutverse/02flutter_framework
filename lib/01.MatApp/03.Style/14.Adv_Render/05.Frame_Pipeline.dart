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
        title: const Text('05.Frame Pipeline Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: RepaintBoundary(
          child: Container(
            width: 240,
            height: 120,
            color: Colors.deepPurple,
            child: const Center(
              child: Text('Frame pipeline', style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: RepaintBoundary + Frame Pipeline)
================================================================================

📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 RepaintBoundary ]

📌 RepaintBoundary-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - Frame pipeline: build → layout → paint → composite → rasterize।
   - RepaintBoundary frame boundary নির্ধারণ করে।
   - WidgetsBinding.instance.addPostFrameCallback দিয়ে post-frame কাজ।

2. প্যারামিটার ম্যাপিং:
   - child: Widget? - child widget।

3. Frame pipeline steps:
   - Build phase
   - Layout phase
   - Paint phase
   - Composite phase
   - Rasterize phase

4. Child Relationship:
   - SingleChildRenderObjectWidget।

5. State Management:
   - StatelessWidget।

6. গুরুত্বপূর্ণ বিষয়:
   - addPostFrameCallback দিয়ে frame শেষে callback চালানো।

📌 শেখার লক্ষ্য:
   - Frame pipeline concept বোঝা।
   - RepaintBoundary-এর role বোঝা।
   - addPostFrameCallback ব্যবহার করা।
================================================================================

================================================================================
🇧🇩 3. REPAINTBOUNDARY – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================


// RepaintBoundary(
//   child: null,
// );


================================================================================
🇧🇩 4. FRAME PIPELINE – RELATED CONCEPTS
================================================================================

// WidgetsBinding.instance.addPostFrameCallback((_) {});
// SchedulerBinding.instance.addPostFrameCallback((_) {});


================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================


// 📌 A. Post-frame callback
// WidgetsBinding.instance.addPostFrameCallback((_) {
//   debugPrint('Frame done');
// });

// 📌 Important Related:
//   - RepaintBoundary
//   - WidgetsBinding
//   - SchedulerBinding
//
// 📌 Practice Tasks:
//   1. addPostFrameCallback ব্যবহার করুন।
//   2. Frame pipeline steps পর্যবেক্ষণ করুন।
================================================================================
*/