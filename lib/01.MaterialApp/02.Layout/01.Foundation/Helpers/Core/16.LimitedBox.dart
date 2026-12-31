import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const LimitedBoxPracticeApp());

class LimitedBoxPracticeApp extends StatelessWidget {
  const LimitedBoxPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('LimitedBox Practice')),
        body: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              LimitedBox(
                maxWidth: 240,
                maxHeight: 120,
                child: Container(
                  width: 400,
                  height: 80,
                  color: Colors.teal,
                  alignment: Alignment.center,
                  child: const Text(
                    'Limited width',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Container(
                width: 180,
                height: 80,
                color: Colors.teal,
                alignment: Alignment.center,
                child: const Text('Fixed size'),
              ),
            ],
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

1. SingleChildScrollView horizontal direction-এ scrollable content তৈরি করে।
2. Horizontal scrolling-এর কারণে Row-এর children horizontal axis-এ unbounded
   maxWidth constraints পায়।
3. LimitedBox-এর maxWidth: 240 unbounded width-কে সর্বোচ্চ 240 logical pixels
   পর্যন্ত সীমিত করে।
4. Container-এর নিজের width দেওয়া নেই; তাই LimitedBox-এর maxWidth অনুযায়ী
   এটি size নিতে পারে।
5. SizedBox দ্বিতীয় item-এর আগে fixed horizontal gap তৈরি করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – LIMITEDBOX
================================================================================

📌 LimitedBox-এর কাজ:
   - Parent-এর কোনো axis-এ max constraint unbounded হলে সেই axis-এ maximum
     dimension প্রয়োগ করে।
   - Parent-এর max constraint আগেই bounded হলে LimitedBox-এর সেই axis-এর
     limit কার্যকর হয় না।
   - এটি বিশেষভাবে Unbounded constraints-এর মধ্যে child-এর size সীমিত করতে কাজে লাগে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. LimitedBox একটি SingleChildRenderObjectWidget।
   2. maxWidth-এর default double.infinity।
   3. maxHeight-এর default double.infinity।
   4. child optional।
   5. maxWidth শুধু incoming maxWidth unbounded হলে প্রয়োগ হয়।
   6. maxHeight শুধু incoming maxHeight unbounded হলে প্রয়োগ হয়।
   7. LimitedBox parent constraints সরিয়ে দেয় না; কেবল unbounded dimension-এ
      maximum limit যোগ করে।

📌 LimitedBox ও ConstrainedBox:
   - ConstrainedBox parent constraints-এর সঙ্গে নিজের constraints সবসময় combine করে।
   - LimitedBox-এর maxWidth/maxHeight কেবল সংশ্লিষ্ট incoming max constraint
     unbounded হলে কার্যকর হয়।

📌 শেখার লক্ষ্য:
   - Unbounded constraints চিনতে পারা।
   - Scrollable Row/Column-এ LimitedBox ব্যবহার করা।
   - Bounded ও unbounded parent-এর মধ্যে পার্থক্য বোঝা।
   - LimitedBox ও ConstrainedBox-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – LIMITEDBOX
================================================================================

LimitedBox({
  Key? key,
  double maxWidth = double.infinity,
  double maxHeight = double.infinity,
  Widget? child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. maxWidth
   - Type: double
   - Default: double.infinity
   - Incoming maxWidth unbounded হলে child-এর maximum width নির্ধারণ করে।

3. maxHeight
   - Type: double
   - Default: double.infinity
   - Incoming maxHeight unbounded হলে child-এর maximum height নির্ধারণ করে।

4. child
   - Type: Widget?
   - Default: null
   - যে widget-এর unbounded dimension সীমিত করা হবে।

================================================================================
🇧🇩 4.1 BOXCONSTRAINTS – RELEVANT CONCEPTS
================================================================================

1. hasBoundedWidth
   - maxWidth finite কি না জানায়।

2. hasBoundedHeight
   - maxHeight finite কি না জানায়।

3. maxWidth / maxHeight
   - Parent-এর maximum width ও height constraint।

4. double.infinity
   - Unbounded maximum constraint বোঝাতে ব্যবহৃত হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ConstrainedBox
   - Parent constraints-এর সঙ্গে additional constraints সবসময় combine করে।

2. UnconstrainedBox
   - Child-এর কাছে parent constraints loosen বা remove করতে পারে।

3. OverflowBox
   - Parent-এর constraints-এর বাইরে child size allow করতে পারে।

4. BoxConstraints
   - Minimum ও maximum width/height constraints ধারণ করে।

5. SingleChildScrollView
   - একটি axis-এ child-কে unbounded constraint দিতে পারে।

6. Row / Column
   - Main axis বরাবর children layout করে; main axis-এ unbounded constraint দিতে পারে।

7. LayoutBuilder
   - Parent-এর constraints inspect করতে সাহায্য করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Limit width in horizontal scroll

SingleChildScrollView(
  scrollDirection: Axis.horizontal,
  child: Row(
    children: [
      LimitedBox(
        maxWidth: 200,
        child: Container(
          color: Colors.teal,
          child: const Text('Width is limited'),
        ),
      ),
    ],
  ),
);

📌 B. Limit height in vertical scroll

SingleChildScrollView(
  child: Column(
    children: [
      LimitedBox(
        maxHeight: 120,
        child: const SizedBox(
          height: 300,
          width: 160,
          child: ColoredBox(color: Colors.teal),
        ),
      ),
    ],
  ),
);

📌 C. Compare with ConstrainedBox

ConstrainedBox(
  constraints: const BoxConstraints(maxWidth: 200),
  child: const Text('Constraint applies with bounded or unbounded parent'),
);

📌 D. Observe incoming constraints

LayoutBuilder(
  builder: (context, constraints) {
    return Text(
      'Bounded width: ${constraints.hasBoundedWidth}',
    );
  },
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- LimitedBox
- BoxConstraints
- ConstrainedBox
- UnconstrainedBox
- OverflowBox
- SingleChildScrollView
- Row
- Column
- LayoutBuilder
- SizedBox

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Use LimitedBox inside a horizontal SingleChildScrollView.
2. Use LimitedBox inside a vertical SingleChildScrollView.
3. Change maxWidth and maxHeight.
4. Compare LimitedBox with ConstrainedBox under bounded constraints.
5. Compare LimitedBox with ConstrainedBox under unbounded constraints.
6. Use LayoutBuilder to inspect hasBoundedWidth and hasBoundedHeight.
7. Place LimitedBox inside a Row and a Column.
8. Observe what happens when maxWidth/maxHeight are double.infinity.

================================================================================
*/
