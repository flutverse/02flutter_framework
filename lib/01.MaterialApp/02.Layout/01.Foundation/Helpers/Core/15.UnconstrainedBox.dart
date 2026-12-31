import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const UnconstrainedBoxPracticeApp());

class UnconstrainedBoxPracticeApp extends StatelessWidget {
  const UnconstrainedBoxPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('UnconstrainedBox Practice')),
        body: Center(
          child: UnconstrainedBox(
            alignment: Alignment.center,
            child: Container(
              width: 260,
              height: 100,
              color: Colors.teal,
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
3. Center UnconstrainedBox-কে available body space-এর মধ্যে রাখে।
4. UnconstrainedBox child-এর উপর parent-এর maximum width ও height constraints
   সরাসরি প্রয়োগ না করে loose/unconstrained constraints দেয়।
5. Container নিজের width: 260 ও height: 100 অনুযায়ী size নেয়।
6. alignment: Alignment.center child-কে UnconstrainedBox-এর মধ্যে position করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – UNCONSTRAINEDBOX
================================================================================

📌 UnconstrainedBox-এর কাজ:
   - Parent-এর দেওয়া constraints child-এর কাছে loosen বা নির্দিষ্ট axis-এ
     সরিয়ে দেয়।
   - Child নিজের natural size বা নিজস্ব constraints অনুযায়ী বড় হতে পারে।
   - Parent-এর কাছে UnconstrainedBox-এর size এবং child-এর overflow আলাদা বিষয়।

📌 constrainedAxis:
   - null: horizontal ও vertical—দুই axis-এই child-কে unconstrained করে।
   - Axis.horizontal: horizontal axis constrained থাকে; vertical axis loosen হয়।
   - Axis.vertical: vertical axis constrained থাকে; horizontal axis loosen হয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. UnconstrainedBox একটি SingleChildRenderObjectWidget।
   2. alignment-এর default Alignment.center।
   3. constrainedAxis-এর default null।
   4. textDirection optional; directional alignment resolve করতে ব্যবহৃত হয়।
   5. clipBehavior-এর default Clip.none।
   6. Child parent-এর available space ছাড়িয়ে গেলে overflow হতে পারে।
   7. UnconstrainedBox নিজে child-কে scale বা resize করে না।
   8. এটি layout problem-এর সাধারণ সমাধান নয়; অপ্রয়োজনে ব্যবহার করলে overflow
      ও responsive layout সমস্যা তৈরি হতে পারে।

📌 শেখার লক্ষ্য:
   - Parent constraints loosen করা।
   - constrainedAxis-এর আচরণ বোঝা।
   - Overflow-এর কারণ ও clipBehavior বোঝা।
   - UnconstrainedBox ও OverflowBox-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – UNCONSTRAINEDBOX
================================================================================

UnconstrainedBox({
  Key? key,
  AlignmentGeometry alignment = Alignment.center,
  Axis? constrainedAxis,
  TextDirection? textDirection,
  Clip clipBehavior = Clip.none,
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
   - Child-কে UnconstrainedBox-এর মধ্যে position করে।

3. constrainedAxis
   - Type: Axis?
   - Default: null
   - কোন axis-এ constraints বজায় থাকবে তা নির্ধারণ করে।

4. textDirection
   - Type: TextDirection?
   - Default: null
   - Directional alignment resolve করতে ব্যবহৃত হয়।

5. clipBehavior
   - Type: Clip
   - Default: Clip.none
   - Child overflow করলে clipping behavior নির্ধারণ করে।

6. child
   - Type: Widget?
   - Default: null
   - যে widget-কে loosened constraints দেওয়া হবে।

================================================================================
🇧🇩 4.1 AXIS, ALIGNMENT AND CLIP – RELATED VALUES
================================================================================

// Axis
Axis.horizontal
Axis.vertical

// Alignment
Alignment.center
Alignment.topLeft
Alignment.bottomRight

// TextDirection
TextDirection.ltr
TextDirection.rtl

// Clip
Clip.none
Clip.hardEdge
Clip.antiAlias
Clip.antiAliasWithSaveLayer

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. OverflowBox
   - Child-কে parent constraints-এর বাইরে min/max dimensions দিয়ে layout করতে দেয়।

2. LimitedBox
   - Unbounded constraints-এর ক্ষেত্রে maximum dimensions সীমিত করতে পারে।

3. ConstrainedBox
   - Child-এর উপর additional BoxConstraints প্রয়োগ করে।

4. SizedBox
   - Fixed width ও height constraints তৈরি করে।

5. FittedBox
   - Child-কে available bounds-এর মধ্যে scale ও fit করে।

6. AlignmentGeometry
   - Alignment ও AlignmentDirectional-এর common base type।

7. BoxConstraints
   - Minimum ও maximum width/height constraints ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Unconstrain both axes

UnconstrainedBox(
  child: Container(
    width: 180,
    height: 80,
    color: Colors.teal,
  ),
);

📌 B. Keep horizontal axis constrained

UnconstrainedBox(
  constrainedAxis: Axis.horizontal,
  child: const Text('Child has loose vertical constraints'),
);

📌 C. Keep vertical axis constrained

UnconstrainedBox(
  constrainedAxis: Axis.vertical,
  child: const Text('Child has loose horizontal constraints'),
);

📌 D. Align child

UnconstrainedBox(
  alignment: Alignment.bottomRight,
  child: const Icon(Icons.star, size: 48),
);

📌 E. Clip overflow

UnconstrainedBox(
  clipBehavior: Clip.hardEdge,
  child: Container(
    width: 300,
    height: 100,
    color: Colors.teal,
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- UnconstrainedBox
- OverflowBox
- LimitedBox
- ConstrainedBox
- BoxConstraints
- Alignment
- AlignmentDirectional
- AlignmentGeometry
- Clip
- SizedBox

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Place a fixed-size Container inside UnconstrainedBox.
2. Compare constrainedAxis: null and Axis.horizontal.
3. Compare constrainedAxis: null and Axis.vertical.
4. Make the child larger than its parent and observe overflow.
5. Test Clip.none and Clip.hardEdge.
6. Compare UnconstrainedBox with OverflowBox.
7. Compare UnconstrainedBox with ConstrainedBox.
8. Observe the effect of different Alignment values.
9. Test the layout on a narrow screen.

================================================================================
*/
