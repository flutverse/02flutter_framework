// File: 01.Stack.dart
// 🎯 Learning Widget: Stack
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.Stack Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Stack(
          // 🏷️ alignment 🔹 Type: AlignmentGeometry | Default: AlignmentDirectional.topStart | Values: topStart, topCenter, topEnd, centerStart, center, centerEnd, bottomStart, bottomCenter, bottomEnd 📋 how unpositioned children are aligned
          alignment: AlignmentDirectional.center,
          // 🏷️ textDirection 🔹 Type: TextDirection? | Default: null | Values: TextDirection.ltr, TextDirection.rtl 📋 direction used to resolve AlignmentDirectional
          textDirection: null,
          // 🏷️ children 🔹 Type: List<Widget> | Default: const [] | Values: any list of Widgets 📋 the stacked children
          children: [
            Container(width: 250, height: 250, color: Colors.blue),
            Container(width: 170, height: 170, color: Colors.orange),
            Container(width: 90, height: 90, color: Colors.green),
          ],
          // 🏷️ clipBehavior 🔹 Type: Clip | Default: Clip.hardEdge | Values: Clip.none, Clip.hardEdge, Clip.antiAlias, Clip.antiAliasWithSaveLayer 📋 clips children whose geometry overflows the Stack
          clipBehavior: Clip.hardEdge,
          // 🏷️ fit 🔹 Type: StackFit | Default: StackFit.loose | Values: StackFit.expand, StackFit.loose, StackFit.passthrough 📋 how non-positioned children are sized
          fit: StackFit.loose,
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Stack)
================================================================================

📌 উইজেটের অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Stack ]

📌 Stack-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - একাধিক child-কে overlapped (পরস্পর আড় আড় করে) layout করার জন্য ব্যবহৃত হয়।
   - child-গুলো একের ওপর এক জমা হয় (z-order মতো)।
   - Stack-এর ভিতরে Positioned ব্যবহার করে child-কে নির্দিষ্ট জায়গায় রাখা যায়।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - alignment: positioned না থাকা child-গুলোর placement ও alignment নির্ধারণ করে।
   - textDirection: AlignmentDirectional রেজলভ করার জন্য দিক (ltr/rtl)।
   - children: stack-এ থাকা child-গুলোর তালিকা (List<Widget>)।
   - clipBehavior: child-গুলো boundary-র বাইরে গেলে clip হবে কি না।
   - fit: non-positioned child-গুলো কীভাবে size নেবে (expand/loose/passthrough)।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Multiple children একটির ওপর আরেকটি paint হয়; children list-এর
     প্রথম child নিচে এবং পরের child তার ওপর paint হয়।
   - Clipping behavior (optional)।
   - Fit options (expand, loose, passthrough)।
   - Positioned child সাপোর্ট করে।

4. Child Relationship:
   - Stack একটি MultiChildRenderObjectWidget।
   - Stack-এ একাধিক child parameter থাকে (List<Widget>)।
   - Row, Column, Stack, Flex, Wrap, ListView, GridView-এর মতো layout widget-র child হিসেবে ব্যবহার করা যায়।

5. State Management:
   - Stack নিজে StatefulWidget বা StatelessWidget নয়; এটি একটি
     MultiChildRenderObjectWidget, যা render object তৈরি করে।
   - Stack নিজে mutable state পরিচালনা করে না; child widget-এর state
     তাদের নিজস্ব widget implementation দ্বারা পরিচালিত হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - Stack-এর default alignment: AlignmentDirectional.topStart।
   - stack-এর children default clipBehavior: Clip.hardEdge।
   - stack-এর default fit: StackFit.loose।
   - Positioned শুধুমাত্র Stack- এর ভিতরে ব্যবহার করা যায়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Stack Constructor বুঝতে পারা।
   - alignment এবং clipBehavior সঠিকভাবে ব্যবহার করা।
   - Stack-এ child-গুলোর placement নিয়ন্ত্রণ করা।
   - বাস্তব Application-এ Stack ব্যবহার করা।
*/

/*
================================================================================
🇧🇩 3. STACK – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Stack(
  // 1. key
  // Type: Key?
  // Default: null
  key: null,

  // 2. alignment
  // Type: AlignmentGeometry
  // Default: AlignmentDirectional.topStart
  // Values: AlignmentDirectional.topStart, topCenter, topEnd, centerStart, center, centerEnd, bottomStart, bottomCenter, bottomEnd
  alignment: AlignmentDirectional.topStart,

  // 3. textDirection
  // Type: TextDirection?
  // Default: null (uses ambient Directionality)
  // Values: TextDirection.ltr, TextDirection.rtl
  textDirection: null,

  // 4. children
  // Type: List<Widget>
  // Default: const []
  // Values: any list of Widgets
  children: const [],

  // 5. clipBehavior
  // Type: Clip
  // Default: Clip.hardEdge
  // Values: Clip.none, Clip.hardEdge, Clip.antiAlias, Clip.antiAliasWithSaveLayer
  clipBehavior: Clip.hardEdge,

  // 6. fit
  // Type: StackFit
  // Default: StackFit.loose
  // Values: StackFit.expand, StackFit.loose, StackFit.passthrough
  fit: StackFit.loose,
);
*/

/*
================================================================================
🇧🇩 4. COMPANION CLASS – ALIGNMENT, ALIGNMENTDIRECTIONAL, STACKFIT, CLIP
================================================================================

Alignment:
  // Alignment(x, y) constructor arguments:
  // x: double (-1.0 = left edge, 0.0 = center, 1.0 = right edge)
  // y: double (-1.0 = top edge, 0.0 = center, 1.0 = bottom edge)
  // Any double is allowed; values outside -1.0 to 1.0 extend beyond an edge.
  Constants: topLeft, topCenter, topRight, centerLeft, center, centerRight, bottomLeft, bottomCenter, bottomRight.

AlignmentDirectional:
  // AlignmentDirectional(start, y) constructor arguments:
  // start: double (-1.0 = start edge, 0.0 = center, 1.0 = end edge)
  // y: double (-1.0 = top edge, 0.0 = center, 1.0 = bottom edge)
  // Any double is allowed. TextDirection resolves start/end as left/right.
  Constants: topStart, topCenter, topEnd, centerStart, center, centerEnd, bottomStart, bottomCenter, bottomEnd.

StackFit (enum):
  // StackFit.expand     -> gives non-positioned children tight constraints
  // StackFit.loose      -> loosens constraints for non-positioned children (default)
  // StackFit.passthrough -> passes incoming constraints through unchanged

Clip (enum):
  // Clip.none                    -> no clipping by the Stack itself
  // Clip.hardEdge                -> Clip with hard edges (fast)
  // Clip.antiAlias               -> Clip with anti-aliasing (smooth edges)
  // Clip.antiAliasWithSaveLayer  -> Clip with save layer (highest quality)
*/

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic Stack with alignment

Stack(
  alignment: Alignment.center,
  children: [
    Container(width: 200, height: 200, color: Colors.blue),
    Container(width: 100, height: 100, color: Colors.red),
  ],
);

📌 B. Stack with clipBehavior

Stack(
  clipBehavior: Clip.hardEdge,
  children: [
    Container(width: 200, height: 200, color: Colors.blue),
    Container(width: 100, height: 100, color: Colors.red),
  ],
);

📌 C. Stack with fit expand

Stack(
  fit: StackFit.expand,
  children: [
    Container(width: 100, height: 100, color: Colors.green),
    Container(width: 50, height: 50, color: Colors.orange),
  ],
);

📌 D. Stack with Positioned

Stack(
  children: [
    Container(width: 100, height: 100, color: Colors.blue),
    Positioned(
      top: 20,
      left: 20,
      child: Container(width: 50, height: 50, color: Colors.red),
    ),
  ],
);

📌 Important Related Widgets:
   - Positioned
   - Align
   - FractionallySizedBox
   - Row
   - Column
   - ListView
   - GridView

📌 H. Practice Tasks:
   1. Create a Stack with 3 overlapping containers of different colors.
   2. Set alignment to center for a Stack.
   3. Use clipBehavior to clip children outside bounds.
   4. Use StackFit.expand to fill available space.
   5. Use Positioned to place a child at a specific location.
   6. Use Stack with alignment and clipBehavior together.
   7. Create a stacked card UI using Stack and Positioned.

================================================================================
*/