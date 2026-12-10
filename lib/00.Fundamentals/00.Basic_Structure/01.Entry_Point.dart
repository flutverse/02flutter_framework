import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const EntryPointPracticeApp());
}

class EntryPointPracticeApp extends StatelessWidget {
  const EntryPointPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Entry Point - Container Practice')),
        body: Center(
          child: Container(
            width: 200,
            height: 200,
            color: Colors.green,
            alignment: Alignment.center,
            child: const Text(
              'Flutter Entry Point',
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Container)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Container ]

📌 Container-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - runApp()-এর মাধ্যমে রুট উইজেট হিসেবে স্ক্রিনে একটি উইজেট প্রদর্শন করা।
   - একটি বক্সে রঙ, প্যাডিং, মার্জিন, সাইজ ও অ্যালাইনমেন্ট প্রয়োগ করা।
   - Flutter অ্যাপের প্রবেশদ্বার (Entry Point) ও main()-এর ভূমিকা বোঝানো।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - color: বক্সের ব্যাকগ্রাউন্ড রঙ।
   - width / height: বক্সের নির্দিষ্ট সাইজ।
   - alignment: বক্সের ভেতরে চাইল্ডের অবস্থান।
   - child: কন্টেইনারের ভেতরে থাকা একটি সিঙ্গেল চাইল্ড উইজেট।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - একক চাইল্ড হোল্ডার (single-child widget)।
   - ডেকোরেশন, রঙ, সীমাবদ্ধতা (constraints) ও ট্রান্সফর্ম সমর্থন করে।
   - runApp() এর সরাসরি চাইল্ড হলে পুরো স্ক্রিন জুড়ি প্রসারিত হয়।

4. Child Relationship:
   - Container একটি single-child widget, শুধু একটি child গ্রহণ করে।
   - child-এর বাইরে কোনো children লিস্ট নেই।
   - অন্য উইজেটের child হিসেবে ব্যবহার করা যায়।

5. State Management:
   - Container একটি StatelessWidget।
   - নিজে কোনো স্টেট রক্ষণাবেক্ষণ করে না।
   - প্যারেন্ট রি-বিল্ড হলে কন্টেইনারের চাইল্ডও আপডেট হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - runApp()-এর ভেতরে সরাসরি রাখলে Container পুরো স্ক্রিন জুড়ি প্রসারিত হয় (BoxConstraints.tight(screenSize))।
   - main() হলো ডার্ট VM-এর এক্সিকিউশন শুরুর গেট।
   - runApp() ইঞ্জিনকে সক্রিয় করে এবং উইজেটটিকে স্ক্রিনের রুট করে।

📌 শেখার লক্ষ্য (Learning Objectives):
   - void main() এবং runApp()-এর ভূমিকা বোঝা।
   - Container কনস্ট্রাক্টরের গুরুত্বপূর্ণ প্যারামিটারগুলি শিখা।
   - single-child versus multi-child উইজেটের পার্থক্য বুঝা।
   - বক্সের রঙ, সাইজ ও অ্যালাইনমেন্ট নিয়ন্ত্রণ করা।

================================================================================
🇧🇩 3. CONTAINER – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Container(
  // 1. key
  // Type: Key?
  // Default: null
  // Values: Any valid Key (ValueKey, ObjectKey, UniqueKey, etc.)
  key: null,

  // 2. alignment
  // Type: AlignmentGeometry?
  // Default: Alignment.center
  // Values:
  // Alignment.center
  // Alignment.topLeft
  // Alignment.topRight
  // Alignment.bottomLeft
  // Alignment.bottomRight
  // Alignment.centerLeft
  // Alignment.centerRight
  // Alignment.topCenter
  // Alignment.bottomCenter
  alignment: Alignment.center,

  // 3. padding
  // Type: EdgeInsetsGeometry?
  // Default: EdgeInsets.zero
  // Values:
  // EdgeInsets.all(16.0)
  // EdgeInsets.symmetric(vertical: 10, horizontal: 20)
  // EdgeInsets.only(left: 8, right: 8, top: 4, bottom: 4)
  // EdgeInsets.zero
  padding: EdgeInsets.zero,

  // 4. color
  // Type: Color?
  // Default: null
  // Values: Any Color (Colors.red, Color(0xFFFF0000), etc.)
  color: null,

  // 5. decoration
  // Type: Decoration?
  // Default: null
  // Values: BoxDecoration, ShapeDecoration, etc.
  decoration: null,

  // 6. foregroundDecoration
  // Type: Decoration?
  // Default: null
  // Values: BoxDecoration, ShapeDecoration, etc.
  foregroundDecoration: null,

  // 7. width
  // Type: double?
  // Default: null (unconstrained by width)
  // Values: Any positive double (e.g., 200.0, double.infinity)
  width: null,

  // 8. height
  // Type: double?
  // Default: null (unconstrained by height)
  // Values: Any positive double (e.g., 200.0, double.infinity)
  height: null,

  // 9. constraints
  // Type: BoxConstraints
  // Default: const BoxConstraints() (min 0, max infinity)
  // Values:
  // BoxConstraints.tightFor(width: 100, height: 100)
  // BoxConstraints.expand()
  // BoxConstraints(maxHeight: 200)
  constraints: const BoxConstraints(),

  // 10. margin
  // Type: EdgeInsetsGeometry?
  // Default: EdgeInsets.zero
  // Values:
  // EdgeInsets.all(16.0)
  // EdgeInsets.symmetric(vertical: 10, horizontal: 20)
  // EdgeInsets.only(left: 8)
  margin: EdgeInsets.zero,

  // 11. transform
  // Type: Transform?
  // Default: null
  // Values: Transform.rotate, Transform.scale, Transform.translate, Matrix4
  transform: null,

  // 12. child
  // Type: Widget?
  // Default: null
  // Values: Any Widget (Text, Icon, Column, Row, etc.)
  child: null,

  // 13. clipBehavior
  // Type: Clip
  // Default: Clip.none
  // Values:
  // Clip.none
  // Clip.antiAlias
  // Clip.antiAliasWithSaveLayer
  // Clip.hardEdge
  clipBehavior: Clip.none,
);


================================================================================
🇧🇩 4. BOXDECORATION – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

BoxDecoration(
  // 1. color
  // Type: Color?
  // Default: null
  // Values: Any Color
  color: null,

  // 2. image
  // Type: DecorationImage?
  // Default: null
  // Values: DecorationImage(image: NetworkImage(...), fit: BoxFit.cover)
  image: null,

  // 3. border
  // Type: Border?
  // Default: null
  // Values:
  // Border.all(color: Colors.black, width: 2)
  // Border(bottom: BorderSide(color: Colors.blue, width: 1))
  border: null,

  // 4. borderRadius
  // Type: BorderRadius?
  // Default: null
  // Values:
  // BorderRadius.circular(12)
  // BorderRadius.only(topLeft: Radius.circular(8))
  borderRadius: null,

  // 5. boxShadow
  // Type: List<BoxShadow>?
  // Default: <BoxShadow>[] (empty list)
  // Values: [BoxShadow(color: Colors.black26, blurRadius: 4, offset: Offset(2, 2))]
  boxShadow: const <BoxShadow>[],

  // 6. gradient
  // Type: Gradient?
  // Default: null
  // Values:
  // LinearGradient(colors: [Colors.red, Colors.blue])
  // RadialGradient(colors: [Colors.white, Colors.black])
  gradient: null,

  // 7. backgroundBlendMode
  // Type: BlendMode?
  // Default: BlendMode.srcOver
  // Values:
  // BlendMode.srcOver
  // BlendMode.srcIn
  // BlendMode.dstOver
  // BlendMode.multiply
  backgroundBlendMode: BlendMode.srcOver,

  // 8. shape
  // Type: BoxShape
  // Default: BoxShape.rectangle
  // Values: BoxShape.rectangle, BoxShape.circle
  shape: BoxShape.rectangle,
);


================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic Container with Color and Size

Container(
  width: 150,
  height: 150,
  color: Colors.blue,
);

📌 B. Container with BoxDecoration (rounded corners + shadow)

Container(
  width: 200,
  height: 100,
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
    ],
  ),
  child: const Center(child: Text('Decorated Box')),
);

📌 C. Container with Padding, Margin and Alignment

Container(
  margin: const EdgeInsets.all(16),
  padding: const EdgeInsets.all(12),
  alignment: Alignment.centerRight,
  color: Colors.amber,
  child: const Text('Padded & Aligned'),
);

📌 D. Container as Full Screen (runApp root)

Container(color: Colors.deepPurple);

📌 E. Container with Gradient Background

Container(
  width: double.infinity,
  height: double.infinity,
  decoration: const BoxDecoration(
    gradient: LinearGradient(
      colors: [Colors.purple, Colors.pink],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  ),
);

📌 G. Important Related Widgets:
   - Container
   - BoxDecoration
   - DecoratedBox
   - Padding
   - SizedBox
   - ClipRRect
   - Center
   - Align

📌 H. Practice Tasks:
   1. Create a Container with width 100, height 100 and a red color.
   2. Add BorderRadius.circular(16) and a BoxShadow to a Container.
   3. Use EdgeInsets.all(20) padding and EdgeInsets.symmetric margin together.
   4. Make a full-screen Container using runApp() as the root widget.
   5. Apply a LinearGradient background to a Container.
   6. Center a Text inside a Container using alignment: Alignment.center.
   7. Wrap a Container inside a Center and observe the sizing behavior.

================================================================================
*/