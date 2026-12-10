// File: 05.Flex.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(      
        title: const Text('05.Flex Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Flex(
          direction: Axis.horizontal,// Axis.horizontal = Row, Axis.vertical = Column
          children: [
            Expanded(flex: 2, child: Container(height: 80, color: Colors.deepPurple)),
            Expanded(flex: 1, child: Container(height: 80, color: Colors.orange)),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. লার্নিংউইজেট ফোকাসড ব্যাখ্যা (Learning Widget Focused Explanation: Flex)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Flex ]

📌 Flex-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - direction নির্ভর করে Row বা Column-এর মতো flexible layout তৈরি করা।
   - Flex হলো Row এবং Column-এর আপপর (ABASE) ক্লাস।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - direction: শুধু Row নাকি Column হিসাবে কাজ করবে সেটি নির্ধারণ করে (Axis.horizontal / Axis.vertical)।
   - mainAxisAlignment: child-গুলোর main axis-এ placement নির্ধারণ করে।
   - crossAxisAlignment: child-গুলোর cross axis-এ placement নির্ধারণ করে।
   - mainAxisSize: child-গুলোর sizing behavior নির্ধারণ করে (max/ min/ expand)।
   - textDirection: text flow direction (ltr/rtl) নির্ধারণ করে।
   - verticalDirection: child-গুলোর vertical flow direction (down/up) নির্ধারণ করে।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Direction-dependent layout (Row or Column)
   - Flexible sizing
   - Multiple children
   - Text direction support
   - Vertical alignment options

4. Child Relationship:
   - Flex একটি SingleChildRenderObjectWidget।
   - Flex-এ একাধিক child parameter থাকে (List<Widget>)।
   - Flex শুধুমাত্র Row, Column, Stack, Flex, Wrap, ListView, GridView-এর মতো layout widget-র child হিসেবে ব্যবহার করা যায়।
   - Row এবং Column উভয়ই Flex থেকে তৈরি।

5. State Management:
   - Flex একটি StatelessWidget (যদি child-গুলোও Stateless হলে)।
   - Flex-এ কোনো state রাখে না, কিন্তু child-গুলো rebuild হলে Flex-ও rebuild হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - direction বাধ্যতামূলক (required) প্যারামিটার।
   - direction: Axis.horizontal হলে এটি Row-এর মতো কাজ করে।
   - direction: Axis.vertical হলে এটি Column-এর মতো কাজ করে।
   - Flex-এ mainAxisAlignment, crossAxisAlignment, mainAxisSize, textDirection, verticalDirection, textBaseline প্যারামিটার থাকে।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Flex Constructor বুঝতে পারা।
   - direction প্যারামিটার ব্যবহার জানা (horizontal/vertical)।
   - Flex ব্যবহার করে Row এবং Column তৈরি করা।
   - Row, Column এবং Flex এর সম্পর্ক বুঝতে পারা।
   - বাস্তব Application-এ Flex ব্যবহার করা।
*/

/*
================================================================================
🇧🇩 3. FLEX – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Flex({
  // 1. key
  // Type: Key?
  // Default: null
  // Values: any Key object or null
  Key? key,

  // 2. direction (REQUIRED)
  // Type: Axis
  // Default: required (no default)
  // Values: Axis.horizontal, Axis.vertical
  required Axis direction,

  // 3. mainAxisAlignment
  // Type: MainAxisAlignment
  // Default: MainAxisAlignment.start
  // Values: start, end, center, spaceBetween, spaceAround, spaceEvenly, stretch, justify
  MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,

  // 4. mainAxisSize
  // Type: MainAxisSize
  // Default: MainAxisSize.max
  // Values: min, max, expand
  MainAxisSize mainAxisSize = MainAxisSize.max,

  // 5. crossAxisAlignment
  // Type: CrossAxisAlignment
  // Default: CrossAxisAlignment.center
  // Values: start, end, center, stretch, baseline
  CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,

  // 6. textDirection
  // Type: TextDirection?
  // Default: null (uses Directionality.of(context))
  // Values: ltr, rtl
  TextDirection? textDirection,

  // 7. verticalDirection
  // Type: VerticalDirection
  // Default: VerticalDirection.down
  // Values: down, up
  VerticalDirection verticalDirection = VerticalDirection.down,

  // 8. textBaseline
  // Type: TextBaseline?
  // Default: null
  // Values: alphabetic, ideographic
  TextBaseline? textBaseline,

  // 9. children
  // Type: List<Widget>
  // Default: const <Widget>[]
  // Values: any list of Widgets
  List<Widget> children = const <Widget>[],
})
*/

/*
================================================================================
🇧🇩 4. FLEXFIT – ALL MAIN PROPERTIES WITH DEFAULT VALUES (Companion Class of Flex)
================================================================================

Flex-এর Companion Class হলো FlexFit। FlexFit হলো একটি Enum যা Flex-এর Expanded/Flexible child-এ fit প্যারামিটারের জন্য ব্যবহার করা হয়।

FlexFit Enum Values:
   // Type: FlexFit
   // Values:
   - FlexFit.tight: child-টিকে উপলব্ধ জায়গার ভেতর tightly fit করে (ইচ্ছা অনুযায়ী ছোট বা বড় হতে দেয় না)।
   - FlexFit.loose: child-টিকে উপলব্ধ জায়গার ভেতর loosely fit করে (ইচ্ছা অনুযায়ী ছোট বা বড় হতে দেয়)।

নোট: FlexFit এর কোনো constructor নেই, এটি একটি Enum। তাই এখানে Default Value column প্রযোজ্য নয়।
Flex এর Expanded/Flexible child-এ fit এর default হলো FlexFit.tight (Expanded) অথবা FlexFit.loose (Flexible)।
*/

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

🔸 Related Widgets:
   - Row: horizontal layout (Flex-এর direction: Axis.horizontal রূপ)।
   - Column: vertical layout (Flex-এর direction: Axis.vertical রূপ)।
   - Expanded: Flexible space-কে flex factor অনুযায়ী ভাগ করে।
   - Flexible: child-কে loose বা tight fit দেয়।
   - Spacer: flexible empty space দিয়ে child-এর মাঝে gap তৈরি করে।

🔸 Practice Snippet 1 – Flex horizontal (like Row):
Flex(
  direction: Axis.horizontal,
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: const <Widget>[
    Icon(Icons.home),
    Icon(Icons.star),
    Icon(Icons.settings),
  ],
)

🔸 Practice Snippet 2 – Flex vertical (like Column):
Flex(
  direction: Axis.vertical,
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: const <Widget>[
    Text("Top"),
    Text("Middle"),
    Text("Bottom"),
  ],
)

🔸 Practice Tasks:
   1. Flex(direction: Axis.horizontal) ব্যবহার করে তিনটি Icon সাজাও।
   2. Flex(direction: Axis.vertical) ব্যবহার করে তিনটি Text সাজাও।
   3. Flex-এ mainAxisAlignment: spaceEvenly দিয়ে child সাজাও।
   4. Flex-এ crossAxisAlignment: stretch দিয়ে দেখাও।
   5. Flex-এ Expanded ব্যবহার করে ratio 2:1 দেখাও।

🔸 Key Takeaway:
   Flex হলো Row এবং Column এর আপপর ক্লাস, direction অনুযায়ী Row বা Column হিসেবে কাজ করে।
*/