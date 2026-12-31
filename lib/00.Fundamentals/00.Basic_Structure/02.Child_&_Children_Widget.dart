import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 01. COMPLETE RUNNABLE EXAMPLE
================================================================================

বিষয়:
    Child & Children Widget

মূল ধারণা:
    child এবং children-এর পার্থক্য
    Single-Child Widget এবং Multi-Child Widget
*/

void main() {
  runApp(
    const Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        spacing: 12,
        children: [
          Text('First Child'),
          Text('Second Child'),
          Text('Third Child'),
        ],
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 02. CODE BREAKDOWN
================================================================================

📌 A. Import

import 'package:material_ui/material_ui.dart';

    - Flutter Material library import করে।
    - Widget, Directionality, Column, Text ইত্যাদি ব্যবহার করা যায়।

📌 B. main() Function

void main() {
  runApp(...);
}

    - main() হলো Dart application-এর entry point।
    - Flutter application এখান থেকে execution শুরু করে।

📌 C. runApp() Function

runApp(
  const Directionality(...),
);

    - runApp() Flutter Widget Tree চালু করে।
    - এর মাধ্যমে Root Widget নির্ধারণ করা হয়।

📌 D. Directionality Widget

Directionality(
  textDirection: TextDirection.ltr,
  child: Column(...),
);

    - Directionality একটি Single-Child Widget।
    - textDirection দিয়ে লেখার দিক নির্ধারণ করে।
    - ltr অর্থ Left to Right।
    - child parameter-এ একটি Widget গ্রহণ করে।
    - এখানে Column হলো Directionality-এর Child।

📌 E. Column Widget

Column(
  spacing: 12,
  children: [...],
);

    - Column একটি Multi-Child Widget।
    - এটি Children-কে Vertical direction-এ সাজায়।
    - spacing প্রতিটি Child-এর মধ্যে ব্যবধান নির্ধারণ করে।
    - children parameter-এ Widget-এর List গ্রহণ করে।

📌 F. Text Widgets

children: [
  Text('First Child'),
  Text('Second Child'),
  Text('Third Child'),
],

    - এখানে তিনটি Text Widget রয়েছে।
    - প্রতিটি Text হলো Column-এর Child।
    - Column-এর দৃষ্টিকোণ থেকে এগুলোকে Children বলা হয়।

================================================================================
🇧🇩 03. LEARNING TOPIC: CHILD & CHILDREN
================================================================================

📌 A. Parent Widget কী?

    - যে Widget-এর ভিতরে অন্য Widget থাকে তাকে Parent Widget বলা হয়।
    - Parent Widget তার Child বা Children-এর layout ও behavior নিয়ন্ত্রণ
      করতে পারে।

উদাহরণ:

Center(
  child: Text('Hello'),
);

    এখানে:
        Center = Parent Widget
        Text   = Child Widget

📌 B. Child কী?

    - child হলো একটি Widget parameter।
    - যেসব Widget একটি নির্দিষ্ট Child গ্রহণ করে, সেগুলোতে child ব্যবহার
      করা হয়।
    - সাধারণত child-এর type হলো Widget?।

উদাহরণ:

Center(
  child: Text('Hello Flutter'),
);

    এখানে:
        Center = Parent
        Text   = Child

📌 C. Children কী?

    - children হলো একাধিক Widget গ্রহণ করার parameter।
    - যেসব Widget একাধিক Child গ্রহণ করে, সেগুলোতে children ব্যবহার করা হয়।
    - সাধারণত children-এর type হলো List<Widget>।

উদাহরণ:

Column(
  children: [
    Text('First'),
    Text('Second'),
    Text('Third'),
  ],
);

    এখানে:
        Column = Parent
        Text   = First Child
        Text   = Second Child
        Text   = Third Child

📌 D. Single-Child Widget কী?

    - যে Widget একটি Child Widget গ্রহণ করে তাকে Single-Child Widget বলা হয়।
    - সাধারণত child নামের parameter ব্যবহার করে।

উদাহরণ:

Center(
  child: Text('Hello'),
);

Padding(
  padding: EdgeInsets.all(10),
  child: Text('Hello'),
);

Container(
  child: Text('Hello'),
);

📌 E. Multi-Child Widget কী?

    - যে Widget একাধিক Child Widget গ্রহণ করতে পারে তাকে Multi-Child Widget
      বলা হয়।
    - সাধারণত children নামের parameter ব্যবহার করে।
    - children-এর type হলো List<Widget>।

উদাহরণ:

Column(
  children: [
    Text('One'),
    Text('Two'),
  ],
);

Row(
  children: [
    Icon(Icons.home),
    Text('Home'),
  ],
);

📌 F. child এবং children-এর পার্থক্য

    child:
        - একটি Widget গ্রহণ করে।
        - Type সাধারণত Widget?।
        - উদাহরণ: Center, Padding, Align।

    children:
        - একাধিক Widget গ্রহণ করে।
        - Type সাধারণত List<Widget>।
        - উদাহরণ: Column, Row, Stack।

📌 G. Widget Tree কী?

    - Flutter-এর Widget-গুলো Parent ও Child সম্পর্কের মাধ্যমে সাজানো থাকে।
    - এই কাঠামোকে Widget Tree বলা হয়।
    - একটি Parent-এর Child আবার অন্য Widget-এর Parent হতে পারে।

উদাহরণ:

Directionality
 └── Column
      ├── Text
      ├── Text
      └── Text

📌 H. Nested Widget কী?

    - একটি Widget-এর ভিতরে অন্য Widget ব্যবহার করাকে Nested Widget বলা হয়।
    - এভাবে একাধিক Widget একসঙ্গে ব্যবহার করে জটিল UI তৈরি করা যায়।

📌 I. গুরুত্বপূর্ণ বিষয়

    - সব Widget-এর child বা children parameter থাকে না।
    - child এবং children হলো Widget-এর constructor parameter।
    - এগুলো Widget base class-এর universal property নয়।
    - Single-Child Widget-এর ভিতরে Multi-Child Widget এবং Multi-Child Widget-এর
      ভিতরে Single-Child Widget ব্যবহার করা যায়।
    - Parent Widget তার নিজস্ব layout ও behavior অনুযায়ী Child-কে পরিচালনা করে।

================================================================================
🇧🇩 04. MAIN API REFERENCE
================================================================================

📌 A. Directionality

Class:
    class Directionality extends InheritedWidget

Constructor:

const Directionality({
  Key? key,
  required TextDirection textDirection,
  required Widget child,
});

Parameters:

1. key
   Type: Key?
   Default: null
   কাজ:
       Widget-এর identity নির্ধারণে সহায়তা করে।

2. textDirection
   Type: TextDirection
   কাজ:
       Text-এর লেখার দিক নির্ধারণ করে।

3. child
   Type: Widget
   কাজ:
       একটি Child Widget গ্রহণ করে।

📌 B. Column

Class:
    class Column extends Flex

Constructor:

const Column({
  Key? key,
  MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
  MainAxisSize mainAxisSize = MainAxisSize.max,
  CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,
  TextDirection? textDirection,
  VerticalDirection verticalDirection = VerticalDirection.down,
  TextBaseline? textBaseline,
  double spacing = 0.0,
  List<Widget> children = const <Widget>[],
});

Parameters:

1. key
   Type: Key?
   Default: null
   কাজ:
       Widget-এর identity নির্ধারণে সহায়তা করে।

2. mainAxisAlignment
   Type: MainAxisAlignment
   Default: MainAxisAlignment.start
   কাজ:
       Main Axis বরাবর Children-এর অবস্থান নিয়ন্ত্রণ করে।

3. mainAxisSize
   Type: MainAxisSize
   Default: MainAxisSize.max
   কাজ:
       Main Axis বরাবর Column কতটুকু জায়গা নেবে তা নির্ধারণ করে।

4. crossAxisAlignment
   Type: CrossAxisAlignment
   Default: CrossAxisAlignment.center
   কাজ:
       Cross Axis বরাবর Children-এর alignment নিয়ন্ত্রণ করে।

5. textDirection
   Type: TextDirection?
   Default: null
   কাজ:
       Horizontal direction-সম্পর্কিত layout নির্ধারণে ব্যবহৃত হয়।

6. verticalDirection
   Type: VerticalDirection
   Default: VerticalDirection.down
   কাজ:
       Vertical direction নির্ধারণ করে।

7. textBaseline
   Type: TextBaseline?
   Default: null
   কাজ:
       Baseline alignment-এর জন্য Text baseline নির্ধারণ করে।

8. spacing
   Type: double
   Default: 0.0
   কাজ:
       Children-এর মধ্যে নির্দিষ্ট ব্যবধান তৈরি করে।

9. children
   Type: List<Widget>
   Default: const <Widget>[]
   কাজ:
       Column-এর ভিতরে একাধিক Child Widget গ্রহণ করে।

📌 C. MainAxisAlignment

Enum:
    enum MainAxisAlignment

Values:

1. start
2. end
3. center
4. spaceBetween
5. spaceAround
6. spaceEvenly

কাজ:
    Main Axis বরাবর Children-এর অবস্থান নিয়ন্ত্রণ করে।

📌 D. CrossAxisAlignment

Enum:
    enum CrossAxisAlignment

Values:

1. start
2. end
3. center
4. stretch
5. baseline

কাজ:
    Cross Axis বরাবর Children-এর alignment নিয়ন্ত্রণ করে।

📌 E. MainAxisSize

Enum:
    enum MainAxisSize

Values:

1. min
2. max

কাজ:
    Main Axis বরাবর Widget কতটুকু জায়গা নেবে তা নির্ধারণ করে।

📌 F. TextDirection

Enum:
    enum TextDirection

Values:

1. ltr
2. rtl

কাজ:
    Text এবং Directionality-এর লেখার দিক নির্ধারণ করে।

================================================================================
🇧🇩 05. RELATED API REFERENCE
================================================================================

📌 A. Center

Constructor:

const Center({
  Key? key,
  double? widthFactor,
  double? heightFactor,
  Widget? child,
});

গুরুত্বপূর্ণ Parameters:

1. widthFactor
   Type: double?
   কাজ:
       Child-এর width-এর সঙ্গে Center-এর width নির্ধারণে সহায়তা করে।

2. heightFactor
   Type: double?
   কাজ:
       Child-এর height-এর সঙ্গে Center-এর height নির্ধারণে সহায়তা করে।

3. child
   Type: Widget?
   কাজ:
       একটি Child Widget গ্রহণ করে।

📌 B. Row

Constructor:

const Row({
  Key? key,
  MainAxisAlignment mainAxisAlignment = MainAxisAlignment.start,
  MainAxisSize mainAxisSize = MainAxisSize.max,
  CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,
  TextDirection? textDirection,
  VerticalDirection verticalDirection = VerticalDirection.down,
  TextBaseline? textBaseline,
  double spacing = 0.0,
  List<Widget> children = const <Widget>[],
});

গুরুত্বপূর্ণ Parameters:

1. mainAxisAlignment
2. mainAxisSize
3. crossAxisAlignment
4. spacing
5. children

কাজ:
    Horizontal direction-এ একাধিক Widget সাজায়।

📌 C. Padding

Constructor:

const Padding({
  Key? key,
  required EdgeInsetsGeometry padding,
  Widget? child,
});

গুরুত্বপূর্ণ Parameters:

1. padding
   Type: EdgeInsetsGeometry
   কাজ:
       Child-এর চারপাশে padding নির্ধারণ করে।

2. child
   Type: Widget?
   কাজ:
       একটি Child Widget গ্রহণ করে।

📌 D. Container

গুরুত্বপূর্ণ Parameters:

1. child
   Type: Widget?
   কাজ:
       একটি Child Widget গ্রহণ করে।

2. padding
   Type: EdgeInsetsGeometry?
   কাজ:
       Child-এর ভিতরের padding নির্ধারণ করে।

3. margin
   Type: EdgeInsetsGeometry?
   কাজ:
       Container-এর বাইরের margin নির্ধারণ করে।

4. color
   Type: Color?
   কাজ:
       Background color নির্ধারণ করে।

📌 E. Stack

গুরুত্বপূর্ণ Parameters:

1. alignment
   Type: AlignmentGeometry
   Default: AlignmentDirectional.topStart

2. fit
   Type: StackFit
   Default: StackFit.loose

3. clipBehavior
   Type: Clip
   Default: Clip.hardEdge

4. children
   Type: List<Widget>
   Default: const <Widget>[]

কাজ:
    একাধিক Widget-কে একটি আরেকটির উপর সাজায়।

📌 F. Widget

Class:
    abstract class Widget

Constructor:

const Widget({
  Key? key,
});

কাজ:
    Flutter-এর Widget system-এর মূল ভিত্তি।

Note:
    child এবং children Widget class-এর universal property নয়।
    এগুলো বিভিন্ন Widget-এর নিজস্ব constructor parameter।

================================================================================
🇧🇩 06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Single-Child Widget-এর ভিতরে Single-Child Widget

Center(
  child: Padding(
    padding: EdgeInsets.all(16),
    child: Text('Hello Flutter'),
  ),
);

Widget Tree:

Center
 └── Padding
      └── Text

📌 B. Single-Child Widget-এর ভিতরে Multi-Child Widget

Center(
  child: Column(
    children: [
      Text('First'),
      Text('Second'),
    ],
  ),
);

Widget Tree:

Center
 └── Column
      ├── Text
      └── Text

📌 C. Multi-Child Widget-এর ভিতরে Single-Child Widget

Column(
  children: [
    Text('First'),
    Center(
      child: Text('Second'),
    ),
    Text('Third'),
  ],
);

Widget Tree:

Column
 ├── Text
 ├── Center
 │    └── Text
 └── Text

📌 D. Multi-Child Widget-এর ভিতরে Multi-Child Widget

Column(
  children: [
    Row(
      children: [
        Icon(Icons.home),
        Text('Home'),
      ],
    ),
    Row(
      children: [
        Icon(Icons.settings),
        Text('Settings'),
      ],
    ),
  ],
);

Widget Tree:

Column
 ├── Row
 │    ├── Icon
 │    └── Text
 └── Row
      ├── Icon
      └── Text

📌 E. Empty Children List

Column(
  children: [],
);

    - Column-এর children খালি List হতে পারে।
    - এতে Column-এর ভিতরে কোনো Child Widget থাকবে না।

📌 F. Dynamic Children

final List<String> names = [
  'Rahim',
  'Karim',
  'Jamal',
];

Column(
  children: names.map((name) {
    return Text(name);
  }).toList(),
);

    - List-এর প্রতিটি item থেকে Widget তৈরি করা হয়েছে।
    - map() একটি Iterable তৈরি করে।
    - toList() Iterable-কে List-এ রূপান্তর করে।

📌 G. Column Layout Note

    - Column Vertical direction-এ Children সাজায়।
    - Row Horizontal direction-এ Children সাজায়।
    - Column-এর height সীমাহীন হলে Expanded বা Flexible ব্যবহার করে
      Main Axis-এর বাকি জায়গা ভাগ করতে গেলে layout error হতে পারে।
    - Scrollable parent-এর ভিতরে Column ব্যবহার করলে constraints বুঝে
      layout তৈরি করতে হবে।

📌 H. Directionality-এর প্রয়োজনীয়তা

    - Text Widget-এর জন্য TextDirection প্রয়োজন।
    - Directionality ancestor থেকে TextDirection সরবরাহ করে।
    - MaterialApp এবং WidgetsApp সাধারণত প্রয়োজনীয় Directionality সরবরাহ করে।
    - এই উদাহরণে MaterialApp ব্যবহার করা হয়নি, তাই Directionality সরাসরি
      দেওয়া হয়েছে।

================================================================================
🇧🇩 07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

1. Widget
   - Flutter-এর মূল Widget class।

2. Directionality
   - Text direction নির্ধারণ করে।

3. TextDirection
   - ltr এবং rtl direction নির্ধারণ করে।

4. StatelessWidget
   - Immutable configuration-ভিত্তিক Widget।

5. StatefulWidget
   - Mutable State প্রয়োজন এমন Widget-এর ভিত্তি।

6. BuildContext
   - Widget Tree-এর অবস্থান-সম্পর্কিত interface।

7. Center
   - Child Widget-কে কেন্দ্র করে রাখে।

8. Align
   - Child Widget-এর alignment নিয়ন্ত্রণ করে।

9. Column
   - Vertical direction-এ একাধিক Widget সাজায়।

10. Row
    - Horizontal direction-এ একাধিক Widget সাজায়।

11. Stack
    - একাধিক Widget-কে স্তর আকারে সাজায়।

12. Padding
    - Child-এর চারপাশে ভিতরের space তৈরি করে।

13. Container
    - Decoration, padding, margin এবং child ব্যবহারের সুবিধা দেয়।

14. Expanded
    - Flex layout-এ বাকি জায়গা গ্রহণ করে।

15. Flexible
    - Flex layout-এ Child-এর flexibility নিয়ন্ত্রণ করে।

16. ListView
    - Scrollable List আকারে একাধিক Widget দেখায়।

17. Wrap
    - জায়গা অনুযায়ী একাধিক Widget পরবর্তী লাইনে সাজায়।

================================================================================
🇧🇩 08. PRACTICE TASKS
================================================================================

📌 Basic Practice

1. একটি Center Widget তৈরি করুন এবং এর ভিতরে Text ব্যবহার করুন।

2. একটি Padding Widget তৈরি করুন এবং এর child হিসেবে Text ব্যবহার করুন।

3. একটি Column তৈরি করে তিনটি Text Widget দেখান।

4. একটি Row তৈরি করে তিনটি Icon Widget দেখান।

📌 Intermediate Practice

5. একটি Column-এর ভিতরে দুটি Row তৈরি করুন।

6. একটি Row-এর ভিতরে দুটি Container ব্যবহার করুন।

7. একটি Center-এর child হিসেবে Column ব্যবহার করুন।

8. একটি Column-এর ভিতরে Center এবং Padding ব্যবহার করুন।

9. একটি Stack তৈরি করে একাধিক Widget সাজান।

📌 Understanding Practice

10. child এবং children-এর মধ্যে পার্থক্য লিখুন।

11. Single-Child এবং Multi-Child Widget-এর পার্থক্য লিখুন।

12. Column এবং Row-এর মধ্যে পার্থক্য লিখুন।

13. একটি Widget Tree তৈরি করে Parent ও Child সম্পর্ক দেখান।

14. কোন Widget child গ্রহণ করে এবং কোন Widget children গ্রহণ করে,
    তার পাঁচটি করে উদাহরণ লিখুন।

15. একটি List থেকে map() ব্যবহার করে Dynamic Widget তৈরি করুন।

================================================================================
*/
