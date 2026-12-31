import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const OverflowBoxPracticeApp());

class OverflowBoxPracticeApp extends StatelessWidget {
  const OverflowBoxPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('OverflowBox Practice')),
        body: Center(
          child: Container(
            width: 160,
            height: 100,
            color: Colors.teal.shade100,
            child: OverflowBox(
              minWidth: 240,
              maxWidth: 240,
              minHeight: 140,
              maxHeight: 140,
              alignment: Alignment.center,
              child: Container(
                width: 240,
                height: 140,
                color: Colors.teal,
                alignment: Alignment.center,
                child: const Text(
                  'Larger child',
                  style: TextStyle(color: Colors.white),
                ),
              ),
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

1. Outer Container-এর size 160 × 100 logical pixels।
2. Outer Container-এর child হিসেবে OverflowBox ব্যবহার করা হয়েছে।
3. OverflowBox নিজে parent-এর 160 × 100 size বজায় রাখে।
4. minWidth/maxWidth: 240 এবং minHeight/maxHeight: 140 child-এর জন্য tight
   240 × 140 constraints তৈরি করে।
5. Inner Container outer parent-এর চেয়ে বড় হয় এবং চারপাশে overflow করে।
6. alignment: Alignment.center child-কে OverflowBox-এর center-এ রাখে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – OVERFLOWBOX
================================================================================

📌 OverflowBox-এর কাজ:
   - Parent-এর layout size বজায় রেখে child-কে parent constraints-এর বাইরে
     layout করার সুযোগ দেয়।
   - Child-এর জন্য min/max width ও height constraints আলাদাভাবে নির্ধারণ করা যায়।
   - Child বড় হলে parent-এর bounds-এর বাইরে paint হতে পারে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. OverflowBox একটি SingleChildRenderObjectWidget।
   2. alignment-এর default Alignment.center।
   3. minWidth, maxWidth, minHeight ও maxHeight nullable double।
   4. Child-এর constraints parent-এর constraints থেকে আলাদা হতে পারে।
   5. OverflowBox নিজে child overflow clip করে না।
   6. Clip দরকার হলে ClipRect বা অন্য clipping widget ব্যবহার করতে হয়।
   7. minWidth <= maxWidth এবং minHeight <= maxHeight হতে হবে।

📌 OverflowBox ও UnconstrainedBox:
   - OverflowBox parent-এর size বজায় রেখে child-কে ভিন্ন constraints দিতে পারে।
   - UnconstrainedBox নির্দিষ্ট axis-এ parent constraints loosen করে এবং child
     natural size-এ layout হতে পারে।

📌 শেখার লক্ষ্য:
   - Parent size ও child size আলাদা করা।
   - Child-এর min/max constraints নির্ধারণ করা।
   - Overflow ও clipping-এর পার্থক্য বোঝা।
   - OverflowBox ও SizedOverflowBox-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – OVERFLOWBOX
================================================================================

OverflowBox({
  Key? key,
  AlignmentGeometry alignment = Alignment.center,
  double? minWidth,
  double? maxWidth,
  double? minHeight,
  double? maxHeight,
  OverflowBoxFit fit = OverflowBoxFit.max,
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
   - Parent-এর bounds-এর তুলনায় child-এর position নির্ধারণ করে।

3. minWidth
   - Type: double?
   - Default: null
   - Child-এর minimum width constraint।

4. maxWidth
   - Type: double?
   - Default: null
   - Child-এর maximum width constraint।

5. minHeight
   - Type: double?
   - Default: null
   - Child-এর minimum height constraint।

6. maxHeight
   - Type: double?
   - Default: null
   - Child-এর maximum height constraint।

7. fit
   - Type: OverflowBoxFit
   - Default: OverflowBoxFit.max
   - Child overflow না করলে OverflowBox নিজে কীভাবে size নেবে তা নির্ধারণ করে।

8. child
   - Type: Widget?
   - Default: null
   - যে widget-কে overflow constraints দেওয়া হবে।

================================================================================
🇧🇩 4.1 OVERFLOWBOXFIT – RELATED FIT API
================================================================================

OverflowBoxFit.max
   - Parent-এর constraints যতটা অনুমতি দেয়, child-কে সেই maximum size দেয়।

OverflowBoxFit.deferToChild
   - Child-এর নিজের size-এর উপর নির্ভর করে constraints নির্ধারণ করে।

📌 OverflowBox.fit constructor ব্যবহার করলে OverflowBoxFit দিয়ে fitting behavior
   নির্ধারণ করা যায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. SizedOverflowBox
   - নির্দিষ্ট size বজায় রাখে, কিন্তু child-কে ওই size-এর বাইরে layout করতে দেয়।

2. UnconstrainedBox
   - Parent constraints child-এর কাছে loosen বা remove করে।

3. ConstrainedBox
   - Child-এর উপর additional BoxConstraints প্রয়োগ করে।

4. ClipRect
   - Child-এর paint নির্দিষ্ট rectangular area-তে clip করে।

5. ClipRRect
   - Child-কে rounded rectangle shape-এ clip করে।

6. BoxConstraints
   - Minimum ও maximum width/height constraints ধারণ করে।

7. AlignmentGeometry
   - Alignment ও AlignmentDirectional-এর common base type।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Allow a wider child

SizedBox(
  width: 160,
  height: 100,
  child: OverflowBox(
    minWidth: 240,
    maxWidth: 240,
    child: Container(
      height: 80,
      color: Colors.teal,
    ),
  ),
);

📌 B. Allow a taller child

SizedBox(
  width: 160,
  height: 100,
  child: OverflowBox(
    minHeight: 160,
    maxHeight: 160,
    child: Container(
      width: 120,
      color: Colors.teal,
    ),
  ),
);

📌 C. Clip overflow

ClipRect(
  child: SizedBox(
    width: 160,
    height: 100,
    child: OverflowBox(
      minWidth: 240,
      maxWidth: 240,
      child: Container(
        height: 80,
        color: Colors.teal,
      ),
    ),
  ),
);

📌 D. Directional alignment

OverflowBox(
  alignment: AlignmentDirectional.centerEnd,
  child: const Icon(Icons.star, size: 100),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- OverflowBox
- OverflowBoxFit
- SizedOverflowBox
- UnconstrainedBox
- ConstrainedBox
- BoxConstraints
- ClipRect
- ClipRRect
- Alignment
- AlignmentDirectional

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Place a 240 × 140 child inside a 160 × 100 parent.
2. Change minWidth and maxWidth independently.
3. Change minHeight and maxHeight independently.
4. Test Alignment.topLeft and Alignment.bottomRight.
5. Compare OverflowBox with UnconstrainedBox.
6. Compare OverflowBox with SizedOverflowBox.
7. Use ClipRect to hide overflow.
8. Observe parent size and child size separately.

================================================================================
*/
