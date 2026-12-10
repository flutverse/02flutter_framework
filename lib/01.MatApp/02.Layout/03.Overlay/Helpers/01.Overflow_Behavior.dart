// File: 01.Overflow_Behavior.dart
// 🎯 Learning Widget: OverflowBox (Overflow Behavior helper)
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.Overflow Behavior Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SizedBox(
          // 🏷️ width 🔹 Type: double | Default: null | Values: any positive double 📋 width of the constraining SizedBox
          width: 160,
          // 🏷️ height 🔹 Type: double | Default: null | Values: any positive double 📋 height of the constraining SizedBox
          height: 100,
          child: OverflowBox(
            // 🏷️ minWidth 🔹 Type: double? | Default: null | Values: any non-negative double 📋 minimum width of the overflow box
            minWidth: 0,
            // 🏷️ minHeight 🔹 Type: double? | Default: null | Values: any non-negative double 📋 minimum height of the overflow box
            minHeight: 0,
            // 🏷️ maxWidth 🔹 Type: double? | Default: null | Values: any positive double 📋 maximum width allowed for the child
            maxWidth: 260,
            // 🏷️ maxHeight 🔹 Type: double? | Default: null | Values: any positive double 📋 maximum height allowed for the child
            maxHeight: 160,
            // 🏷️ alignment 🔹 Type: Alignment | Default: Alignment.center | Values: Alignment.topLeft, topCenter, topRight, centerLeft, center, centerRight, bottomLeft, bottomCenter, bottomRight 📋 how the child is aligned inside the overflow box
            alignment: Alignment.center,
            // 🏷️ child 🔹 Type: Widget? | Default: null | Values: any Widget 📋 the widget to layout
            child: Container(width: 240, height: 140, color: Colors.deepPurple),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: OverflowBox)
================================================================================

📌 উইজেটের অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ SizedBox ➔ [ 🎯 OverflowBox ]

📌 OverflowBox-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   -ords parent constraint-এর বাইরে child-কে layout করার আচরণ দেখানো।
   - child-কে parent-এর allocated space-এর চেয়ে বড় বা ছোট হতে দেয়া।
   - child-কেOverflow Box-এর constraint-er বাইরে নেয়ার সুবিধা দেয়।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - minWidth: overflow box-এর ন্যूनतम width সীমাবদ্ধতা (default null)।
   - minHeight: overflow box-এর ন্যूनतम height সীমাবদ্ধতা (default null)।
   - maxWidth: overflow box-এর সর্বোচ্চ width সীমাবদ্ধতা (default null)।
   - maxHeight: overflow box-এর সর্বোচ্চ height সীমাবদ্ধতা (default null)।
   - alignment: child-কে overflow box-এর ভিতরে কীভাবে aligned রাখবে (default Alignment.center)।
   - child: যে widget-টিকে overflow-সাপেক্ষে layout করা হবে (default null)।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Child-কে parent constraint থেকে মুক্ত রাখে (overflow行为)।
   - min/max width-height দিয়ে child-এর সাইজ নিয়ন্ত্রণ করা যায়।
   - alignment দিয়ে child-এর placement সেট করা যায়।
   - SizedBox বা ConstrainedBox-এর ভিতরে ব্যবহার করা যায়।

4. Child Relationship:
   - OverflowBox একটি SingleChildRenderObjectWidget।
   - এর একটি child parameter থাকে (Widget?)।
   - SizedBox, ConstrainedBox, Column, Row, Stack- এর ভিতরে ব্যবহার করা যায়।

5. State Management:
   - OverflowBox একটি StatelessWidget (যদি child-ও Stateless হলে)।
   - OverflowBox নিজে কোনো state রাখে না।

6. গুরুত্বপূর্ণ বিষয়:
   - maxWidth/maxHeight না দিলে child-কে 자체 সাইজ নেওয়ার সুযোগ দেয়।
   - alignment দিয়ে child-এর position ঠিক করা যায়।
   - SizedBox-এর ভিতরে ব্যবহার করলে parent constraint প্রয়োগ হয়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - OverflowBox Constructor বুঝতে পারা।
   - minWidth, minHeight, maxWidth, maxHeight প্যারামিটার ব্যবহার জানা।
   - alignment দিয়ে child-এর placement সঠিকভাবে সেট করা।
   - বাস্তব Application-এ OverflowBox ব্যবহার করা।
*/

/*
================================================================================
🇧🇩 3. OVERFLOWBOX – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

OverflowBox(
  // 1. key
  // Type: Key?
  // Default: null
  key: null,

  // 2. minWidth
  // Type: double?
  // Default: null
  // Values: any non-negative double
  minWidth: null,

  // 3. minHeight
  // Type: double?
  // Default: null
  // Values: any non-negative double
  minHeight: null,

  // 4. maxWidth
  // Type: double?
  // Default: null
  // Values: any positive double
  maxWidth: null,

  // 5. maxHeight
  // Type: double?
  // Default: null
  // Values: any positive double
  maxHeight: null,

  // 6. alignment
  // Type: Alignment
  // Default: Alignment.center
  // Values: Alignment.topLeft, topCenter, topRight, centerLeft, center, centerRight, bottomLeft, bottomCenter, bottomRight
  alignment: Alignment.center,

  // 7. child
  // Type: Widget?
  // Default: null
  // Values: any Widget
  child: null,
);
*/

/*
================================================================================
🇧🇩 4. COMPANION CLASS – OVERFLOWBOX & CLIP
================================================================================

OverflowBox (companion class reference):
  // 1. key
  // Type: Key?
  // Default: null
  key: null,

  // 2. minWidth
  // Type: double?
  // Default: null
  minWidth: null,

  // 3. minHeight
  // Type: double?
  // Default: null
  minHeight: null,

  // 4. maxWidth
  // Type: double?
  // Default: null
  maxWidth: null,

  // 5. maxHeight
  // Type: double?
  // Default: null
  maxHeight: null,

  // 6. alignment
  // Type: Alignment
  // Default: Alignment.center
  alignment: Alignment.center,

  // 7. child
  // Type: Widget?
  // Default: null
  child: null,

Clip (enum – clipping behavior):
  // Clip.none        -> Default, no clipping
  // Clip.hardEdge    -> Clip with hard edges (fast)
  // Clip.antiAlias   -> Clip with anti-aliasing (smooth edges)
  // Clip.antiAliasWithSaveLayer -> Clip with save layer (highest quality)
*/

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic OverflowBox

OverflowBox(
  maxWidth: 200,
  maxHeight: 100,
  alignment: Alignment.center,
  child: Container(width: 300, height: 150, color: Colors.blue),
);

📌 B. OverflowBox with alignment topLeft

OverflowBox(
  maxWidth: 200,
  maxHeight: 100,
  alignment: Alignment.topLeft,
  child: Container(width: 300, height: 150, color: Colors.red),
);

📌 C. OverflowBox inside SizedBox (constrained)

SizedBox(
  width: 150,
  height: 100,
  child: OverflowBox(
    maxWidth: 300,
    maxHeight: 200,
    child: Container(color: Colors.green),
  ),
);

📌 Important Related Widgets:
   - OverflowBox
   - SizedBox
   - ConstrainedBox
   - Clip
   - Align
   - FittedBox

📌 H. Practice Tasks:
   1. Create an OverflowBox with maxWidth and maxHeight.
   2. Set alignment to topRight for an OverflowBox.
   3. Place an OverflowBox inside a SizedBox.
   4. Make a child larger than its parent using OverflowBox.
   5. Use minWidth and minHeight with OverflowBox.
   6. Combine OverflowBox with Align for precise placement.
   7. Build an overflowing badge UI using OverflowBox.

================================================================================
*/