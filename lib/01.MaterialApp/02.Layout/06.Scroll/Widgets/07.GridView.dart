import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const GridViewPracticeApp());

class GridViewPracticeApp extends StatelessWidget {
  const GridViewPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('GridView Practice')),
        body: GridView(
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 1,
          ),
          children: List.generate(
            12,
            (index) => Container(
              color: Colors.teal.shade100,
              alignment: Alignment.center,
              child: Text('Grid item $index'),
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
2. GridView একটি scrollable two-dimensional grid তৈরি করে।
3. padding content-এর চারপাশে 12 logical pixels spacing দেয়।
4. gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(2) দুইটি column তৈরি করে।
5. mainAxisSpacing row-এর মাঝে vertical gap তৈরি করে।
6. crossAxisSpacing column-এর মাঝে horizontal gap তৈরি করে।
7. childAspectRatio: 1 প্রতিটি tile-কে square ratio-তে রাখে।
8. children list-এ 12টি Container grid cell হিসেবে দেখানো হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – GRIDVIEW
================================================================================

📌 GridView-এর কাজ:
   - Children-কে two-dimensional grid-এ সাজিয়ে scrollable viewport তৈরি করে।
   - Grid layout-এর geometry SliverGridDelegate দ্বারা নির্ধারিত হয়।
   - GridView নিজে কোন delegate ব্যবহার করবে তা নির্ধারণ করে; delegate child-এর
     cross-axis count/extent, spacing ও aspect ratio নির্ধারণ করে।

📌 Widget type:
   - GridView একটি BoxScrollView-এর subclass এবং StatelessWidget।
   - gridDelegate required।
   - children constructor-এ explicit widget list দেওয়া হয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. scrollDirection default Axis.vertical।
   2. reverse default false।
   3. shrinkWrap default false।
   4. padding default null; null হলে MediaQuery padding automatically apply হতে পারে।
   5. gridDelegate required।
   6. children default empty list।
   7. gridDelegate-এর fixed count বা max extent strategy ব্যবহার করা যায়।
   8. GridView নিজে scrollable; children list explicit হলে widgets আগে থেকেই তৈরি হয়।
   9. Large/dynamic data-এর জন্য GridView.builder বেশি efficient।
   10. shrinkWrap true হলে content অনুযায়ী viewport size নির্ধারিত হয়; layout cost বাড়তে পারে।

📌 Axis:
   - Vertical GridView: crossAxis হলো horizontal; crossAxisCount মানে column count।
   - Horizontal GridView: crossAxis হলো vertical; crossAxisCount মানে row count।

📌 শেখার লক্ষ্য:
   - GridView ও SliverGridDelegate-এর সম্পর্ক বোঝা।
   - Grid cell-এর count, spacing ও aspect ratio নিয়ন্ত্রণ করা।
   - GridView ও GridView.builder-এর পার্থক্য বোঝা।
   - Scroll constraints ও performance বিবেচনা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – GRIDVIEW
================================================================================

GridView({
  Key? key,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  ScrollController? controller,
  bool? primary,
  ScrollPhysics? physics,
  bool shrinkWrap = false,
  EdgeInsetsGeometry? padding,
  required SliverGridDelegate gridDelegate,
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
   - Horizontal বা vertical scrolling নির্ধারণ করে।

2. reverse → bool
   - Default false।
   - Scroll direction reverse করে।

3. controller → ScrollController?
   - Scroll position read, jump ও animate করে।

4. primary → bool?
   - Default null।
   - PrimaryScrollController inherit করবে কি না নির্ধারণ করে।
   - true হলে explicit controller দেওয়া যাবে না।

5. physics → ScrollPhysics?
   - Default null।
   - Scroll interaction behavior নির্ধারণ করে।

6. shrinkWrap → bool
   - Default false।
   - Scrollable viewport-এর main-axis size content অনুযায়ী নির্ধারণ করে কি না।

7. padding → EdgeInsetsGeometry?
   - Default null।
   - Grid content-এর চারপাশে padding।
   - Null হলে MediaQuery padding automatically apply হতে পারে।

8. gridDelegate → SliverGridDelegate
   - Required।
   - Grid cell layout geometry নির্ধারণ করে।

9. addAutomaticKeepAlives → bool
   - Default true।
   - Automatic keep-alive wrapper যোগ করে।

10. addRepaintBoundaries → bool
    - Default true।
    - Child-এর repaint boundary wrapper যোগ করে।

11. addSemanticIndexes → bool
    - Default true।
    - Child semantic index wrapper যোগ করে।

12. cacheExtent → double?
    - Deprecated after Flutter 3.41.0-0.0.pre।
    - scrollCacheExtent ব্যবহার করো।

13. scrollCacheExtent → ScrollCacheExtent?
    - Viewport-এর আগে/পরে content cache area নির্ধারণ করে।

14. children → List<Widget>
    - Default const empty list।
    - Explicit grid child widgets-এর list।

15. semanticChildCount → int?
    - Accessibility semantics-এ child count নির্ধারণ করে।

16. dragStartBehavior → DragStartBehavior
    - Default DragStartBehavior.start।

17. keyboardDismissBehavior → ScrollViewKeyboardDismissBehavior?
    - Scroll করার সময় keyboard dismiss behavior নির্ধারণ করে।

18. restorationId → String?
    - Scroll position restoration identifier।

19. clipBehavior → Clip
    - Default Clip.hardEdge।

20. hitTestBehavior → HitTestBehavior
    - Default HitTestBehavior.opaque।

================================================================================
🇧🇩 4.1 GRIDDELEGATE – MAIN IMPLEMENTATIONS
================================================================================

1. SliverGridDelegateWithFixedCrossAxisCount
   - Cross axis-এ fixed number of columns/rows তৈরি করে।
   - crossAxisCount required।

2. SliverGridDelegateWithMaxCrossAxisExtent
   - Cross axis-এ tile-এর maximum extent নির্ধারণ করে।
   - Available space অনুযায়ী count হিসাব হয়।

📌 Common parameters:
   - mainAxisSpacing
   - crossAxisSpacing
   - childAspectRatio
   - mainAxisExtent

📌 childAspectRatio = cross-axis extent / main-axis extent।
   - Vertical grid: width / height।
   - Horizontal grid: height / width।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. GridView.builder
   - Lazy child creation-এর জন্য।

2. GridView.count
   - Fixed crossAxisCount-এর জন্য।

3. GridView.extent
   - Maximum cross-axis extent-এর জন্য।

4. GridView.custom
   - Custom SliverChildDelegate-এর জন্য।

5. SliverGridDelegate
   - Grid cell layout strategy নির্ধারণ করে।

6. SliverChildDelegate
   - Grid child creation strategy নির্ধারণ করে।

7. SliverGrid
   - CustomScrollView-এর মধ্যে grid sliver তৈরি করে।

8. CustomScrollView
   - একাধিক sliver এক scrollable viewport-এ combine করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. GridView with fixed cross-axis count

GridView(
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 3,
    mainAxisSpacing: 8,
    crossAxisSpacing: 8,
  ),
  children: List.generate(
    30,
    (index) => Card(child: Center(child: Text('Item $index'))),
  ),
);

📌 B. GridView with maximum cross-axis extent

GridView(
  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: 160,
    mainAxisSpacing: 8,
    crossAxisSpacing: 8,
  ),
  children: List.generate(
    30,
    (index) => Card(child: Center(child: Text('Item $index'))),
  ),
);

📌 C. Horizontal GridView

SizedBox(
  height: 300,
  child: GridView(
    scrollDirection: Axis.horizontal,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
    ),
    children: List.generate(
      20,
      (index) => Card(child: Center(child: Text('Item $index'))),
    ),
  ),
);

📌 D. GridView with fixed main-axis extent

GridView(
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    mainAxisExtent: 140,
  ),
  children: List.generate(
    10,
    (index) => Card(child: Center(child: Text('Item $index'))),
  ),
);

📌 E. Scrollable grid inside a page

SingleChildScrollView(
  child: Column(
    children: [
      const Text('Grid section'),
      GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        children: const [
          ColoredBox(color: Colors.teal),
          ColoredBox(color: Colors.teal),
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

- GridView
- GridView.builder
- GridView.count
- GridView.extent
- GridView.custom
- SliverGridDelegate
- SliverGridDelegateWithFixedCrossAxisCount
- SliverGridDelegateWithMaxCrossAxisExtent
- SliverChildDelegate
- SliverChildBuilderDelegate
- SliverGrid
- CustomScrollView
- ScrollController
- ScrollPhysics
- ScrollCacheExtent

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a GridView with two columns.
2. Change crossAxisCount to three and four.
3. Compare FixedCrossAxisCount and MaxCrossAxisExtent delegates.
4. Change mainAxisSpacing and crossAxisSpacing separately.
5. Change childAspectRatio and observe tile dimensions.
6. Set mainAxisExtent and compare it with childAspectRatio.
7. Change scrollDirection to horizontal and reinterpret crossAxisCount.
8. Create a scrollable grid inside SingleChildScrollView.
9. Compare GridView and GridView.builder.
10. Replace deprecated cacheExtent with scrollCacheExtent.

================================================================================
*/
