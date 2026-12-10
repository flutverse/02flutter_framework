// File: alignment.dart
// 🎯 Learning Widget: Alignment class (all constants + AlignmentDirectional)
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('Alignment Class Constants'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Align(
          // 🏷️ alignment 🔹 Type: Alignment | Default: Alignment.center | Values: Alignment.topLeft, topCenter, topRight, centerLeft, center, centerRight, bottomLeft, bottomCenter, bottomRight 📋 where to place the child
          alignment: Alignment.center,
          // 🏷️ widthFactor 🔹 Type: double? | Default: null | Values: any positive double 📋 width factor relative to child's width
          widthFactor: null,
          // 🏷️ heightFactor 🔹 Type: double? | Default: null | Values: any positive double 📋 height factor relative to child's height
          heightFactor: null,
          // 🏷️ child 🔹 Type: Widget? | Default: null | Values: any Widget 📋 the widget to align
          child: const Icon(Icons.check, size: 48, color: Colors.deepPurple),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Alignment)
================================================================================

📌 উইজেটের অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Align(alignment: Alignment.xxx) ]

📌 Alignment ক্লাসের মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Alignment একটি immutable class যা 2D alignment (x, y) بیان করে।
   - x এবং y উভয়ের মান -1.0 থেকে 1.0 এর মধ্যে থাকে।
   - -1.0 মানে শুরু (top/left), 0.0 মানে মধ্যম (center), 1.0 মানে শেষ (bottom/right)।
   - Align, Stack, IndexedStack, OverflowBox gibi widget-গুলো alignment প্যারামিটার হিসেবে ব্যবহার করে।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - x:横�ের alignment (horizontal)। -1.0 = left, 0.0 = center, 1.0 = right।
   - y: লম্ব অক্ষের alignment (vertical)। -1.0 = top, 0.0 = center, 1.0 = bottom।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Immutable এবং constant constructor ব্যবহার করে।
   - Earlier-defined constantsAvailable (topLeft, center, bottomRight, ইত্যাদি)।
   - AlignmentDirectional- এর বাম-ডান দিক textDirection-এ dependent।
   - Align widget- এর alignment প্যারামিটার হিসেবে ব্যবহার করা যায়।

4. Child Relationship:
   - Alignment নিজে কোনো Widget নয়, এটা একটি alignment বδηςcriptor class।
   - Align, Stack, IndexedStack, OverflowBox- এর alignment প্যারামিটার হিসেবে渡 করা হয়।

5. State Management:
   - Alignment একটি immutable class, কোনো state রাখে না।

6. গুরুত্বপূর্ণ বিষয়:
   - x, y এর মান -1.0 থেকে 1.0 এর মধ্যে হতে হবে।
   - Alignment.center মানে x=0.0, y=0.0।
   - AlignmentDirectional ব্যবহার করলে textDirection (ltr/rtl) ঢুকে পড়ে।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Alignment ক্লাস বুঝতে পারা (x, y, -1.0 থেকে 1.0)।
   - Alignment-এর সবকটি constants জানা।
   - Align, Stack, IndexedStack-এ alignment ব্যবহার করা।
   - Alignment এবং AlignmentDirectional-এর পার্থক্য বুঝতে পারা।
*/

/*
================================================================================
🇧🇩 3. ALIGNMENT – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Alignment(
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
);

// All Alignment constants:
// Alignment.topLeft        -> x=-1.0, y=-1.0
// Alignment.topCenter      -> x=0.0,  y=-1.0
// Alignment.topRight       -> x=1.0,  y=-1.0
// Alignment.centerLeft     -> x=-1.0, y=0.0
// Alignment.center         -> x=0.0,  y=0.0   (DEFAULT)
// Alignment.centerRight    -> x=1.0,  y=0.0
// Alignment.bottomLeft     -> x=-1.0, y=1.0
// Alignment.bottomCenter   -> x=0.0,  y=1.0
// Alignment.bottomRight    -> x=1.0,  y=1.0
*/

/*
================================================================================
🇧🇩 4. COMPANION CLASS – ALIGNMENTGEOMETRY & ALIGNMENTDIRECTIONAL
================================================================================

AlignmentGeometry (abstract base class of Alignment):
  // Abstract class, cannot be instantiated directly.
  // Subclasses: Alignment, AlignmentDirectional.

AlignmentDirectional(
  // 1. startX
  // Type: double
  // Default: 0.0
  // Values: -1.0 to 1.0 (start edge horizontal)
  startX: 0.0,

  // 2. y
  // Type: double
  // Default: 0.0
  // Values: -1.0 to 1.0 (vertical)
  y: 0.0,

  // 3. textDirection
  // Type: TextDirection
  // Default: TextDirection.ltr
  // Values: TextDirection.ltr, TextDirection.rtl
  textDirection: TextDirection.ltr,
);

// All AlignmentDirectional constants:
// AlignmentDirectional.topStart        -> startX=-1.0, y=-1.0
// AlignmentDirectional.topCenter       -> startX=0.0,  y=-1.0
// AlignmentDirectional.topEnd          -> startX=1.0,  y=-1.0
// AlignmentDirectional.centerStart     -> startX=-1.0, y=0.0
// AlignmentDirectional.center          -> startX=0.0,  y=0.0   (DEFAULT)
// AlignmentDirectional.centerEnd       -> startX=1.0,  y=0.0
// AlignmentDirectional.bottomStart     -> startX=-1.0, y=1.0
// AlignmentDirectional.bottomCenter    -> startX=0.0,  y=1.0
// AlignmentDirectional.bottomEnd       -> startX=1.0,  y=1.0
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