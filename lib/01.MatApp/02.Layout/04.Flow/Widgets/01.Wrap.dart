import 'package:flutter/material.dart';

void main() => runApp(const WrapPracticeApp());

class WrapPracticeApp extends StatelessWidget {
  const WrapPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Wrap Widget Practice')),
        body: const Center(
          child: const Wrap(
            direction: Axis.horizontal, // 🏷️
            alignment: WrapAlignment.center, // 🔹
            spacing: 8, // 📋
            runSpacing: 8, // 📋
            runAlignment: WrapAlignment.center, // 🔹
            crossAxisAlignment: WrapCrossAlignment.center, // 🔹
            children: const [
              Chip(label: Text('One')),
              Chip(label: Text('Two')),
              Chip(label: Text('Three')),
            ],
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Wrap)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Wrap ]

📌 Wrap-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - direction অনুযায়ী child-গুলোকে horizontal বা vertical সাজায়; main-axis
     space শেষ হলে পরের run তৈরি করে।
   - horizontal direction-এ run সাধারণত উপর থেকে নিচে তৈরি হয়; vertical
     direction-এ run বাম থেকে ডানে তৈরি হয়। textDirection ও verticalDirection
     অনুযায়ী run-এর দিক পরিবর্তিত হতে পারে।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - direction: সাজানোর দিক (horizontal/vertical)।
   - alignment: প্রতিটি run-এর main-axis বরাবর child-গুলোর অবস্থান নির্ধারণ করে।
   - runAlignment: available cross-axis space-এর মধ্যে run-গুলোর অবস্থান
     নির্ধারণ করে; অতিরিক্ত cross-axis space না থাকলে প্রভাব দেখা যায় না।
   - crossAxisAlignment: একই run-এর child-গুলোকে cross-axis বরাবর align করে।
   - direction horizontal হলে main axis horizontal এবং cross axis vertical;
     direction vertical হলে main axis vertical এবং cross axis horizontal।
   - spacing: একই run-এর child-দের মধ্যে ফাঁক।
   - runSpacing: run-গুলোর মধ্যে ফাঁক।
   - children: প্রদর্শনের Widget তালিকা।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Wrap Constructor বুঝতে পারা।
   - প্রতিটি Property-এর কাজ ও Default Value জানা।

================================================================================
🇧🇩 3. WRAP – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Wrap(
  // 1. key
  // Type: Key?
  // Default: null
  // Values: Any Key object
  key: null,

  // 2. direction
  // Type: Axis
  // Default: Axis.horizontal
  // Values: Axis.horizontal, Axis.vertical
  direction: Axis.horizontal,

  // 3. alignment
  // Type: WrapAlignment
  // Default: WrapAlignment.start
  // Values: start, end, center, spaceBetween, spaceAround, spaceEvenly
  alignment: WrapAlignment.start,

  // 4. spacing
  // Type: double
  // Default: 0.0
  // Values: Any non-negative double
  spacing: 0.0,

  // 5. runAlignment
  // Type: WrapAlignment
  // Default: WrapAlignment.start
  // Values: start, end, center, spaceBetween, spaceAround, spaceEvenly
  runAlignment: WrapAlignment.start,

  // 6. runSpacing
  // Type: double
  // Default: 0.0
  // Values: Any non-negative double
  runSpacing: 0.0,

  // 7. crossAxisAlignment
  // Type: WrapCrossAlignment
  // Default: WrapCrossAlignment.start
  // Values: start, end, center
  crossAxisAlignment: WrapCrossAlignment.start,

  // 8. textDirection
  // Type: TextDirection?
  // Default: null
  // Values: TextDirection.ltr, TextDirection.rtl
  textDirection: null,

  // 9. verticalDirection
  // Type: VerticalDirection
  // Default: VerticalDirection.down
  // Values: VerticalDirection.up, VerticalDirection.down
  verticalDirection: VerticalDirection.down,

  // 10. clipBehavior
  // Type: Clip
  // Default: Clip.none
  // Values: Clip.none, Clip.hardEdge, Clip.antiAlias, Clip.antiAliasWithSaveLayer
  clipBehavior: Clip.none,

  // 11. children
  // Type: List<Widget>
  // Default: const <Widget>[]
  // Values: Any list of Widget
  children: const <Widget>[],
);

================================================================================
🇧🇩 4. WRAPALIGNMENT & WRAPCROSSALIGNMENT – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

// WrapAlignment (enum)
// Values: start, end, center, spaceBetween, spaceAround, spaceEvenly

// WrapCrossAlignment (enum)
// Values: start, end, center

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Wrap with spacing and multiple runs
Wrap(
  spacing: 8,
  runSpacing: 12,
  children: const [
    Chip(label: Text('One')),
    Chip(label: Text('Two')),
    Chip(label: Text('Three')),
    Chip(label: Text('Four')),
    Chip(label: Text('Five')),
    Chip(label: Text('Six')),
  ],
);

📌 B. Vertical Wrap
Wrap(
  direction: Axis.vertical,
  spacing: 8,
  runSpacing: 12,
  children: const [
    Chip(label: Text('One')),
    Chip(label: Text('Two')),
    Chip(label: Text('Three')),
    Chip(label: Text('Four')),
    Chip(label: Text('Five')),
    Chip(label: Text('Six')),
  ],
);

📌 Important Related Widgets:
   - Row
   - Column
   - Flow

📌 H. Practice Tasks:
   1. Create a Wrap with chips that wrap to next line.
   2. Change spacing and runSpacing.
   3. Use WrapAlignment.spaceEvenly.
   4. Switch to vertical direction.
   5. Combine with Chip and Icon widgets.

================================================================================
*/
