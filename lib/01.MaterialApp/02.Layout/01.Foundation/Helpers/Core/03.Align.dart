import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const AlignPracticeApp());

class AlignPracticeApp extends StatelessWidget {
  const AlignPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Align Practice')),
        body: Center(
          child: Container(
            width: 260,
            height: 180,
            color: Colors.deepPurple.shade100,
            child: Align(
              alignment: Alignment.bottomRight,
              widthFactor: 2,
              heightFactor: 2,
              child: const Icon(Icons.place, size: 40),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. MaterialApp অ্যাপের root widget।
2. Scaffold একটি Material page structure তৈরি করে।
3. Center outer Container-কে page-এর কেন্দ্রে রাখে।
4. Container-এর width ও height child alignment-এর জন্য একটি নির্দিষ্ট area তৈরি করে।
5. Align-এর alignment: Alignment.bottomRight child-কে bottom-right দিকে রাখে।
6. widthFactor এবং heightFactor child-এর মাপের সঙ্গে Align-এর নিজের মাপ
   নির্ধারণে প্রভাব ফেলে।
7. Icon হলো Align-এর child।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – ALIGN
================================================================================

📌 Align-এর কাজ:
   - Parent-এর available space-এর মধ্যে child-কে নির্দিষ্ট অবস্থানে রাখে।
   - AlignmentGeometry ব্যবহার করে horizontal ও vertical alignment নির্ধারণ করে।
   - নিজে কোনো background বা decoration আঁকে না।

📌 Alignment:
   - Alignment.center: মাঝখানে।
   - Alignment.topLeft: উপরের বাম দিকে।
   - Alignment.bottomRight: নিচের ডান দিকে।
   - Alignment(x, y)-তে x ও y সাধারণত -1.0 থেকে 1.0 coordinate range বোঝায়।
   - AlignmentDirectional start/end অনুযায়ী text direction মানে।

📌 widthFactor ও heightFactor:
   - widthFactor null হলে Align সাধারণত available width যতটা সম্ভব নেয়।
   - widthFactor নির্দিষ্ট থাকলে child-এর width-এর সঙ্গে factor গুণ করে নিজের width
     নির্ধারণ করে।
   - heightFactor-ও একইভাবে child-এর height-এর সঙ্গে কাজ করে।
   - Child-এর মাপ নির্ধারণের জন্য parent constraints গুরুত্বপূর্ণ।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. Align একটি StatelessWidget।
   2. child optional।
   3. alignment-এর default Alignment.center।
   4. widthFactor ও heightFactor nullable double।
   5. Alignment ও FractionalOffset একই coordinate origin convention ব্যবহার করে না।

📌 শেখার লক্ষ্য:
   - Child-কে নির্দিষ্ট অবস্থানে রাখা।
   - Alignment এবং AlignmentDirectional ব্যবহার করা।
   - widthFactor ও heightFactor-এর প্রভাব বোঝা।
   - Align ও Center-এর পার্থক্য চিহ্নিত করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – ALIGN
================================================================================

Align({
  Key? key,
  AlignmentGeometry alignment = Alignment.center,
  double? widthFactor,
  double? heightFactor,
  Widget? child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. alignment
   - Type: AlignmentGeometry
   - Default: Alignment.center
   - Child-এর alignment নির্ধারণ করে।

3. widthFactor
   - Type: double?
   - Default: null
   - Non-null হলে child-এর width-এর সঙ্গে factor গুণ করে Align-এর width নির্ধারণে
     ব্যবহৃত হয়।

4. heightFactor
   - Type: double?
   - Default: null
   - Non-null হলে child-এর height-এর সঙ্গে factor গুণ করে Align-এর height
     নির্ধারণে ব্যবহৃত হয়।

5. child
   - Type: Widget?
   - Default: null
   - যে widget-কে align করা হবে।

================================================================================
🇧🇩 4.1 ALIGNMENT – RELEVANT TYPES
================================================================================

// Alignment presets
Alignment.topLeft
Alignment.topCenter
Alignment.topRight
Alignment.centerLeft
Alignment.center
Alignment.centerRight
Alignment.bottomLeft
Alignment.bottomCenter
Alignment.bottomRight

// Custom alignment
const Alignment(0.5, -0.5);

// Direction-aware alignment
AlignmentDirectional.topStart
AlignmentDirectional.centerStart
AlignmentDirectional.centerEnd
AlignmentDirectional.bottomEnd

// FractionalOffset
const FractionalOffset(0.5, 0.5);

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Alignment
   - x/y coordinate ব্যবহার করে child-এর অবস্থান নির্ধারণ করে।

2. AlignmentDirectional
   - TextDirection অনুযায়ী start/end alignment নির্ধারণ করে।

3. AlignmentGeometry
   - Alignment এবং AlignmentDirectional-এর common base type।

4. FractionalOffset
   - Top-left origin থেকে fractional coordinate ব্যবহার করে।

5. Center
   - Child-কে center-এ রাখার জন্য specialized alignment widget।

6. Positioned
   - Stack-এর মধ্যে child-এর position নির্ধারণ করে।

7. LayoutBuilder
   - Parent constraints দেখে responsive alignment logic তৈরি করতে সাহায্য করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Align to top-left

Align(
  alignment: Alignment.topLeft,
  child: const Icon(Icons.star),
);

📌 B. Align to center-right

Align(
  alignment: Alignment.centerRight,
  child: const Icon(Icons.person),
);

📌 C. Custom alignment

Align(
  alignment: const Alignment(0.5, -0.5),
  child: const Icon(Icons.place),
);

📌 D. Directional alignment

Align(
  alignment: AlignmentDirectional.centerEnd,
  child: const Text('End'),
);

📌 E. Use Align without width/height factors

Align(
  alignment: Alignment.bottomRight,
  child: const Icon(Icons.place),
);

📌 F. Compare Center and Align

Center(
  child: const Text('Centered'),
);

Align(
  alignment: Alignment.topCenter,
  child: const Text('Top center'),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Align
- Alignment
- AlignmentDirectional
- AlignmentGeometry
- FractionalOffset
- Center
- Positioned
- Stack
- LayoutBuilder
- BoxConstraints

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Place an Icon at each of the nine Alignment preset positions.
2. Create a custom Alignment using x and y values.
3. Compare Alignment with AlignmentDirectional.
4. Change widthFactor and heightFactor and observe the widget size.
5. Remove widthFactor and heightFactor and compare layout behavior.
6. Compare Align with Center.
7. Use Align inside a Stack and compare it with Positioned.
8. Test Align under tight and loose parent constraints.

================================================================================
*/
