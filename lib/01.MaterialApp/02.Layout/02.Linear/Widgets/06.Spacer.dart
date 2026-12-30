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
        backgroundColor: Colors.teal,
        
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
   - Spacer একটি StatelessWidget।
   - এটি build method-এ Flexible ও SizedBox.shrink() ব্যবহার করে flexible empty space তৈরি করে।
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
  // Values: any non-negative int (>= 0)
  int flex = 1,
})
*/

/*
================================================================================
🇧🇩 4. SPACER কীভাবে কাজ করে (How Spacer Works)
================================================================================

Spacer-এর নিজস্ব companion class বা অতিরিক্ত layout properties নেই।
Spacer একটি StatelessWidget, যা internally Flexible ব্যবহার করে
একটি SizedBox.shrink() child-কে flex space দেয়।

Conceptual implementation:

Flexible(
  flex: flex,
  child: const SizedBox.shrink(),
)

Spacer-এর flex মান parent Row, Column বা Flex-এর অন্য flex
children-এর সঙ্গে অনুপাতে অবশিষ্ট main-axis space ভাগ করে।

মনে রাখবে:
  - Spacer-এর constructor-এ key ও flex থাকে।
  - direction, alignment, children ইত্যাদি Spacer-এর properties নয়;
    এগুলো parent Flex/Row/Column-এর properties।
  - Spacer-এর flex default হলো 1।
*/
 
/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

🔸 Related Widgets:
   - Expanded: নির্ধারিত flex space পুরোটা পূরণ করে।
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
   Spacer হলো StatelessWidget, যা Flexible ও SizedBox.shrink() ব্যবহার করে
   Row/Column/Flex-এ flexible empty space তৈরি করে।


/*
================================================================================
6. IMPORTANT RULE — UNBOUNDED MAIN-AXIS SPACE
================================================================================

Spacer uses flex space inside its Flex parent. It therefore needs
finite main-axis space to distribute.

A Spacer inside a Column that is the child of a vertical
SingleChildScrollView usually causes an unbounded-flex layout error,
because the scroll view does not provide a finite height to divide.

Use Spacer only when the parent Flex has bounded main-axis space.
For scrollable content, use ordinary spacing such as SizedBox,
or another layout that does not require flex space.
*/
*/