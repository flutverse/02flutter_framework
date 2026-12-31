import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const GridViewExtentPracticeApp());

class GridViewExtentPracticeApp extends StatelessWidget {
  const GridViewExtentPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('GridView.extent Practice')),
        body: GridView.extent(
          maxCrossAxisExtent: 150,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 1,
          padding: const EdgeInsets.all(12),
          children: List.generate(
            30,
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
2. GridView.extent maximum cross-axis extent দিয়ে grid তৈরি করে।
3. maxCrossAxisExtent: 150 প্রতিটি tile-এর cross-axis extent সর্বোচ্চ 150 logical
   pixels রাখে।
4. Available width অনুযায়ী column সংখ্যা স্বয়ংক্রিয়ভাবে নির্ধারিত হয়।
5. mainAxisSpacing row-এর মাঝে vertical gap দেয়।
6. crossAxisSpacing column-এর মাঝে horizontal gap দেয়।
7. childAspectRatio: 1 square tile তৈরি করে।
8. children list-এ 30টি Card grid cell হিসেবে দেখানো হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – GRIDVIEW.EXTENT
================================================================================

📌 GridView.extent-এর কাজ:
   - Maximum cross-axis extent দিয়ে scrollable grid তৈরি করে।
   - Available cross-axis space অনুযায়ী tile count স্বয়ংক্রিয়ভাবে হিসাব করে।
   - Responsive grid layout-এর জন্য উপযোগী।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. maxCrossAxisExtent required এবং positive value হতে হবে।
   2. Vertical grid-এ এটি tile-এর maximum width।
   3. Horizontal grid-এ এটি tile-এর maximum height।
   4. Available space অনুযায়ী tile count পরিবর্তিত হয়।
   5. mainAxisSpacing main axis-এ tile gap নির্ধারণ করে।
   6. crossAxisSpacing cross axis-এ tile gap নির্ধারণ করে।
   7. childAspectRatio হলো cross-axis extent / main-axis extent।
   8. mainAxisExtent non-null হলে childAspectRatio-এর main-axis extent override করে।
   9. children explicit list; large/dynamic data-এর জন্য GridView.builder ব্যবহার করো।
   10. cacheExtent deprecated; scrollCacheExtent ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - Responsive maximum tile extent নির্ধারণ করা।
   - Fixed crossAxisCount ও maxCrossAxisExtent তুলনা করা।
   - Tile spacing ও aspect ratio নিয়ন্ত্রণ করা।
   - Horizontal grid-এর cross-axis extent বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – GRIDVIEW.EXTENT
================================================================================

GridView.extent({
  Key? key,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  ScrollController? controller,
  bool? primary,
  ScrollPhysics? physics,
  bool shrinkWrap = false,
  EdgeInsetsGeometry? padding,
  required double maxCrossAxisExtent,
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

8. maxCrossAxisExtent → double
   - Required।
   - Cross axis-এ প্রতিটি tile-এর maximum extent।
   - Positive value হতে হবে।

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
🇧🇩 4.1 GRIDVIEW.EXTENT AND ITS DELEGATE
================================================================================

📌 Internally creates:

SliverGridDelegateWithMaxCrossAxisExtent(
  maxCrossAxisExtent: maxCrossAxisExtent,
  mainAxisSpacing: mainAxisSpacing,
  crossAxisSpacing: crossAxisSpacing,
  childAspectRatio: childAspectRatio,
  mainAxisExtent: mainAxisExtent,
)

📌 Responsive behavior:
   - Available cross-axis extent অনুযায়ী tile count হিসাব হয়।
   - প্রতিটি tile-এর cross-axis extent maxCrossAxisExtent অতিক্রম করে না।
   - Vertical grid: tile width সীমিত হয়।
   - Horizontal grid: tile height সীমিত হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. GridView
   - Required gridDelegate দিয়ে grid layout তৈরি করে।

2. GridView.builder
   - Lazy child creation-এর জন্য।

3. GridView.count
   - Fixed cross-axis count-এর জন্য।

4. GridView.custom
   - Custom SliverChildDelegate ব্যবহার করে।

5. SliverGridDelegateWithMaxCrossAxisExtent
   - Maximum cross-axis extent grid layout strategy।

6. SliverGridDelegateWithFixedCrossAxisCount
   - Fixed cross-axis count grid layout strategy।

7. ScrollCacheExtent
   - Viewport-এর cache area নির্ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Responsive tile width

GridView.extent(
  maxCrossAxisExtent: 120,
  children: List.generate(
    30,
    (index) => Card(child: Center(child: Text('Item $index'))),
  ),
);

📌 B. Wider tiles

GridView.extent(
  maxCrossAxisExtent: 220,
  childAspectRatio: 1.5,
  children: List.generate(
    20,
    (index) => Card(child: Center(child: Text('Item $index'))),
  ),
);

📌 C. Fixed tile height

GridView.extent(
  maxCrossAxisExtent: 160,
  mainAxisExtent: 140,
  children: List.generate(
    20,
    (index) => Card(child: Center(child: Text('Item $index'))),
  ),
);

📌 D. Horizontal extent grid

SizedBox(
  height: 300,
  child: GridView.extent(
    scrollDirection: Axis.horizontal,
    maxCrossAxisExtent: 120,
    children: List.generate(
      20,
      (index) => Card(child: Center(child: Text('Item $index'))),
    ),
  ),
);

📌 E. Responsive grid inside a scrollable page

SingleChildScrollView(
  child: Column(
    children: [
      const Text('Grid section'),
      GridView.extent(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        maxCrossAxisExtent: 150,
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

- GridView.extent
- GridView
- GridView.builder
- GridView.count
- GridView.custom
- SliverGridDelegateWithMaxCrossAxisExtent
- SliverGridDelegateWithFixedCrossAxisCount
- ScrollCacheExtent
- ScrollController
- ScrollPhysics
- SingleChildScrollView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a GridView.extent with maxCrossAxisExtent 150.
2. Change maxCrossAxisExtent to 100 and 200.
3. Compare tile count on narrow and wide screens.
4. Change mainAxisSpacing and crossAxisSpacing.
5. Change childAspectRatio.
6. Set mainAxisExtent to a fixed value.
7. Change scrollDirection to horizontal.
8. Compare GridView.extent with GridView.count.
9. Place GridView.extent inside SingleChildScrollView.
10. Replace deprecated cacheExtent with scrollCacheExtent.

================================================================================
*/
