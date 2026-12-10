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
        title: const Text('04.Rasterization Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: RepaintBoundary(
          key: const ValueKey('rb'),
          child: Container(
            width: 240,
            height: 120,
            color: Colors.deepPurple,
            child: const Center(
              child: Text('Rasterize me', style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: RepaintBoundary.toImage)
================================================================================

📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 RepaintBoundary ]

📌 RepaintBoundary-এর মূল কাজ ও ভূমিকা:
1. উদ্দেশ্য:
   - Rasterization: render tree-কে bitmap image-এ রূপান্তর করা।
   - RepaintBoundary.toImage() দিয়ে snapshot নেওয়া।

2. প্যারামিটার ম্যাপিং:
   - child: Widget? - child widget।
   - toImage(pixelRatio): Future<Image> - snapshot।

3. Child Relationship:
   - SingleChildRenderObjectWidget।

4. State Management:
   - StatelessWidget।

5. গুরুত্বপূর্ণ বিষয়:
   - toImage() async; pixelRatio দিয়ে resolution নিয়ন্ত্রণ।

📌 শেখার লক্ষ্য:
   - Rasterization concept বোঝা।
   - RepaintBoundary.toImage() ব্যবহার করা।
================================================================================

================================================================================
🇧🇩 3. REPAINTBOUNDARY – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================


// RepaintBoundary(
//   child: null,
// );
// // RenderRepaintBoundary.toImage(pixelRatio: 1.0)


================================================================================
🇧🇩 4. RASTERIZATION – RELATED CONCEPTS
================================================================================

// PictureRecorder, Canvas, Image, ByteData, ui.Image.


================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================


// 📌 A. Snapshot example
// final boundary = context.findRenderObject() as RenderRepaintBoundary;
// final image = await boundary.toImage(pixelRatio: 3.0);
//
// 📌 Important Related:
//   - RepaintBoundary
//   - RenderRepaintBoundary
//   - toImage
//
// 📌 Practice Tasks:
//   1. RepaintBoundary key দিয়ে snapshot নিন।
//   2. pixelRatio পরিবর্তন করুন।
================================================================================
*/