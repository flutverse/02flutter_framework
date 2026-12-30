// File: 04.Flexible.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        // 🏷️ title: the primary text shown in the app bar.
        // 🔹 Type: Widget   📋 Default: null   Values: any Widget (commonly Text)
        title: const Text('04.Flexible Practice'),
        // 🏷️ backgroundColor: the background color of the app bar.
        // 🔹 Type: Color?   📋 Default: null   Values: any Color (e.g., Colors.deepPurple)
        backgroundColor: Colors.teal,
        // 🏷️ foregroundColor: the color of icons and text in the app bar.
        // 🔹 Type: Color?   📋 Default: null   Values: any Color (e.g., Colors.white)
        
      ),
      body: Center(
        child: Row(
          children: <Widget>[
            // 🏷️ flex: how much of the available space this Flexible should take relative to siblings.
            // 🔹 Type: int   📋 Default: 1   Values: any positive int
            // 🏷️ fit: whether the child should be tightly or loosely fit into the available space.
            // 🔹 Type: FlexFit   📋 Default: FlexFit.loose   Values: FlexFit.tight, FlexFit.loose
            // 🏷️ child: the widget to place inside this Flexible.
            // 🔹 Type: Widget   📋 Default: required   Values: any Widget
            Flexible(
              flex: 1,
              fit: FlexFit.loose,
              child: Container(height: 80, color: Colors.blue),
            ),
            Container(width: 80, height: 80, color: Colors.orange),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. লার্নিংউইজেট ফোকাসড ব্যাখ্যা (Learning Widget Focused Explanation: Flexible)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ Row ➔ [ 🎯 Flexible ]

📌 Flexible-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Flex parent-এর main axis-এ child-এর জন্য flex space বরাদ্দ করে।
   - FlexFit.loose হলে child বরাদ্দ জায়গার চেয়ে ছোট হতে পারে;
     FlexFit.tight হলে child-কে পুরো বরাদ্দ জায়গা নিতে হয়।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - flex: এই Flexible কতটুকু জায়গা নেবে (sibling Flexible/Expanded-এর সাপেক্ষে)।
   - fit: child-টি tight নাকি loose fit পাবে (FlexFit.tight / FlexFit.loose)।
   - child: Flexible-এর ভেতরে রাখা যাবে(widget)।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Flex-factor-based space allocation
   - Tight or loose fit option
   - Works as a child of Row, Column, or Flex
   - Expanded হলো Flexible-এর tight-fit ব্যবহার

4. Child Relationship:
   - Flexible একটি ParentDataWidget<FlexParentData>।
   - Flexible শুধুমাত্র Row, Column, বা Flex-এর child হিসেবে ব্যবহার করা যায়।
   - Flexible-এর সাথে অবশ্যই একটি child থাকতে হবে।
   - Expanded হলো Flexible এর সাব ক্লাস।

5. State Management:
   - Flexible নিজে stateful widget নয়; এটি parent Flex-এর child-এ flex ও fit parent data সরবরাহ করে।
   - Child-এর নিজস্ব state থাকতে পারে বা নাও থাকতে পারে।

6. গুরুত্বপূর্ণ বিষয়:
   - Flexible শুধু Row, Column, বা Flex-এর ভেতরে ব্যবহার করা যায়।
   - flex-এর মান শূন্য বা তার বেশি হতে পারে।
   - fit-এর default হলো FlexFit.loose; Expanded ব্যবহার করে FlexFit.tight পাওয়া যায়।
   - Flexible-এর child-টি বাধ্যতামূলক (required)।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Flexible Constructor বুঝতে পারা।
   - flex এবং fit প্যারামিটার ব্যবহার জানা।
   - Row/Column-এ Flexible ব্যবহার করে space বণ্টন করা।
   - Expanded এবং Flexible এর পার্থক্য বুঝতে পারা।
   - বাস্তব Application-এ Flexible ব্যবহার করা।
*/

/*
================================================================================
🇧🇩 3. FLEXIBLE – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Flexible({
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

  // 3. fit
  // Type: FlexFit
  // Default: FlexFit.loose
  // Values: FlexFit.tight, FlexFit.loose
  FlexFit fit = FlexFit.loose,

  // 4. child (REQUIRED)
  // Type: Widget
  // Default: required (no default)
  // Values: any Widget
  required Widget child,
})
*/

/*
================================================================================
🇧🇩 4. FLEXFIT – ALL MAIN PROPERTIES WITH DEFAULT VALUES (Companion Class of Flexible)
================================================================================

Flexible-এর Companion Class হলো FlexFit। FlexFit হলো একটি Enum যা Flexible এবং Expanded-এ fit প্যারামিটারের জন্য ব্যবহার করা হয়।

FlexFit Enum Values:
   // Type: FlexFit
   // Values:
   - FlexFit.tight: child-কে বরাদ্দ main-axis space পুরোটা নিতে বাধ্য করে।
   - FlexFit.loose: child-কে বরাদ্দ space-এর সর্বোচ্চ সীমা দেয়; child চাইলে ছোট হতে পারে।

নোট: FlexFit এর কোনো constructor নেই, এটি একটি Enum। তাই এখানে Default Value column প্রযোজ্য নয়।
Flexible-এ fit-এর default হলো FlexFit.loose।
*/

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

🔸 Related Widgets:
   - Expanded: Flexible-এর subclass; FlexFit.tight ব্যবহার করে।
   - Row: horizontal layout যেখানে Flexible ব্যবহার করা যায়।
   - Column: vertical layout যেখানে Flexible ব্যবহার করা যায়।
   - Flex: direction অনুযায়ী Row বা Column তৈরি করে।
   - Spacer: flexible empty space দিয়ে child-এর মাঝে gap তৈরি করে।

🔸 Practice Snippet 1 – Row with Flexible (loose fit):
Row(
  children: <Widget>[
    Flexible(flex: 1, fit: FlexFit.loose, child: Container(height: 80, color: Colors.blue)),
    Container(width: 80, height: 80, color: Colors.orange),
  ],
)

🔸 Practice Snippet 2 – Row with Flexible (tight fit):
Row(
  children: <Widget>[
    Flexible(flex: 1, fit: FlexFit.tight, child: Container(height: 80, color: Colors.green)),
    Container(width: 80, height: 80, color: Colors.red),
  ],
)

🔸 Practice Tasks:
   1. Row তৈরি করে Flexible(fit: FlexFit.loose) এবং Flexible(fit: FlexFit.tight) ব্যবহার করে পার্থক্য দেখাও।
   2. Column তৈরি করে দুই Flexible ব্যবহার করে ratio 2:1 দেখাও।
   3. Flexible ব্যবহার করে ছয়(Icons) বসানো এবং flex বিভিন্ন দিয়ে দেখাও।
   4. Flexible এবং Expanded একসাথে একই Row-এ ব্যবহার করো।
   5. Flexible ব্যবহার করে একটি Responsive gallery বanao।

🔸 Key Takeaway:
   Flexible হলো Flex-এর child-এর জন্য flex ও fit parent data নির্ধারণ করে।
   Expanded হলো Flexible-এর subclass, যার fit হলো FlexFit.tight।
*/