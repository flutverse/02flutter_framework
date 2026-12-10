// File: 04.Align_Stack.dart
// 🎯 Learning Widget: Align
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('04.Align Stack Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Align(
          // 🏷️ alignment 🔹 Type: Alignment | Default: Alignment.center | Values: Alignment.topLeft, topCenter, topRight, centerLeft, center, centerRight, bottomLeft, bottomCenter, bottomRight 📋 where to place the child
          alignment: Alignment.bottomRight,
          // 🏷️ widthFactor 🔹 Type: double? | Default: null | Values: any positive double 📋 width factor relative to child's width
          widthFactor: 2,
          // 🏷️ heightFactor 🔹 Type: double? | Default: null | Values: any positive double 📋 height factor relative to child's height
          heightFactor: 2,
          // 🏷️ child 🔹 Type: Widget? | Default: null | Values: any Widget 📋 the widget to align
          child: const Icon(Icons.place, size: 48),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Align)
================================================================================

📌 উইজেটের অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Align ]

📌 Align-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - parent box-এর মধ্যে child-এর alignment নিয়ন্ত্রণ করা।
   - child-কে parent box-এর ভিতরে নির্দিষ্ট জায়গায় (top-left, center, bottom-right ইত্যাদি) রাখা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - alignment: child-কে কোথায় place করবে (Alignment.topLeft, center, bottomRight ইত্যাদি)।
   - widthFactor: child-এর width-এর পরिमাপ (গুণক) নির্ধারণ করে।
   - heightFactor: child-এর height-এর পরিমাপ (গুণক) নির্ধারণ করে।
   - child: যে widget-টিকে align করা হবে।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Parent box-এর মধ্যে child-কে align করা।
   - widthFactor এবং heightFactor দিয়ে size নিয়ন্ত্রণ।
   -alignment দিয়ে child-এর placement নিয়ন্ত্রণ।
   - Single child সাপোর্ট করে।

4. Child Relationship:
   - Align একটি SingleChildRenderObjectWidget।
   - এর একটি child parameter থাকে (Widget?)।
   - Column, Row, Stack, Center, SizedBox- এর ভিতরে ব্যবহার করা যায়।

5. State Management:
   - Align একটি StatelessWidget (যদি child-ও Stateless হলে)।
   - Align নিজে কোনো state রাখে না।

6. গুরুত্বপূর্ণ বিষয়:
   - Align-এর default alignment: Alignment.center।
   - widthFactor/heightFactor না দিলে child- মোতাবেক size নেয়।
   - alignment দিয়ে child-এর placement ঠিক করা যায়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Align Constructor বুঝতে পারা।
   - alignment, widthFactor, heightFactor প্যারামিটার ব্যবহার জানা।
   - Align-এ child-কে সঠিক জায়গায় রাখা।
   - বাস্তব Application-এ Align ব্যবহার করা।
*/

/*
================================================================================
🇧🇩 3. ALIGN – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Align(
  // 1. key
  // Type: Key?
  // Default: null
  key: null,

  // 2. alignment
  // Type: Alignment
  // Default: Alignment.center
  // Values: Alignment.topLeft, topCenter, topRight, centerLeft, center, centerRight, bottomLeft, bottomCenter, bottomRight
  alignment: Alignment.center,

  // 3. widthFactor
  // Type: double?
  // Default: null
  // Values: any positive double
  widthFactor: null,

  // 4. heightFactor
  // Type: double?
  // Default: null
  // Values: any positive double
  heightFactor: null,

  // 5. child
  // Type: Widget?
  // Default: null
  // Values: any Widget
  child: null,
);
*/

/*
================================================================================
🇧🇩 4. COMPANION CLASS – ALIGNMENT & ALIGNMENTGEOMETRY
================================================================================

Alignment:
  // 1. x
  // Type: double
  // Default: 0.0
  // Values: -1.0 to 1.0 (-1.0 = left/start, 0.0 = center, 1.0 = right/end)
  x: 0.0,

  // 2. y
  // Type: double
  // Default: 0.0
  // Values: -1.0 to 1.0 (-1.0 = top/start, 0.0 = center, 1.0 = bottom/end)
  y: 0.0,
  Constants: topLeft, topCenter, topRight, centerLeft, center, centerRight, bottomLeft, bottomCenter, bottomRight.

AlignmentGeometry (abstract base class):
  // Abstract class, cannot be instantiated directly.
  // Subclasses: Alignment, AlignmentDirectional.
  // Defines the interface for 2D alignment descriptors.
*/

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Align with Alignment.topLeft

Align(
  alignment: Alignment.topLeft,
  child: Container(width: 60, height: 60, color: Colors.red),
);

📌 B. Align with Alignment.bottomRight

Align(
  alignment: Alignment.bottomRight,
  child: Container(width: 60, height: 60, color: Colors.green),
);

📌 C. Align with widthFactor and heightFactor

Align(
  alignment: Alignment.center,
  widthFactor: 2,
  heightFactor: 2,
  child: const Icon(Icons.star, size: 48),
);

📌 D. Stack with Alignment.center

Stack(
  alignment: Alignment.center,
  children: [
    Container(width: 200, height: 200, color: Colors.blue),
    Container(width: 100, height: 100, color: Colors.red),
  ],
);

📌 Important Related Widgets:
   - Align
   - Stack
   - IndexedStack
   - OverflowBox
   - FractionallySizedBox
   - AlignmentDirectional

📌 H. Practice Tasks:
   1. Use Align with Alignment.topLeft constant.
   2. Use Align with Alignment.bottomRight constant.
   3. Set widthFactor and heightFactor on Align.
   4. Use Stack with alignment: Alignment.center.
   5. Use AlignmentDirectional.topStart with TextDirection.rtl.
   6. Compare Alignment.center vs AlignmentDirectional.center.
   7. Build a badge UI using Align with Alignment.topRight.

================================================================================
*/