// File: 03.IndexedStack.dart
// 🎯 Learning Widget: IndexedStack
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.IndexedStack Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: IndexedStack(        
          index: 1,
          alignment: Alignment.center,
          textDirection: null,
          sizing: StackFit.loose,
          children: const [
            Text("First"),
            Icon(Icons.check, size: 64),
            Text("Third"),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: IndexedStack)
================================================================================

📌 উইজেটের অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 IndexedStack ]

📌 IndexedStack-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - একাধিক child- এর মধ্যে একটি visible রেখে state ধরে রাখা।
   - index অনুসারে কোন child- visible হবে তা নির্ধারণ করে।
   - Stack- এর মতোই এর child-গুলো overlap করে, কিন্তু একসাথে একটা visible হয়।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - index: কোন child paint হবে তা নির্ধারণ করে; এটি nullable এবং 0-based।
     index null বা valid range-এর বাইরে হলে কোনো child paint হয় না।
   - alignment: visible child- এর placement ও alignment নির্ধারণ করে।
   - textDirection: AlignmentDirectional রেজলভ করার জন্য দিক (ltr/rtl)।
   - sizing: stack- এর সাইজ কীভাবে হবে তা নির্ধারণ করে (loose/ expand/ passthrough)।
   - children: stack- এ থাকা child-ಗಳು (List<Widget>)।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - একসাথে একটা child visible রাখা।
   - state preserving (previous child state remains preserved)।
   - stack-like overlapping behavior।
   - alignment, sizing এবং index নিয়ন্ত্রণ করা যায়।

4. Child Relationship:
   - IndexedStack একটি MultiChildRenderObjectWidget; এটি Stack-এর মতো
     একাধিক child গ্রহণ করে এবং RenderIndexedStack তৈরি করে।
   - IndexedStack-এ একাধিক child parameter থাকে (List<Widget>)।
   - Row, Column, Stack, Flex, Wrap, ListView, GridView-এর মতো layout widget-র child হিসেবে ব্যবহার করা যায়।

5. State Management:
   - IndexedStack নিজে mutable state রাখে না; এটি নির্বাচিত child-টি paint করে,
     কিন্তু অন্য child-গুলোও widget tree-তে থাকে।
   - তাই inactive child-গুলোর state সাধারণত সংরক্ষিত থাকে, যতক্ষণ তারা
     children list থেকে সরানো না হয় বা তাদের identity পরিবর্তিত না হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - index ঠিক সঠিক ব্যবহার করুন (0-based index)।
   - index=models set করার মাধ্যমে কোন child- visible হবে তা বদলাতে পারেন।
   - sizing: StackFit.expand, StackFit.loose, StackFit.passthrough।
   - alignment: Alignment.center ইত্যাদি।

📌 শেখার লক্ষ্য (Learning Objectives):
   - IndexedStack Constructor বুঝতে পারা।
   - index, alignment, sizing প্যারামিটার ব্যবহার জানা।
   - একাধিক child- এর মধ্যে একটি visible রাখা।
   - বাস্তব Application-এ IndexedStack ব্যবহার করা।
*/

/*
================================================================================
🇧🇩 3. INDEXEDSTACK – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

IndexedStack(
  // 1. key
  // Type: Key?
  // Default: null
  key: null,

  // 2. index
  // Type: int?
  // Default: 0
  // Values: null or a valid 0-based child index
  index: 0,

  // 3. alignment
  // Type: AlignmentGeometry
  // Default: AlignmentDirectional.topStart
  // Values: AlignmentDirectional.topStart, topCenter, topEnd, centerStart, center, centerEnd, bottomStart, bottomCenter, bottomEnd
  alignment: AlignmentDirectional.topStart,

  // 4. textDirection
  // Type: TextDirection?
  // Default: null (uses ambient Directionality)
  // Values: TextDirection.ltr, TextDirection.rtl
  textDirection: null,

  // 5. sizing
  // Type: StackFit
  // Default: StackFit.loose
  // Values: StackFit.expand, StackFit.loose, StackFit.passthrough
  sizing: StackFit.loose,

  // 6. children
  // Type: List<Widget>
  // Default: const []
  // Values: any list of Widgets
  children: const [],
);
*/

/*
================================================================================
🇧🇩 4. COMPANION CLASS – STACKFIT & ALIGNMENTDIRECTIONAL
================================================================================

StackFit (enum):
  // StackFit.expand     -> gives non-positioned children tight constraints
  // StackFit.loose      -> loosens constraints for non-positioned children (default)
  // StackFit.passthrough -> passes incoming constraints through unchanged

AlignmentDirectional:
  // AlignmentDirectional(start, y) constructor arguments:
  // start: double (-1.0 = start edge, 0.0 = center, 1.0 = end edge)
  // y: double (-1.0 = top edge, 0.0 = center, 1.0 = bottom edge)
  // Any double is allowed; values outside -1.0 to 1.0 extend beyond an edge.
  // TextDirection resolves start/end as left/right.
  Constants: topStart, topCenter, topEnd, centerStart, center, centerEnd, bottomStart, bottomCenter, bottomEnd.
*/

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic IndexedStack

IndexedStack(
  index: 0,
  children: [
    Container(color: Colors.red),
    Container(color: Colors.green),
    Container(color: Colors.blue),
  ],
);

📌 B. IndexedStack with alignment center

IndexedStack(
  index: 2,
  alignment: Alignment.center,
  children: [
    Text("First"),
    Text("Second"),
    Text("Third"),
  ],
);

📌 C. IndexedStack with sizing expand

IndexedStack(
  index: 1,
  sizing: StackFit.expand,
  children: [
    Text("First"),
    Text("Second"),
    Text("Third"),
  ],
);

📌 D. IndexedStack with dynamic index (using StatefulWidget)

class IndexedStackDemo extends StatefulWidget {
  @override
  _IndexedStackDemoState createState() => _IndexedStackDemoState();
}

class _IndexedStackDemoState extends State<IndexedStackDemo> {
  int _index = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: () => setState(() => _index = (_index + 1) % 3),
          child: const Text('Next'),
        ),
        IndexedStack(
          index: _index,
          children: const [
            Text("Page 1"),
            Text("Page 2"),
            Text("Page 3"),
          ],
        ),
      ],
    );
  }
}

📌 Important Related Widgets:
   - Stack
   - Positioned
   - Align
   - FractionallySizedBox
   - Row
   - Column
   - ListView
   - GridView

📌 H. Practice Tasks:
   1. Create an IndexedStack with 3 different colored containers.
   2. Change the visible child using index parameter.
   3. Set alignment to center for an IndexedStack.
   4. Use sizing StackFit.expand to fill available space.
   5. Create a tab-like UI using IndexedStack and buttons to switch pages.
   6. Use IndexedStack with alignment and sizing together.
   7. Build a multi-step form using IndexedStack to switch between steps.

================================================================================
*/