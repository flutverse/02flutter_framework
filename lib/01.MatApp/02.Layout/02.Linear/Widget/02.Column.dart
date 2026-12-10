// File: 02.Column.dart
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
        title: const Text('02.Column Practice'),
        // 🏷️ backgroundColor: the background color of the app bar.
        // 🔹 Type: Color?   📋 Default: null   Values: any Color (e.g., Colors.deepPurple)
        backgroundColor: Colors.deepPurple,
        // 🏷️ foregroundColor: the color of icons and text in the app bar.
        // 🔹 Type: Color?   📋 Default: null   Values: any Color (e.g., Colors.white)
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          // 🏷️ key: uniquely identifies this widget in the widget tree.
          // 🔹 Type: Key?   📋 Default: null   Values: any Key object or null
          key: const Key('column-demo'),

          // 🏷️ mainAxisAlignment: how children are placed along the main (vertical) axis.
          // 🔹 Type: MainAxisAlignment   📋 Default: MainAxisAlignment.start
          // 📋 Values: start, end, center, spaceBetween, spaceAround, spaceEvenly, stretch, justify
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

          // 🏷️ mainAxisSize: how much vertical space the Column should occupy.
          // 🔹 Type: MainAxisSize   📋 Default: MainAxisSize.max
          // 📋 Values: min, max, expand
          mainAxisSize: MainAxisSize.max,

          // 🏷️ crossAxisAlignment: how children are placed along the cross (horizontal) axis.
          // 🔹 Type: CrossAxisAlignment   📋 Default: CrossAxisAlignment.center
          // 📋 Values: start, end, center, stretch, baseline
          crossAxisAlignment: CrossAxisAlignment.center,

          // 🏷️ textDirection: direction in which text and children flow (LTR/RTL).
          // 🔹 Type: TextDirection?   📋 Default: null (uses Directionality.of(context))
          // 📋 Values: ltr, rtl
          textDirection: TextDirection.ltr,

          // 🏷️ verticalDirection: direction in which vertical children are laid out.
          // 🔹 Type: VerticalDirection   📋 Default: VerticalDirection.down
          // 📋 Values: down, up
          verticalDirection: VerticalDirection.down,

          // 🏷️ textBaseline: the baseline used when crossAxisAlignment is baseline.
          // 🔹 Type: TextBaseline?   📋 Default: null
          // 📋 Values: alphabetic, ideographic
          textBaseline: TextBaseline.alphabetic,

          // 🏷️ children: the widgets to display in the column.
          // 🔹 Type: List<Widget>   📋 Default: const <Widget>[]   Values: any widgets
          children: const <Widget>[
            Text("Column"),
            Icon(Icons.view_column),
            Text("Children"),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. লার্নিংউইজেট ফোকাসড ব্যাখ্যা (Learning Widget Focused Explanation: Column)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Column ]

📌 Column-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - vertical axis-এ child-গুলো সাজানোর জন্য একটি container।
   - multiple child-কে vertical row-এ (top to bottom) সাজানোর সুযোগ দেয়।
   - text direction এবং vertical alignment নিয়ন্ত্রণ করে।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - mainAxisAlignment: column-এ child-গুলোর vertical placement নির্ধারণ করে।
   - crossAxisAlignment: column-এ child-গুলোর horizontal placement নির্ধারণ করে।
   - textDirection: text flow direction (ltr/rtl) নির্ধারণ করে।
   - verticalDirection: column-এ child-গুলোর vertical flow direction (down/up) নির্ধারণ করে।
   - mainAxisSize: child-গুলোর sizing behavior নির্ধারণ করে (max/ min/ expand)।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Vertical layout
   - Flexible sizing
   - Multiple children
   - Text direction support
   - Vertical alignment options

4. Child Relationship:
   - Column একটি Flex sub-class widget।
   - Column-এ একাধিক child parameter থাকে (List<Widget>)।
   - Row, Column, Stack, Flex, Wrap, ListView, GridView-এর মতো layout widget-র child হিসেবে ব্যবহার করা যায়।

5. State Management:
   - Column একটি StatelessWidget (যদি child-গুলোও Stateless হলে)।
   - Column-এ কোনো state রাখে না, কিন্তু child-গুলো rebuild হলে Column-ও rebuild হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - mainAxisAlignment-এ spaceEvenly, spaceBetween, start, end, center, justify, stretch ইত্যাদি মান ব্যবহার করা যায়।
   - crossAxisAlignment-এ start, center, end, stretch, fill, fillMax, fillMin ইত্যাদি মান ব্যবহার করা যায়।
   - textDirection-এ ltr (left-to-right) অথবা rtl (right-to-left) ব্যবহার করা যায়।
   - verticalDirection-এ down (top-to-bottom) অথবা up (bottom-to-top) ব্যবহার করা যায়।
   - Column-এ textDirection এবং verticalDirection-এ যদি না দিলে default values ব্যবহার করা হয়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Column Constructor বুঝতে পারা।
   - mainAxisAlignment ও crossAxisAlignment-এর ব্যবহার জানা।
   - Column-এ child-গুলোর sizing এবং placement নিয়ন্ত্রণ করা।
   - Column-এ textDirection ও verticalDirection-এর ব্যবহার জানা।
   - বাস্তব Application-এ Column-এ child-গুলোর arrangement করা।
*/

/*
================================================================================
🇧🇩 3. COLUMN – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Column({
  // 1. key
  // Type: Key?
  // Default: null
  // Values: any Key object or null
  Key? key,

  // 2. mainAxisAlignment
  // Type: MainAxisAlignment
  // Default: MainAxisAlignment.start
  // Values: start, end, center, spaceBetween, spaceAround, spaceEvenly, stretch, justify
  MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,

  // 3. mainAxisSize
  // Type: MainAxisSize
  // Default: MainAxisSize.max
  // Values: min, max, expand
  MainAxisSize mainAxisSize = MainAxisSize.max,

  // 4. crossAxisAlignment
  // Type: CrossAxisAlignment
  // Default: CrossAxisAlignment.center
  // Values: start, end, center, stretch, baseline
  CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,

  // 5. textDirection
  // Type: TextDirection?
  // Default: null (uses Directionality.of(context))
  // Values: ltr, rtl
  TextDirection? textDirection,

  // 6. verticalDirection
  // Type: VerticalDirection
  // Default: VerticalDirection.down
  // Values: down, up
  VerticalDirection verticalDirection = VerticalDirection.down,

  // 7. textBaseline
  // Type: TextBaseline?
  // Default: null
  // Values: alphabetic, ideographic
  TextBaseline? textBaseline,

  // 8. children
  // Type: List<Widget>
  // Default: const <Widget>[]
  // Values: any list of Widgets
  List<Widget> children = const <Widget>[],
})
*/

/*
================================================================================
🇧🇩 4. FLEX – ALL MAIN PROPERTIES WITH DEFAULT VALUES (Companion Class of Column)
================================================================================

Column-এর Companion Class হলো Flex। Flex হলো Row এবং Column-এরABASE Class।
নিচে Flex-এVAILABLE সমস্ত মূল Property-র Type, Default, Values দেওয়া হলো।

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
   - Row: horizontal axis-এ child সাজায় (Column-এর সমতল রূপ)।
   - Flex: direction অনুযায়ী Row বা Column তৈরি করে।
   - Expanded: Flexible space-কে flex factor অনুযায়ী ভাগ করে।
   - Flexible: child-কে loose বা tight fit দেয়।
   - Spacer: flexible empty space দিয়ে child-এর মাঝে gap তৈরি করে।
   - Wrap: child-গুলো wrap করলে নতুন লাইনে চলে যায়।

🔸 Practice Snippet 1 – Column with Expanded:
Column(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: const <Widget>[
    Expanded(flex: 2, child: Container(height: 80, color: Colors.blue)),
    Expanded(flex: 1, child: Container(height: 80, color: Colors.orange)),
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
   1. Column তৈরি করে mainAxisAlignment: spaceBetween দিয়ে তিনটি Text সাজান।
   2. Column-এ crossAxisAlignment: stretch দিয়ে সব(child)-কে পুরো width-এ ছড়িয়ে দাও।
   3. Column-এ textDirection: rtl দিয়ে RTL layout চেষ্টা করো।
   4. Column-এ Expanded ব্যবহার করে দুইটি Container-এর Ratio 2:1 করে দেখাও।
   5. Column-এ Spacer ব্যবহার করে middle-এ gap তৈরি করো।

🔸 Key Takeaway:
   Column হলো vertical layout widget যা Flex ক্লাসের উপর ভিত্তি করে তৈরি।
   mainAxisAlignment এবং crossAxisAlignment এর সাহায্যে child placement নিয়ন্ত্রণ করা যায়।
*/