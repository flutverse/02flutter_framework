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
        title: const Text('02.Compositing Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: RepaintBoundary(
          child: Transform.rotate(
            angle: 0.2,
            child: Container(
              width: 240,
              height: 120,
              color: Colors.deepPurple,
              child: const Center(
                child: Text('Compositing', style: TextStyle(color: Colors.white)),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: RepaintBoundary + Transform)
================================================================================

📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 RepaintBoundary ➔ Transform ]

📌 RepaintBoundary-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - Compositing layer তৈরি করে repaint আলাদা করা।
   - Performance optimization: শুধু প্রয়োজনীয় অংশ repaint হয়।

2. প্যারামিটার ম্যাপিং:
   - child: Widget? - child widget।

3. Transform ভূমিকা:
   - Matrix4 transform প্রয়োগ করে।
   - angle, scale, translate ইত্যাদি।

4. Child Relationship:
   - SingleChildRenderObjectWidget।

5. State Management:
   - StatelessWidget।

6. গুরুত্বপূর্ণ বিষয়:
   - RepaintBoundary toImage() দিয়ে snapshot নেওয়া যায়।

📌 শেখার লক্ষ্য:
   - RepaintBoundary ও Transform বোঝা।
   - Compositing layer concept বোঝা।
================================================================================

================================================================================
🇧🇩 3. REPAINTBOUNDARY – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================


// RepaintBoundary(
//   child: null,
// );


================================================================================
🇧🇩 4. TRANSFORM – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================


// Transform.rotate(
//   angle: 0.0,
//   origin: null,
//   alignment: Alignment.center,
//   transformHitTests: true,
//   filterQuality: null,
//   child: null,
// );

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
*/

// 📌 A. Basic RepaintBoundary
// RepaintBoundary(child: Container(width: 100, height: 100, color: Colors.blue));

// 📌 B. Transform.rotate
// Transform.rotate(angle: 0.5, child: Container(width: 100, height: 100, color: Colors.red));

// 📌 Important Related:
//   - RepaintBoundary
//   - Transform
//   - Layer
//
// 📌 Practice Tasks:
//   1. RepaintBoundary দিয়ে repaint isolate করুন।
//   2. Transform.rotate প্রয়োগ করুন।
//   3. toImage() দিয়ে snapshot নিন।
================================================================================
*/