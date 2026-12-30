import 'package:flutter/material.dart';

void main() {
  runApp(const ContainerPracticeApp());
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

class ContainerPracticeApp extends StatelessWidget {
  const ContainerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Container Widget Practice')),
        body: Center(
          child: Container(
            width: 200,
            height: 150,
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.all(10),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.teal,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black, width: 2),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8,
                  offset: Offset(3, 4),
                ),
              ],
            ),
            child: const Text(
              'Hello Container!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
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
   - অন্য উইজেটের জন্য একটি বক্স তৈরি করা।
   - Padding, Margin, Border, Color এবং Shadow প্রয়োগ করা।
   - Child Widgetের অবস্থান এবং সাইজ নিয়ন্ত্রণ করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - width ও height: Container-এর সীমাবদ্ধতা নির্ধারণ করে।
   - padding: ভেতরের জায়গা (inner space) নিয়ন্ত্রণ করে।
   - margin: বাইরের জায়গা (outer space) নিয়ন্ত্রণ করে।
   - alignment: Child Widget-এর অবস্থান নির্ধারণ করে।
   - decoration: রঙ, বর্ডার, বর্ডার রেডিয়াস, বক্স শ্যাডো সহ সজ্জা করে।
   - child: মধ্যে থাকা Widget-কে ধরে রাখে।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Box Decoration (বক্স সজ্জা)
   - Padding এবং Margin
   - Child Alignment
   - Background Color
   - Border এবং Box Shadow
   - Constrained Size

4. Child Relationship:
   - Container একটি StatelessWidget, যা একাধিক layout ও painting widget একত্র করে।
   - এর একটি child প্যারামিটার থাকে।
   - Child optional এবং nullable।

5. State Management:
   - Container একটি StatelessWidget।
   - নিজে কোনো State রাখে না।
   - Parent State পরিবর্তন করলে Container পুনরায় তৈরি হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - width ও height না দিলে Container child মোতাবেক সাইজ নেয়।
   - padding এবং margin এর পার্থক্য করতে হয়।
   - decoration ব্যবহার করলে color প্যারামিটার ব্যবহার করা যায় না (BoxDecoration এর ভেতর color দিয়ে দিন)।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Container Constructor বুঝতে পারা।
   - প্রতিটি Property-এর কাজ ও Default Value জানা।
   - BoxDecoration-এর মাধ্যমে Container সজ্জা করা।
   - Padding এবং Margin সঠিকভাবে প্রয়োগ করা।
   - বাস্তব Application-এ Container ব্যবহার করতে পারা।

================================================================================
🇧🇩 3. CONTAINER – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Container(
  // 1. key
  // Type: Key?
  // Default: null
  // Values: Any Key object
  key: null,

  // 2. alignment
  // Type: AlignmentGeometry?
  // Default: null (no alignment wrapper is added unless alignment is supplied)
  // Values: Alignment.center, Alignment.topLeft, Alignment.bottomRight, FractionalOffset, etc.
  alignment: null,

  // 3. padding
  // Type: EdgeInsetsGeometry?
  // Default: null
  // Values: EdgeInsets.all(), EdgeInsets.symmetric(), EdgeInsets.fromLTRB(), etc.
  padding: null,

  // 4. color
  // Type: Color?
  // Default: null
  // Cannot be used together with decoration.
  // Use decoration: BoxDecoration(color: ...) when decoration is also needed.
  color: null,

  // 5. decoration
  // Type: Decoration?
  // Default: null
  // Values: BoxDecoration(), ShapeDecoration(), etc.
  decoration: null,

  // 6. foregroundDecoration
  // Type: Decoration?
  // Default: null
  // Values: BoxDecoration(), etc.
  foregroundDecoration: null,

  // 7. width
  // Type: double?
  // Default: null (sizes to child or constraints)
  // Values: Any positive double
  width: null,

  // 8. height
  // Type: double?
  // Default: null (sizes to child or constraints)
  // Values: Any positive double
  height: null,

  // 9. constraints
  // Type: BoxConstraints?
  // Default: null
  // Values: BoxConstraints(), BoxConstraints.expand(), BoxConstraints.tight(), etc.
  constraints: null,

  // 10. margin
  // Type: EdgeInsetsGeometry?
  // Default: null
  // Values: EdgeInsets.all(), EdgeInsets.symmetric(), EdgeInsets.fromLTRB(), etc.
  margin: null,

  // 11. transform
  // Type: Matrix4?
  // Default: null
  // Values: Matrix4.identity(), Matrix4.rotationZ(), Matrix4.translationValues(), etc.
  transform: null,

  // 12. transformAlignment
  // Type: AlignmentGeometry?
  // Default: null
  transformAlignment: null,

  // 13. isAntiAlias
  // Type: bool
  // Default: true
  isAntiAlias: true,

  // 14. child
  // Type: Widget?
  // Default: null
  // Values: Any Widget
  child: null,

  // 15. clipBehavior
  // Type: Clip?
  // Default: Clip.none
  // Values: Clip.none, Clip.hardEdge, Clip.antiAlias, Clip.antiAliasWithSaveLayer
  clipBehavior: Clip.none,
);
*/
/*
================================================================================
🇧🇩 4. BOXDECORATION – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

BoxDecoration(
  // 1. color
  // Type: Color?
  // Default: null
  // Values: Colors.red, Colors.blue, Colors.teal, etc.
  color: null,

  // 2. image
  // Type: DecorationImage?
  // Default: null
  // Values: DecorationImage(image: ...), etc.
  image: null,

  // 3. border
  // Type: Border?
  // Default: null
  // Values: Border.all(), Border.symmetric(), etc.
  border: null,

  // 4. borderRadius
  // Type: BorderRadius?
  // Default: null
  // Values: BorderRadius.circular(), BorderRadius.all(), BorderRadius.only(), etc.
  borderRadius: null,

  // 5. boxShadow
  // Type: List<BoxShadow>?
  // Default: null
  // Values: [BoxShadow(...)], []
  boxShadow: null,

  // 6. gradient
  // Type: Gradient?
  // Default: null
  // Values: LinearGradient(), RadialGradient(), SweepGradient()
  gradient: null,

  // 7. backgroundBlendMode
  // Type: BlendMode?
  // Default: null (paints using the normal srcOver blend mode)
  // Values: BlendMode.srcOver, BlendMode.dstIn, BlendMode.multiply, etc.
  backgroundBlendMode: null,

  // 8. shape
  // Type: BoxShape?
  // Default: BoxShape.rectangle
  // Values: BoxShape.rectangle, BoxShape.circle
  shape: BoxShape.rectangle,

);
*/
/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic Container with Color

Container(
  width: 100,
  height: 100,
  color: Colors.blue,
);

📌 B. Container with BoxDecoration

Container(
  width: 200,
  height: 150,
  decoration: BoxDecoration(
    color: Colors.green,
    borderRadius: BorderRadius.circular(12),
    boxShadow: [
      BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(2, 2)),
    ],
  ),
  child: const Text('Decorated Container'),
);

📌 C. Container with Padding and Margin

Container(
  padding: const EdgeInsets.all(20),
  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  child: const Text('Padded and Margined Container'),
);

📌 D. Container with Alignment

Container(
  width: 150,
  height: 150,
  color: Colors.orange,
  alignment: Alignment.bottomRight,
  child: const Text('Aligned Text'),
);

📌 E. Container with Constraints

Container(
  constraints: const BoxConstraints.expand(width: 200, height: 100),
  color: Colors.purple,
  child: const Text('Constrained Container'),
);

📌 Important Related Widgets:
   - BoxDecoration
   - Padding
   - Margin
   - SizedBox
   - DecoratedBox
   - ConstrainedBox
   - Align

📌 H. Practice Tasks:
   1. Create a Container with a red background color and rounded corners.
   2. Add padding and margin to a Container.
   3. Apply BoxShadow to a Container.
   4. Create a circular Container using BoxShape.circle.
   5. Use BoxDecoration with a gradient background.
   6. Center a child widget inside a Container using alignment.
   7. Create a Container with a border and border radius.

================================================================================
*/