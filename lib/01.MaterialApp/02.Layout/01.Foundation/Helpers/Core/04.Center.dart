import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const CenterPracticeApp());

class CenterPracticeApp extends StatelessWidget {
  const CenterPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Center Practice')),
        body: Align(
          alignment: Alignment.topLeft,
          child: Center(
            widthFactor: 2,
            heightFactor: 2,
            child: const Icon(Icons.center_focus_strong, size: 48),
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
3. Align এখানে outer parent; এটি Center widget-কে top-left-এ রাখে।
4. Center-এর child হলো Icon।
5. widthFactor: 2 এবং heightFactor: 2 থাকায় Center তার child-এর width ও
   height-এর দ্বিগুণ size নেওয়ার চেষ্টা করে।
6. Center child-কে নিজের available area-এর মাঝখানে রাখে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – CENTER
================================================================================

📌 Center-এর কাজ:
   - Parent-এর available space-এর মধ্যে child-কে horizontally ও vertically
     center-এ রাখে।
   - Center হলো Align-এর specialized form; এর alignment সবসময় Alignment.center।

📌 widthFactor ও heightFactor:
   - null হলে Center সাধারণত parent-এর available maximum space নেয়।
   - non-null হলে child-এর width/height-এর সঙ্গে factor গুণ করে Center-এর
     নিজের size নির্ধারণে ব্যবহৃত হয়।
   - Parent constraints tight হলে factor প্রত্যাশিতভাবে size পরিবর্তন নাও করতে পারে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. Center একটি StatelessWidget।
   2. child optional।
   3. widthFactor ও heightFactor nullable double।
   4. Center-এর alignment আলাদা করে নির্ধারণ করা যায় না; এটি center-ই থাকে।
   5. নির্দিষ্ট অন্য alignment দরকার হলে Align ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - Child-কে center-এ রাখা।
   - widthFactor ও heightFactor-এর প্রভাব বোঝা।
   - Center ও Align-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CENTER
================================================================================

Center({
  Key? key,
  double? widthFactor,
  double? heightFactor,
  Widget? child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. widthFactor
   - Type: double?
   - Default: null
   - Non-null হলে child-এর width-এর সঙ্গে factor গুণ করে Center-এর width
     নির্ধারণে ব্যবহৃত হয়।

3. heightFactor
   - Type: double?
   - Default: null
   - Non-null হলে child-এর height-এর সঙ্গে factor গুণ করে Center-এর height
     নির্ধারণে ব্যবহৃত হয়।

4. child
   - Type: Widget?
   - Default: null
   - যে widget-কে center-এ রাখা হবে।

================================================================================
🇧🇩 4.1 RELATED ALIGNMENT API
================================================================================

// Center-এর internal alignment equivalent:
Alignment.center

// Align-এ ব্যবহারযোগ্য অন্য alignment:
Alignment.topLeft
Alignment.topCenter
Alignment.topRight
Alignment.centerLeft
Alignment.centerRight
Alignment.bottomLeft
Alignment.bottomCenter
Alignment.bottomRight

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Align
   - Center-এর মতো child align করে, তবে alignment customize করা যায়।

2. Alignment
   - x/y coordinate দিয়ে child-এর position নির্ধারণ করে।

3. AlignmentDirectional
   - TextDirection অনুযায়ী start/end alignment নির্ধারণ করে।

4. Padding
   - Child-এর চারপাশে spacing তৈরি করে।

5. SizedBox
   - নির্দিষ্ট width/height দিয়ে layout size সীমাবদ্ধ করে।

6. LayoutBuilder
   - Parent constraints অনুযায়ী responsive layout তৈরি করতে সাহায্য করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic Center

const Center(
  child: Text('Centered text'),
);

📌 B. Center an Icon

const Center(
  child: Icon(Icons.home, size: 48),
);

📌 C. Center with widthFactor and heightFactor

const Center(
  widthFactor: 2,
  heightFactor: 2,
  child: Icon(Icons.star, size: 40),
);

📌 D. Center inside a fixed-size parent

SizedBox(
  width: 240,
  height: 160,
  child: ColoredBox(
    color: Colors.teal,
    child: Center(
      child: Icon(Icons.place, color: Colors.white),
    ),
  ),
);

📌 E. Compare Center and Align

const Center(
  child: Text('Always centered'),
);

const Align(
  alignment: Alignment.bottomRight,
  child: Text('Bottom right'),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Center
- Align
- Alignment
- AlignmentDirectional
- AlignmentGeometry
- Padding
- SizedBox
- LayoutBuilder
- BoxConstraints

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Center a Text widget inside the Scaffold body.
2. Center an Icon inside a fixed-size Container.
3. Change widthFactor and heightFactor and observe the size.
4. Remove both factors and compare the result.
5. Compare Center with Align(alignment: Alignment.center).
6. Place Center inside Padding and observe the layout.
7. Test Center under tight and loose parent constraints.

================================================================================
*/
