import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const ChildChildrenPracticeApp());
}

class ChildChildrenPracticeApp extends StatelessWidget {
  const ChildChildrenPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Child & Children Widget')),
        body: Center(
          child: const Column(
            children: [
              Text('First child'),
              Text('Second child'),
              Text('Third child'),
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Center / Column)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Column ] ➔ Text

📌 Center / Column-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Center: তার সিঙ্গেল চাইল্ডকে উপলব্ধ জায়গার মাঝখানে অবস্থান দান।
   - Column: তারচাইল্ডগুলিকে উল্লম্বভাবে (উপর-নিচে) সাজানো।
   - child (সিঙ্গেল) বনাম children (মাল্টি) পার্থক্য বোঝানো।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - Center.child: সিঙ্গেল চাইল্ড উইজেট।
   - Column.children: চাইল্ড উইজেটের লিস্ট।
   - Column.mainAxisAlignment: উলম্ব অক্ষের বরাবর চাইল্ডের আলignment।
   - Column.crossAxisAlignment: অনুভূমিক অক্ষের বরাবর চাইল্ডের অ্যালাইনমেন্ট।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Center একটি single-child widget।
   - Column একটি multi-child widget।
   - const constructor ব্যবহার করলে compile-time constant Widget তৈরি করা যায়।
   - একই constant configuration-এর Widget পুনরায় তৈরি হলে Dart constant
     canonicalization-এর মাধ্যমে একই canonical instance ব্যবহার করতে পারে।
   - তবে const ব্যবহার করলেই প্রতিটি ক্ষেত্রে দৃশ্যমান performance improvement
     হবে—এমন নিশ্চয়তা নেই।

4. Child Relationship:
   - Center ➔ শুধুমাত্র একটি child গ্রহণ করে।
   - Column ➔ children নামে Widget-এর List গ্রহণ করে এবং একাধিক child
     Widget-কে উল্লম্বভাবে সাজায়।
   - Center এবং Column উভয়ই অন্য উইজেটের child হিসেবে ব্যবহার করা যায়।

5. State Management:
   - Center এবং Column উভয়ই StatelessWidget।
   - নিজে কোনো স্টেট রক্ষণাবেক্ষণ করে না।
   - প্যারেন্ট রি-বিল্ড হলে চাইল্ডগুলোও আপডেট হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - Center তার parent-এর দেওয়া constraints অনুযায়ী উপলব্ধ জায়গার মধ্যে
     child-কে মাঝখানে রাখে। Scaffold-এর body-তে ব্যবহার করলে সাধারণত body-এর
     উপলব্ধ জায়গা পায়।
   - Column parent-এর constraints অনুযায়ী layout করে। সাধারণত এটি cross axis-এ
     উপলব্ধ জায়গা নেয় এবং main axis-এ সর্বোচ্চ উপলব্ধ জায়গা ব্যবহার করে।
   - Column-এর vertical constraints unbounded হলে Expanded/Flexible-এর মতো
     flex child ব্যবহার করলে layout error হতে পারে।
   - const কীওয়ার্ড ব্যবহার করে উভয় উইজেট কনস্ট্যান্ট করা যাবে।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Center ও Column কনস্ট্রাক্টরের প্যারামিটারগুলি শিখা।
   - child বনাম children পার্থক্য বুঝা।
   - মাল্টি-চাইল্ড উইজেটে const কীভাবে কাজ করে তা শেখা।
   - অক্ষ অনুযায়ী চাইল্ড অ্যালাইনমেন্ট নিয়ন্ত্রণ করা।

================================================================================
🇧🇩 3. COLUMN – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Column(
  // 1. key
  // Type: Key?
  // Default: null
  key: null,

  // 2. mainAxisAlignment
  // Type: MainAxisAlignment?
  // Default: MainAxisAlignment.start
  // Values:
  // MainAxisAlignment.start
  // MainAxisAlignment.end
  // MainAxisAlignment.center
  // MainAxisAlignment.spaceBetween
  // MainAxisAlignment.spaceAround
  // MainAxisAlignment.spaceEvenly
  mainAxisAlignment: MainAxisAlignment.start,

  // 3. mainAxisSize
  // Type: MainAxisSize
  // Default: MainAxisSize.max
  // Values: MainAxisSize.max, MainAxisSize.min
  mainAxisSize: MainAxisSize.max,

  // 4. crossAxisAlignment
  // Type: CrossAxisAlignment?
  // Default: CrossAxisAlignment.center
  // Values:
  // CrossAxisAlignment.start
  // CrossAxisAlignment.end
  // CrossAxisAlignment.center
  // CrossAxisAlignment.stretch
  // CrossAxisAlignment.baseline
  crossAxisAlignment: CrossAxisAlignment.center,

  // 5. textDirection
  // Type: TextDirection?
  // Default: null
  // Values: TextDirection.ltr, TextDirection.rtl
  textDirection: null,

  // 6. verticalDirection
  // Type: VerticalDirection?
  // Default: VerticalDirection.down
  // Values: VerticalDirection.down, VerticalDirection.up
  verticalDirection: VerticalDirection.down,

  // 7. textBaseline
  // Type: TextBaseline?
  // Default: null
  // Values: TextBaseline.alphabetic, TextBaseline.ideographic
  textBaseline: null,

  // 8. children
  // Type: List<Widget>
  // Default: const <Widget>[] (empty list)
  // Values: [Text(...), Icon(...), Container(...), ...]
  children: const <Widget>[],
);


================================================================================
🇧🇩 4. CENTER – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

Center(
  // 1. key
  // Type: Key?
  // Default: null
  key: null,

  // 2. widthFactor
  // Type: double?
  // Default: null
  // Values: Any positive double (e.g., 1.0, 2.0)
  widthFactor: null,

  // 3. heightFactor
  // Type: double?
  // Default: null
  // Values: Any positive double (e.g., 1.0, 2.0)
  heightFactor: null,

  // 4. child
  // Type: Widget?
  // Default: null
  // Values: Any Widget (Text, Icon, Column, Container, etc.)
  child: null,
);


================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic Center with a Child

Center(
  child: Text('Centered Text'),
);

📌 B. Column with MainAxisAlignment and CrossAxisAlignment

Column(
  mainAxisAlignment: MainAxisAlignment.center,
  crossAxisAlignment: CrossAxisAlignment.stretch,
  children: [
    Container(height: 50, color: Colors.red),
    Container(height: 50, color: Colors.green),
    Container(height: 50, color: Colors.blue),
  ],
);

📌 C. Column Inside Center (Full Screen Centering)

Center(
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(Icons.star, size: 60),
      const Text('Centered Column'),
    ],
  ),
);

📌 D. Row vs Column Comparison

Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: const [Icon(Icons.home), Icon(Icons.search), Icon(Icons.person)],
);

📌 G. Important Related Widgets:
   - Center
   - Column
   - Row
   - SizedBox
   - Spacer
   - Expanded
   - Flexible
   - Align

📌 H. Practice Tasks:
   1. Create a Column with 3 Text children and center them vertically.
   2. Use MainAxisAlignment.spaceBetween in a Column.
   3. Wrap a Column inside a Center and observe full-screen centering.
   4. Set crossAxisAlignment: CrossAxisAlignment.stretch on a Column.
   5. Use MainAxisSize.min so the Column takes only needed height.
   6. Create a Row with 3 Icons spaced evenly.
   7. Compare child (Center) vs children (Column) behavior.

================================================================================
*/