import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SizedOverflowBoxPracticeApp());

class SizedOverflowBoxPracticeApp extends StatelessWidget {
  const SizedOverflowBoxPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('SizedOverflowBox Practice')),
        body: Center(
          child: SizedOverflowBox(
            size: const Size(160, 100),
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
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. MaterialApp অ্যাপের root widget।
2. Scaffold একটি Material page structure তৈরি করে।
3. Center SizedOverflowBox-কে page-এর কেন্দ্রে রাখে।
4. size: Size(160, 100) SizedOverflowBox-এর নিজের layout size নির্ধারণ করে।
5. Child Container-এর width 240 এবং height 140; তাই child parent-এর size ছাড়িয়ে যায়।
6. alignment: Alignment.center child-কে SizedOverflowBox-এর center-এ রাখে।
7. SizedOverflowBox-এর child constraints parent থেকে আসে; size property child-কে
   160 × 100-এ constrain করে না।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SIZEDOVERFLOWBOX
================================================================================

📌 SizedOverflowBox-এর কাজ:
   - নিজের জন্য নির্দিষ্ট size নেয়।
   - কিন্তু child-কে নিজের size-এর constraints না দিয়ে parent থেকে পাওয়া
     constraints pass করে।
   - ফলে child SizedOverflowBox-এর size-এর চেয়ে বড় বা ছোট হতে পারে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. SizedOverflowBox একটি SingleChildRenderObjectWidget।
   2. size parameter required।
   3. alignment-এর default Alignment.center।
   4. child optional।
   5. size property শুধু SizedOverflowBox-এর নিজের layout size নির্ধারণ করে।
   6. Child parent-এর constraints পায়, তাই child overflow করতে পারে।
   7. SizedOverflowBox নিজে overflow clip করে না।

📌 OverflowBox-এর সঙ্গে পার্থক্য:
   - SizedOverflowBox: নিজের size নির্দিষ্ট করে, child-কে parent constraints দেয়।
   - OverflowBox: parent size বজায় রেখে child-এর জন্য আলাদা min/max constraints
     নির্ধারণ করে।

📌 শেখার লক্ষ্য:
   - Parent size ও child constraints আলাদা করে বোঝা।
   - Child overflow কীভাবে হয় তা দেখা।
   - SizedOverflowBox ও OverflowBox-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SIZEDOVERFLOWBOX
================================================================================

SizedOverflowBox({
  Key? key,
  required Size size,
  AlignmentGeometry alignment = Alignment.center,
  Widget? child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. size
   - Type: Size
   - Required: Yes
   - SizedOverflowBox-এর নিজের layout size নির্ধারণ করে।

3. alignment
   - Type: AlignmentGeometry
   - Default: Alignment.center
   - Child-কে SizedOverflowBox-এর মধ্যে position করে।

4. child
   - Type: Widget?
   - Default: null
   - যে widget parent constraints অনুযায়ী layout হবে।

================================================================================
🇧🇩 4.1 SIZE AND ALIGNMENT – RELATED TYPES
================================================================================

📌 Size:
   - Size(width, height)
   - Size.zero
   - Size.infinite
   - Size.square(dimension)
   - Size.fromWidth(width)
   - Size.fromHeight(height)

📌 Alignment:
   - Alignment.center
   - Alignment.topLeft
   - Alignment.bottomRight
   - AlignmentDirectional.centerStart
   - AlignmentDirectional.centerEnd

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. OverflowBox
   - Parent-এর size বজায় রেখে child-এর জন্য আলাদা min/max constraints নির্ধারণ করে।

2. SizedBox
   - নির্দিষ্ট size-এর constraints child-এর উপর প্রয়োগ করে।

3. ConstrainedBox
   - Child-এর জন্য additional BoxConstraints প্রয়োগ করে।

4. UnconstrainedBox
   - Parent constraints child-এর কাছে loosen বা remove করে।

5. ClipRect
   - Child-এর overflow paint নির্দিষ্ট rectangle-এ clip করে।

6. Size
   - Width ও height-এর pair ধারণ করে।

7. AlignmentGeometry
   - Alignment ও AlignmentDirectional-এর common base type।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Smaller child

SizedOverflowBox(
  size: const Size(160, 100),
  child: const SizedBox(
    width: 80,
    height: 40,
    child: ColoredBox(color: Colors.teal),
  ),
);

📌 B. Larger child

SizedOverflowBox(
  size: const Size(120, 80),
  child: Container(
    width: 240,
    height: 140,
    color: Colors.teal,
  ),
);

📌 C. Align child to bottom-right

SizedOverflowBox(
  size: const Size(160, 100),
  alignment: Alignment.bottomRight,
  child: const SizedBox(
    width: 220,
    height: 120,
    child: ColoredBox(color: Colors.teal),
  ),
);

📌 D. Clip overflow

ClipRect(
  child: SizedOverflowBox(
    size: const Size(160, 100),
    child: const SizedBox(
      width: 240,
      height: 140,
      child: ColoredBox(color: Colors.teal),
    ),
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SizedOverflowBox
- OverflowBox
- Size
- Alignment
- AlignmentDirectional
- AlignmentGeometry
- SizedBox
- ConstrainedBox
- UnconstrainedBox
- ClipRect

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a SizedOverflowBox with Size(160, 100).
2. Place a smaller child inside it.
3. Place a larger child inside it and observe overflow.
4. Change alignment to topLeft and bottomRight.
5. Compare SizedOverflowBox with OverflowBox.
6. Compare SizedOverflowBox with SizedBox.
7. Use ClipRect to clip the overflowing child.
8. Observe the difference between parent size and child size.

================================================================================
*/
