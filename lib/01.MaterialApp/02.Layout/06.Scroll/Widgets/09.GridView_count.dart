import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const GridViewCountPracticeApp());

class GridViewCountPracticeApp extends StatelessWidget {
  const GridViewCountPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('GridView.count Practice')),
        body: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 1,
          padding: const EdgeInsets.all(12),
          children: List.generate(
            12,
            (index) => Card(
              color: Colors.teal.shade100,
              child: Center(child: Text('Grid item $index')),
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

1. MaterialApp ও Scaffold app structure তৈরি করে।
2. GridView.count fixed cross-axis count দিয়ে grid তৈরি করে।
3. crossAxisCount: 2 vertical grid-এ দুইটি column তৈরি করে।
4. mainAxisSpacing row-এর মাঝে vertical gap দেয়।
5. crossAxisSpacing column-এর মাঝে horizontal gap দেয়।
6. childAspectRatio: 1 square tile তৈরি করে।
7. children list-এ 12টি Card grid cell হিসেবে দেখানো হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – GRIDVIEW.COUNT
================================================================================

📌 GridView.count-এর কাজ:
   - Fixed cross-axis count দিয়ে scrollable grid তৈরি করে।
   - এটি GridView-এর convenience named constructor।
   - Internally SliverGridDelegateWithFixedCrossAxisCount ব্যবহার করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. crossAxisCount required এবং positive integer হতে হবে।
   2. Vertical grid-এ crossAxisCount হলো column সংখ্যা।
   3. Horizontal grid-এ crossAxisCount হলো row সংখ্যা।
   4. mainAxisSpacing main axis-এ tile gap নির্ধারণ করে।
   5. crossAxisSpacing cross axis-এ tile gap নির্ধারণ করে।
   6. childAspectRatio হলো cross-axis extent / main-axis extent।
   7. mainAxisExtent non-null হলে childAspectRatio-এর main-axis extent override করে।
   8. children explicit list; large/dynamic data-এর জন্য GridView.builder ব্যবহার করো।
   9. shrinkWrap default false।
   10. cacheExtent deprecated; scrollCacheExtent ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - Fixed column/row count grid তৈরি করা।
   - Spacing ও aspect ratio নিয়ন্ত্রণ করা।
   - GridView.count ও GridView.builder-এর পার্থক্য বোঝা।
   - Horizontal grid-এ crossAxisCount-এর অর্থ বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – GRIDVIEW.COUNT
================================================================================

GridView.count({
  Key? key,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  ScrollController? controller,
  bool? primary,
  ScrollPhysics? physics,
  bool shrinkWrap = false,
  EdgeInsetsGeometry? padding,
  required int crossAxisCount,
  double mainAxisSpacing = 0.0,
  double crossAxisSpacing = 0.0,
  double childAspectRatio = 1.0,
  double? mainAxisExtent,
  bool addAutomaticKeepAlives = true,
  bool addRepaintBoundaries = true,
  bool addSemanticIndexes = true,
  double? cacheExtent, // Deprecated after Flutter 3.41.0-0.0.pre
  ScrollCacheExtent? scrollCacheExtent,
  List<Widget> children = const <Widget>[],
  int? semanticChildCount,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  ScrollViewKeyboardDismissBehavior? keyboardDismissBehavior,
  String? restorationId,
  Clip clipBehavior = Clip.hardEdge,
  HitTestBehavior hitTestBehavior = HitTestBehavior.opaque,
})

📌 Constructor Parameters:

1. scrollDirection → Axis
   - Default Axis.vertical।

2. reverse → bool
   - Default false।

3. controller → ScrollController?
   - Scroll position read, jump ও animate করে।

4. primary → bool?
   - Default null।
   - PrimaryScrollController inherit করবে কি না নির্ধারণ করে।

5. physics → ScrollPhysics?
   - Default null।
   - Scroll interaction behavior নির্ধারণ করে।

6. shrinkWrap → bool
   - Default false।
   - Viewport-এর main-axis size content অনুযায়ী নির্ধারণ করে কি না।

7. padding → EdgeInsetsGeometry?
   - Default null।
   - Grid content-এর চারপাশে padding।

8. crossAxisCount → int
   - Required।
   - Cross axis-এ tile সংখ্যা।
   - Positive integer হতে হবে।

9. mainAxisSpacing → double
   - Default 0.0।
   - Main axis-এ adjacent tile-এর gap।

10. crossAxisSpacing → double
    - Default 0.0।
    - Cross axis-এ adjacent tile-এর gap।

11. childAspectRatio → double
    - Default 1.0।
    - Cross-axis extent / main-axis extent ratio।

12. mainAxisExtent → double?
    - Default null।
    - Non-null হলে child-এর main-axis extent fixed করে।

13. addAutomaticKeepAlives → bool
    - Default true।

14. addRepaintBoundaries → bool
    - Default true।

15. addSemanticIndexes → bool
    - Default true।

16. cacheExtent → double?
    - Deprecated after Flutter 3.41.0-0.0.pre।
    - scrollCacheExtent ব্যবহার করো।

17. scrollCacheExtent → ScrollCacheExtent?
    - Viewport-এর আগে/পরে content cache area নির্ধারণ করে।

18. children → List<Widget>
    - Default const empty list।
    - Explicit grid child widgets-এর list।

19. semanticChildCount → int?
    - Accessibility semantics-এ child count নির্ধারণ করে।

20. dragStartBehavior → DragStartBehavior
    - Default DragStartBehavior.start।

21. keyboardDismissBehavior → ScrollViewKeyboardDismissBehavior?
    - Scroll করার সময় keyboard dismiss behavior নির্ধারণ করে।

22. restorationId → String?
    - Scroll position restoration identifier।

23. clipBehavior → Clip
    - Default Clip.hardEdge।

24. hitTestBehavior → HitTestBehavior
    - Default HitTestBehavior.opaque।

================================================================================
🇧🇩 4.1 GRIDVIEW.COUNT AND ITS DELEGATE
================================================================================

📌 Internally creates:

SliverGridDelegateWithFixedCrossAxisCount(
  crossAxisCount: crossAxisCount,
  mainAxisSpacing: mainAxisSpacing,
  crossAxisSpacing: crossAxisSpacing,
  childAspectRatio: childAspectRatio,
  mainAxisExtent: mainAxisExtent,
)

📌 Grid tile geometry:
   - Vertical grid: width/height = childAspectRatio।
   - Horizontal grid: height/width = childAspectRatio।
   - mainAxisExtent non-null হলে fixed main-axis size ব্যবহার হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. GridView
   - Required gridDelegate দিয়ে grid layout তৈরি করে।

2. GridView.builder
   - Lazy child creation-এর জন্য।

3. GridView.extent
   - Maximum cross-axis extent দিয়ে responsive grid তৈরি করে।

4. GridView.custom
   - Custom SliverChildDelegate ব্যবহার করে।

5. SliverGridDelegateWithFixedCrossAxisCount
   - Fixed cross-axis count grid layout strategy।

6. SliverGridDelegateWithMaxCrossAxisExtent
   - Maximum cross-axis extent grid layout strategy।

7. ScrollCacheExtent
   - Viewport-এর cache area নির্ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Three columns

GridView.count(
  crossAxisCount: 3,
  children: List.generate(
    30,
    (index) => Card(child: Center(child: Text('Item $index'))),
  ),
);

📌 B. Wide tiles

GridView.count(
  crossAxisCount: 2,
  childAspectRatio: 1.5,
  children: List.generate(
    10,
    (index) => Card(child: Center(child: Text('Item $index'))),
  ),
);

📌 C. Fixed tile height

GridView.count(
  crossAxisCount: 2,
  mainAxisExtent: 140,
  children: List.generate(
    10,
    (index) => Card(child: Center(child: Text('Item $index'))),
  ),
);

📌 D. Horizontal grid

SizedBox(
  height: 300,
  child: GridView.count(
    scrollDirection: Axis.horizontal,
    crossAxisCount: 2,
    children: List.generate(
      10,
      (index) => Card(child: Center(child: Text('Item $index'))),
    ),
  ),
);

📌 E. Scrollable page with a small grid

SingleChildScrollView(
  child: Column(
    children: [
      const Text('Header'),
      GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        children: const [
          ColoredBox(color: Colors.teal),
          ColoredBox(color: Colors.teal),
        ],
      ),
    ],
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- GridView.count
- GridView
- GridView.builder
- GridView.extent
- GridView.custom
- SliverGridDelegateWithFixedCrossAxisCount
- SliverGridDelegateWithMaxCrossAxisExtent
- ScrollCacheExtent
- ScrollController
- ScrollPhysics
- SingleChildScrollView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a two-column grid with 12 items.
2. Change crossAxisCount to 3 and 4.
3. Change mainAxisSpacing and crossAxisSpacing.
4. Change childAspectRatio to 1.5.
5. Use mainAxisExtent to set fixed tile height.
6. Change scrollDirection to Axis.horizontal.
7. Compare GridView.count with GridView.builder.
8. Place a small GridView.count inside SingleChildScrollView.
9. Test shrinkWrap true and false.
10. Replace deprecated cacheExtent with scrollCacheExtent.

================================================================================
*/
