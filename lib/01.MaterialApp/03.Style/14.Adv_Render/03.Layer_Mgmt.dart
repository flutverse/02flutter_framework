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
        title: const Text('03.Layer Mgmt Practice'),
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
              child: Text('Layer mgmt', style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: RepaintBoundary + Layer)
================================================================================

📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 RepaintBoundary (Layer) ]

📌 RepaintBoundary-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - Layer tree-তে আলাদা layer তৈরি করা।
   - Painting ও compositing আলাদা করা।

2. প্যারামিটার ম্যাপিং:
   - child: Widget? - child widget।

3. Layer concept:
   - OffsetLayer, TransformLayer, OpacityLayer ইত্যাদি।
   - RepaintBoundary একটি OffsetLayer তৈরি করে।

4. Child Relationship:
   - SingleChildRenderObjectWidget।

5. State Management:
   - StatelessWidget।

6. গুরুত্বপূর্ণ বিষয়:
   - Layer tree debugging-এ RepaintBoundary সাহায্য করে।

📌 শেখার লক্ষ্য:
   - Layer tree concept বোঝা।
   - RepaintBoundary-এর layer তৈরি বোঝা।
================================================================================

================================================================================
🇧🇩 3. REPAINTBOUNDARY – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================


// RepaintBoundary(
//   child: null,
// );


================================================================================
🇧🇩 4. LAYER – RELATED CONCEPTS
================================================================================


// OffsetLayer, TransformLayer, OpacityLayer, ClipRectLayer, etc.
// Layer.toImage() / PictureRecorder for snapshot.


================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================


// 📌 A. Basic RepaintBoundary
// RepaintBoundary(child: Container(width: 100, height: 100, color: Colors.blue));

// 📌 Important Related:
//   - RepaintBoundary
//   - Layer
//   - OffsetLayer
//
// 📌 Practice Tasks:
//   1. Layer tree inspect করুন।
//   2. RepaintBoundary দিয়ে layer boundary তৈরি করুন।
================================================================================
*/