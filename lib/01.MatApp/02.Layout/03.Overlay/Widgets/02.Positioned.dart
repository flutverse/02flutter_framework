// File: 02.Positioned.dart
// 🎯 Learning Widget: Positioned
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('02.Positioned Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Stack(
          children: [
            Container(
              width: 220,
              height: 140,
              color: Colors.deepPurple.shade100,
            ),
            const Positioned(
              // 🏷️ top 🔹 Type: double? | Default: null | Values: any non-negative double 📋 distance from Stack's top edge
              top: 16,
              // 🏷️ right 🔹 Type: double? | Default: null | Values: any non-negative double 📋 distance from Stack's right edge
              right: 16,
              // 🏷️ child 🔹 Type: Widget? | Default: null | Values: any Widget 📋 the positioned widget
              child: Icon(Icons.star, color: Colors.orange),
            ),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Positioned)
================================================================================

📌 উইজেটের অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ Stack ➔ [ 🎯 Positioned ]

📌 Positioned-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Stack-এর ভিতরে child-এর exact edge position নির্ধারণ করা।
   - child-কে Stack-এর ভিতরে নির্দিষ্ট স্থান (top, left, right, bottom)ে রাখা।
   - child-কে Stack boundary-র সাথে সাপেক্ষে position করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - top: Stack-এর top edge থেকে দূরত্ব নির্ধারণ করে।
   - bottom: Stack-এর bottom edge থেকে দূরত্ব নির্ধারণ করে।
   - left: Stack-এর left edge থেকে দূরত্ব নির্ধারণ করে।
   - right: Stack-এর right edge থেকে দূরত্ব নির্ধারণ করে।
   - width: child-এর width সীমাবদ্ধতা নির্ধারণ করে।
   - height: child-এর height সীমাবদ্ধতা নির্ধারণ করে।
   - child: Positioned widget-এ থাকা child widget।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Precise positioning within Stack
   - Absolute positioning support
   - Width and height constraints
   - Works only as a direct child of Stack

4. Child Relationship:
   - Positioned একটি SingleChildRenderObjectWidget।
   - এর একটি child parameter থাকে (Widget?)।
   - Positioned শুধুমাত্র Stack- এর ভিতরে ব্যবহার করা যায়।

5. State Management:
   - Positioned একটি StatelessWidget (যদি child-ও Stateless হলে)।
   - Positioned নিজে কোনো state রাখে না।

6. গুরুত্বপূর্ণ বিষয়:
   - Positioned শুধুমাত্র Stack widget- এর ভিতরে ব্যবহার করা যাবে।
   - left, right, top, bottom প্যারামিটারগুলো optional এবং default null।
   - width এবং height প্যারামিটারগুলো optional, না দিলে child- মোতাবেক size নেয়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Positioned Constructor বুঝতে পারা।
   - top, bottom, left, right এর ব্যবহার জানা।
   - Stack- এর ভিতরে child-কে সঠিক জায়গায় রাখা।
   - Positioned- এ width ও height সীমাবদ্ধতা নির্ধারণ করা।
   - বাস্তব Application-এ Positioned ব্যবহার করা।
*/

/*
================================================================================
🇧🇩 3. POSITIONED – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Positioned(
  // 1. key
  // Type: Key?
  // Default: null
  key: null,

  // 2. top
  // Type: double?
  // Default: null
  // Values: any non-negative double
  top: null,

  // 3. bottom
  // Type: double?
  // Default: null
  // Values: any non-negative double
  bottom: null,

  // 4. left
  // Type: double?
  // Default: null
  // Values: any non-negative double
  left: null,

  // 5. right
  // Type: double?
  // Default: null
  // Values: any non-negative double
  right: null,

  // 6. width
  // Type: double?
  // Default: null
  // Values: any non-negative double
  width: null,

  // 7. height
  // Type: double?
  // Default: null
  // Values: any non-negative double
  height: null,

  // 8. child
  // Type: Widget?
  // Default: null
  // Values: any Widget
  child: null,
);
*/

/*
================================================================================
🇧🇩 4. COMPANION CLASS – STACK
================================================================================

Stack(
  // 1. key
  // Type: Key?
  // Default: null
  key: null,

  // 2. alignment
  // Type: AlignmentDirectional
  // Default: AlignmentDirectional.topStart
  // Values: AlignmentDirectional.topStart, topCenter, topEnd, centerStart, center, centerEnd, bottomStart, bottomCenter, bottomEnd
  alignment: AlignmentDirectional.topStart,

  // 3. textDirection
  // Type: TextDirection?
  // Default: null
  // Values: TextDirection.ltr, TextDirection.rtl
  textDirection: null,

  // 4. children
  // Type: List<Widget>
  // Default: const []
  // Values: any list of Widgets
  children: const [],

  // 5. clipBehavior
  // Type: Clip
  // Default: Clip.none
  // Values: Clip.none, Clip.hardEdge, Clip.antiAlias, Clip.antiAliasWithSaveLayer
  clipBehavior: Clip.none,

  // 6. fit
  // Type: StackFit
  // Default: StackFit.loose
  // Values: StackFit.expand, StackFit.loose, StackFit.passthrough
  fit: StackFit.loose,
);
*/

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic Positioned

Positioned(
  top: 20,
  left: 20,
  child: Container(width: 50, height: 50, color: Colors.red),
);

📌 B. Positioned with all edges

Positioned(
  top: 10,
  bottom: 10,
  left: 10,
  right: 10,
  child: Container(color: Colors.blue),
);

📌 C. Positioned with width and height

Positioned(
  top: 30,
  left: 30,
  width: 100,
  height: 100,
  child: Container(color: Colors.green),
);

📌 D. Stack with Positioned child

Stack(
  children: [
    Container(width: 200, height: 200, color: Colors.blue),
    Positioned(
      top: 50,
      left: 50,
      child: Container(width: 50, height: 50, color: Colors.red),
    ),
  ],
);

📌 Important Related Widgets:
   - Stack
   - Align
   - FractionallySizedBox
   - Row
   - Column
   - ListView
   - GridView

📌 H. Practice Tasks:
   1. Create a Stack with a Positioned icon at top-right.
   2. Place a container at bottom-left using Positioned.
   3. Set width and height on a Positioned child.
   4. Use Positioned with all four edges (top, bottom, left, right).
   5. Stack multiple Positioned widgets in one Stack.
   6. Position a child at center using Positioned with calculated offsets.
   7. Create a badge-like UI using Stack and Positioned.

================================================================================
*/