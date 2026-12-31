import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const FractionallySizedBoxPracticeApp());

class FractionallySizedBoxPracticeApp extends StatelessWidget {
  const FractionallySizedBoxPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('FractionallySizedBox Practice')),
        body: Center(
          child: FractionallySizedBox(
            widthFactor: 0.8,
            heightFactor: 0.5,
            alignment: Alignment.center,
            child: ColoredBox(color: Colors.teal),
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
3. Center available body space-এর constraints child-এর জন্য loose করে দেয়।
4. FractionallySizedBox parent-এর available width-এর 80% এবং height-এর 50%
   অনুযায়ী child-এর size নির্ধারণ করে।
5. alignment: Alignment.center child-কে resulting area-এর কেন্দ্রে রাখে।
6. ColoredBox fractional size পাওয়া area-তে background color আঁকে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – FRACTIONALLYSIZEDBOX
================================================================================

📌 FractionallySizedBox-এর কাজ:
   - Parent-এর available size-এর নির্দিষ্ট fraction অনুযায়ী child-এর size
     নির্ধারণ করে।
   - widthFactor ও heightFactor দিয়ে width এবং height-এর fraction নির্ধারণ হয়।
   - Responsive layout-এ parent size-এর অনুপাতে child size করতে কাজে লাগে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. এটি একটি SingleChildRenderObjectWidget।
   2. alignment-এর default Alignment.center।
   3. widthFactor ও heightFactor nullable double।
   4. widthFactor null হলে width axis-এ parent-এর max constraint সরাসরি ব্যবহার হয়।
   5. heightFactor null হলে height axis-এ parent-এর max constraint সরাসরি ব্যবহার হয়।
   6. Factor কাজ করার জন্য parent-এর সংশ্লিষ্ট axis-এ bounded max constraint থাকা
      প্রয়োজন।
   7. Parent constraint unbounded হলে fractional size নির্ধারণের জন্য finite
      dimension পাওয়া যায় না।

📌 উদাহরণ:
   - widthFactor: 0.5 → parent-এর available width-এর অর্ধেক।
   - heightFactor: 0.8 → parent-এর available height-এর 80%।
   - widthFactor: 1.0 → parent-এর available width পুরোটা।

📌 শেখার লক্ষ্য:
   - Parent size-এর অনুপাতে child size করা।
   - widthFactor ও heightFactor-এর পার্থক্য বোঝা।
   - Bounded ও unbounded constraints-এর প্রভাব বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – FRACTIONALLYSIZEDBOX
================================================================================

FractionallySizedBox({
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
   - Child-কে resulting fractional area-এর মধ্যে position করে।

3. widthFactor
   - Type: double?
   - Default: null
   - Non-null হলে parent-এর max width-এর fraction নির্ধারণ করে।

4. heightFactor
   - Type: double?
   - Default: null
   - Non-null হলে parent-এর max height-এর fraction নির্ধারণ করে।

5. child
   - Type: Widget?
   - Default: null
   - যে widget-কে fractional size দেওয়া হবে।

================================================================================
🇧🇩 4.1 ALIGNMENT – RELEVANT TYPES
================================================================================

// Alignment presets
Alignment.center
Alignment.topLeft
Alignment.topCenter
Alignment.topRight
Alignment.centerLeft
Alignment.centerRight
Alignment.bottomLeft
Alignment.bottomCenter
Alignment.bottomRight

// Direction-aware alignment
AlignmentDirectional.centerStart
AlignmentDirectional.centerEnd

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Align
   - Parent-এর মধ্যে child position নির্ধারণ করে।

2. Center
   - Child-কে center-এ রাখে; এটি Align-এর specialized form।

3. SizedBox
   - Fixed width ও height constraint তৈরি করে।

4. ConstrainedBox
   - Child-এর জন্য BoxConstraints নির্ধারণ করে।

5. LayoutBuilder
   - Parent constraints পড়ে fraction বা breakpoint অনুযায়ী layout তৈরি করতে সাহায্য করে।

6. AlignmentGeometry
   - Alignment এবং AlignmentDirectional-এর common base type।

7. BoxConstraints
   - Parent-এর min/max width ও height constraint ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Half width

FractionallySizedBox(
  widthFactor: 0.5,
  child: Container(height: 60, color: Colors.teal),
);

📌 B. 80% width and 40% height

FractionallySizedBox(
  widthFactor: 0.8,
  heightFactor: 0.4,
  child: const ColoredBox(color: Colors.teal),
);

📌 C. Align child to bottom-right

FractionallySizedBox(
  widthFactor: 0.7,
  heightFactor: 0.5,
  alignment: Alignment.bottomRight,
  child: const ColoredBox(color: Colors.teal),
);

📌 D. Fractional size inside fixed parent

SizedBox(
  width: 300,
  height: 200,
  child: FractionallySizedBox(
    widthFactor: 0.5,
    heightFactor: 0.5,
    child: const ColoredBox(color: Colors.teal),
  ),
);

📌 E. Directional alignment

FractionallySizedBox(
  widthFactor: 0.6,
  alignment: AlignmentDirectional.centerEnd,
  child: const Text('End aligned'),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- FractionallySizedBox
- Alignment
- AlignmentDirectional
- AlignmentGeometry
- BoxConstraints
- LayoutBuilder
- ConstrainedBox
- SizedBox
- Align
- Center

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Set widthFactor to 0.5 and observe the child width.
2. Set heightFactor to 0.25 and observe the child height.
3. Use both factors together.
4. Change alignment to topLeft and bottomRight.
5. Place FractionallySizedBox inside a fixed-size SizedBox.
6. Compare FractionallySizedBox with SizedBox.
7. Test behavior when parent constraints are unbounded.
8. Use LayoutBuilder to calculate a responsive fraction.

================================================================================
*/
