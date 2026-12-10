// File: 03.Expanded.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.Expanded Practice'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Row(
          children: <Widget>[
            Expanded(child: Container(height: 80, color: Colors.deepPurple)),
            Expanded(child: Container(height: 80, color: Colors.orange)),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. লার্নিংউইজেট ফোকাসড ব্যাখ্যা (Learning Widget Focused Explanation: Expanded)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ Row ➔ [ 🎯 Expanded ]

📌 Expanded-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - flexible space-কে flex factor অনুযায়ী ভাগ করা।
   - Row বা Column-এর মধ্যে child-কে বাকি জায়গা দিয়ে পূর্ণ করে দেয়।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - flex: এই Expanded কতটুকু জায়গা নেবে (sibling Expanded-এর সাপেক্ষে)।
   - fit: child-টি tight নাকি loose fit পাবে (FlexFit.tight / FlexFit.loose)।
   - child: Expanded-এর ভেতরে রাখা যাবে(widget)।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Flexible sizing
   - Flex factor based distribution
   - Works with Row, Column, Flex
   - Tight or loose fit option

4. Child Relationship:
   - Expanded একটি Flexible এর সাব ক্লাস।
   - Expanded একটি SingleChildRenderObjectWidget।
   - Expanded শুধুমাত্র Row, Column, বা Flex-এর child হিসেবে ব্যবহার করা যায়।
   - Expanded-এর সাথে অবশ্যই একটি child থাকতে হবে।

5. State Management:
   - Expanded একটি StatelessWidget (যদি child-ও Stateless হলে)।
   - Expanded-এ কোনো state রাখে না।

6. গুরুত্বপূর্ণ বিষয়:
   - Expanded শুধু Row, Column, বা Flex-এর ভেতরে ব্যবহার করা যায়, অন্য ergibt করে না।
   - flex এর মান অবশ্যই শূন্য-er বেশি হতে হবে।
   - fit যদি না দিয়ে থাকেন তবে default হিসেবে FlexFit.tight ব্যবহার করা হয়।
   - Expanded-এর child-টি বাধ্যতামূলক (required)।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Expanded Constructor বুঝতে পারা।
   - flex এবং fit প্যারামিটার ব্যবহার জানা।
   - Row/Column-এ Expanded ব্যবহার করে space বণ্টন করা।
   - FlexFit.tight এবং FlexFit.loose-এর পার্থক্য বুঝতে পারা।
   - বাস্তব Application-এ Expanded ব্যবহার করা।
*/

/*
================================================================================
🇧🇩 3. EXPANDED – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Expanded({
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

  // 3. fit
  // Type: FlexFit?
  // Default: null (resolves to FlexFit.tight)
  // Values: FlexFit.tight, FlexFit.loose
  FlexFit? fit,

  // 4. child (REQUIRED)
  // Type: Widget
  // Default: required (no default)
  // Values: any Widget
  required Widget child,
})
*/

/*
================================================================================
🇧🇩 4. FLEXFIT – ALL MAIN PROPERTIES WITH DEFAULT VALUES (Companion Class of Expanded)
================================================================================

Expanded-এর Companion Class হলো FlexFit। FlexFit হলো একটি Enum যা Expanded এবং Flexible-এ fit প্যারামিটারের জন্য ব্যবহার করা হয়।

FlexFit Enum Values:
   // Type: FlexFit
   // Values:
   - FlexFit.tight: child-টিকে উপলব্ধ জায়গার ভেতর tightly fit করে (ইচ্ছা অনুযায়ী ছোট বা বড় হতে দেয় না)।
   - FlexFit.loose: child-টিকে উপলব্ধ জায়গার ভেতর loosely fit করে (ইচ্ছা অনুযায়ী ছোট বা বড় হতে দেয়)।

নোট: FlexFit এর কোনো constructor নেই, এটি একটি Enum। তাই এখানে Default Value column প্রযোজ্য নয়।
Expanded-এ fit এর default হলো FlexFit.tight।
*/

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

🔸 Related Widgets:
   - Flexible: child-কে loose বা tight fit দেয় (Expanded-এরம்ப familias সদস্য)।
   - Row: horizontal layout যেখানে Expanded ব্যবহার করা যায়।
   - Column: vertical layout যেখানে Expanded ব্যবহার করা যায়।
   - Flex: direction অনুযায়ী Row বা Column তৈরি করে।
   - Spacer: flexible empty space দিয়ে child-এর মাঝে gap তৈরি করে।

🔸 Practice Snippet 1 – Row with Expanded (2:1 ratio):
Row(
  children: const <Widget>[
    Expanded(flex: 2, child: Container(height: 80, color: Colors.blue)),
    Expanded(flex: 1, child: Container(height: 80, color: Colors.orange)),
  ],
)

🔸 Practice Snippet 2 – Column with Expanded:
Column(
  children: const <Widget>[
    Expanded(flex: 1, child: Container(width: 80, color: Colors.green)),
    Expanded(flex: 2, child: Container(width: 80, color: Colors.red)),
  ],
)

🔸 Practice Tasks:
   1. Row তৈরি করে দুই Expanded ব্যবহার করে ratio 3:1 দেখাও।
   2. Column তৈরি করে Expanded(fit: FlexFit.loose) ব্যবহার করে চেষ্টা করো।
   3. Expanded-এর এগিয়ে ছয়(Icons) বসানো এবং flex verschillende দিয়ে দেখাও।
   4. Row-এ Expanded ছাড়া এবং Expanded দিয়ে দৃশ্যের পার্থক্য নথিভুক্ত করো।
   5. Expanded ব্যবহার করে একটি Gallery view বanao ( ছয়টি ছবি ২ ঠাণ্ডা করে )।

🔸 Key Takeaway:
   Expanded হলো Flexible ক্লাসের সাব ক্লাস যা Row/Column/Flex-এ flexible space বণ্টনের জন্য ব্যবহার করা হয়।
   fit এর default হলো FlexFit.tight।
*/
