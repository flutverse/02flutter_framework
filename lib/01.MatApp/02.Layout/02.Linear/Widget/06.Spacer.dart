// File: 06.Spacer.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
       
        title: const Text('06.Spacer Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Row(
          children: [
            const Spacer(flex: 2),
            const Icon(Icons.menu),
            const Spacer(flex: 1),
            const Icon(Icons.search),
            const Spacer(flex: 2),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. লার্নিংউইজেট ফোকাসড ব্যাখ্যা (Learning Widget Focused Explanation: Spacer)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ Row ➔ [ 🎯 Spacer ]

📌 Spacer-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - flexible empty space দিয়ে child-এর মাঝে gap তৈরি করা।
   - Row বা Column-এ child-গুলোর মধ্যে space বণ্টন করে।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - flex: এই Spacer কতটুকু empty space নেবে (sibling Spacer/Expanded-ের সাপেক্ষে)।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Flexible empty space
   - Flex factor based distribution
   - Works with Row, Column, Flex
   - শুধু space তৈরি করে, কোনো child নেয় না

4. Child Relationship:
   - Spacer একটি Flexible এর সাব ক্লাস।
   - Spacer একটি SingleChildRenderObjectWidget।
   - Spacer শুধুমাত্র Row, Column, বা Flex-এর child হিসেবে ব্যবহার করা যায়।
   - Spacer- এর কোনো child থাকে না (child parameter নেই)।

5. State Management:
   - Spacer একটি StatelessWidget।
   - Spacer-এ কোনো state রাখে না।

6. গুরুত্বপূর্ণ বিষয়:
   - Spacer শুধু Row, Column, বা Flex-এর ভেতরে ব্যবহার করা যায়।
   - flex এর মান অবশ্যই শূন্য-er বেশি হতে হবে।
   - Spacer- এর default flex হলো 1।
   - Spacer- এর কোনো child parameter নেই।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Spacer Constructor বুঝতে পারা।
   - flex প্যারামিটার ব্যবহার জানা।
   - Row/Column-এ Spacer ব্যবহার করে gap তৈরি করা।
   - Expanded এবং Spacer এর পার্থক্য বুঝতে পারা।
   - বাস্তব Application-এ Spacer ব্যবহার করা।
*/

/*
================================================================================
🇧🇩 3. SPACER – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Spacer({
  // 1. key
  // Type: Key?
  // Default: null
  // Values: any Key object or null
  Key? key,

  // 2. flex
  // Type: int
  // Default: 1
  // Values: any positive int (> 0)
  int flex = 1,
})
*/

/*
================================================================================
🇧🇩 4. FLEX – ALL MAIN PROPERTIES WITH DEFAULT VALUES (Companion Class of Spacer)
================================================================================

Spacer-এর কোনো আলাদা Companion Class নেই (কোনো child-স Норвегіয়ে fit নেই), তাই এখানে Flex ক্লাসের প্রযোজ্য Property-গুলো দেওয়া হলো যেগুলো Spacer-এюза করা যায় (flex এর西亚ে)।

Flex({
  // 1. key
  // Type: Key?
  // Default: null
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
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

🔸 Related Widgets:
   - Expanded: Flexible space-কে flex factor অনুযায়ী ভাগ করে (child আছে)।
   - Flexible: child-কে loose বা tight fit দেয় (child আছে)।
   - Row: horizontal layout যেখানে Spacer ব্যবহার করা যায়।
   - Column: vertical layout যেখানে Spacer ব্যবহার করা যায়।
   - Flex: direction অনুযায়ী Row বা Column তৈরি করে।

🔸 Practice Snippet 1 – Row with Spacer:
Row(
  children: const <Widget>[
    Spacer(flex: 1),
    Icon(Icons.menu),
    Spacer(flex: 2),
    Icon(Icons.search),
    Spacer(flex: 1),
  ],
)

🔸 Practice Snippet 2 – Column with Spacer:
Column(
  children: const <Widget>[
    Spacer(flex: 1),
    Text("Top"),
    Spacer(flex: 2),
    Text("Middle"),
    Spacer(flex: 1),
  ],
)

🔸 Practice Tasks:
   1. Row তৈরি করে তিনটি Icon এবং Spacer ব্যবহার করে equal gap তৈরি করো।
   2. Column তৈরি করে Spacer ব্যবহার করে middle-এ gap তৈরি করো।
   3. Spacer(flex: 2) এবং Spacer(flex: 1) ব্যবহার করে unequal gap দেখাও।
   4. Row-এ Spacer এবং Expanded একসাথে ব্যবহার করো।
   5. Column-এ Spacer ব্যবহার করে একটি Responsive form layout বanao।

🔸 Key Takeaway:
   Spacer হলো Flexible এর সাব ক্লাস যা Row/Column/Flex-এ flexible empty space তৈরি করে।
   Spacer- এর কোনো child নেই, শুধু flex প্যারামিটার আছে।
*/