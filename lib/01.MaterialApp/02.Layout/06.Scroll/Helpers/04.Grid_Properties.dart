import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const GridPropertiesPracticeApp());

class GridPropertiesPracticeApp extends StatelessWidget {
  const GridPropertiesPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('GridView Properties Practice')),
        body: GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.2,
          ),
          itemCount: 30,
          itemBuilder: (context, index) {
            return Container(
              color: Colors.teal.shade100,
              alignment: Alignment.center,
              child: Text('Item $index'),
            );
          },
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
2. GridView.builder visible area অনুযায়ী itemBuilder দিয়ে child তৈরি করে।
3. padding: EdgeInsets.all(12) grid content-এর চারপাশে spacing দেয়।
4. SliverGridDelegateWithFixedCrossAxisCount তিনটি column তৈরি করে।
5. mainAxisSpacing row-এর মাঝে vertical gap তৈরি করে।
6. crossAxisSpacing column-এর মাঝে horizontal gap তৈরি করে।
7. childAspectRatio: 1.2 child-এর width/height ratio নির্ধারণ করে।
8. itemCount: 30 মোট item সংখ্যা নির্ধারণ করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – GRIDVIEW PROPERTIES
================================================================================

📌 GridView-এর কাজ:
   - Scrollable two-dimensional grid layout তৈরি করে।
   - GridView-এর layout strategy gridDelegate দ্বারা নির্ধারিত হয়।
   - Large বা dynamic grid-এর জন্য GridView.builder ব্যবহার করা উপযোগী।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. scrollDirection default Axis.vertical।
   2. reverse default false।
   3. shrinkWrap default false।
   4. padding default null; null হলে MediaQuery padding automatically apply হতে পারে।
   5. gridDelegate required; এটি child tile-এর geometry নির্ধারণ করে।
   6. GridView.builder itemBuilder দিয়ে child on demand তৈরি করে।
   7. GridView.count fixed cross-axis count ব্যবহার করে।
   8. GridView.extent maximum cross-axis extent ব্যবহার করে।
   9. GridView নিজে StatelessWidget; scroll position Scrollable/ScrollController
      দ্বারা পরিচালিত হয়।
   10. shrinkWrap true হলে viewport content অনুযায়ী size নেয়; এতে layout cost বাড়তে পারে।

📌 শেখার লক্ষ্য:
   - GridView constructor ও common properties বোঝা।
   - Grid delegate ও GridView-এর দায়িত্ব আলাদা করা।
   - Builder ও explicit children-এর পার্থক্য বোঝা।
   - Padding, scrolling ও caching configuration ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – GRIDVIEW
================================================================================

📌 A. Main constructor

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
  Clip clipBehavior = Clip.hardEdge,
  ScrollViewKeyboardDismissBehavior? keyboardDismissBehavior,
  String? restorationId,
  HitTestBehavior hitTestBehavior = HitTestBehavior.opaque,
})

📌 B. Common properties:

1. scrollDirection → Axis
   - Default Axis.vertical।
   - Scroll direction horizontal নাকি vertical নির্ধারণ করে।

2. reverse → bool
   - Default false।
   - Scroll view-এর scroll direction reverse করে।

3. controller → ScrollController?
   - Scroll position programmatically control করতে ব্যবহৃত হয়।

4. primary → bool?
   - PrimaryScrollController ব্যবহার করবে কি না নির্ধারণ করে।
   - primary true হলে সাধারণত নিজস্ব controller দেওয়া যাবে না।

5. physics → ScrollPhysics?
   - User scroll interaction ও physics behavior নিয়ন্ত্রণ করে।

6. shrinkWrap → bool
   - Default false।
   - Scrollable viewport-এর main-axis size content অনুযায়ী নির্ধারণ করে কি না।

7. padding → EdgeInsetsGeometry?
   - Default null।
   - Null হলে MediaQuery-এর safe padding automatically apply হতে পারে।
   - Automatic padding বাদ দিতে EdgeInsets.zero ব্যবহার করা যায়।

8. gridDelegate → SliverGridDelegate
   - Required।
   - Grid tile-এর layout geometry নির্ধারণ করে।

9. addAutomaticKeepAlives → bool
   - Default true।
   - Child delegate automatic keep-alive wrapper যোগ করবে কি না।

10. addRepaintBoundaries → bool
    - Default true।
    - Child-দের আলাদা repaint boundary দিয়ে wrap করবে কি না।

11. addSemanticIndexes → bool
    - Default true।
    - Child semantic indexing wrapper যোগ করবে কি না।

12. cacheExtent → double?
    - Deprecated after Flutter 3.41.0-0.0.pre।
    - নতুন code-এ scrollCacheExtent ব্যবহার করো।

13. scrollCacheExtent → ScrollCacheExtent?
    - Viewport-এর আগে/পরে কতটা content cache/layout হবে তা নির্ধারণ করে।

14. childrenDelegate → SliverChildDelegate
    - Grid child creation delegate।

15. semanticChildCount → int?
    - Accessibility semantics-এ child count নির্ধারণ করে।

16. dragStartBehavior → DragStartBehavior
    - Drag gesture কখন শুরু হবে তা নির্ধারণ করে।

17. clipBehavior → Clip
    - Grid viewport-এর content clipping behavior নির্ধারণ করে।

18. keyboardDismissBehavior
    - Type: ScrollViewKeyboardDismissBehavior?
    - Scroll interaction-এর সময় keyboard dismiss behavior নির্ধারণ করে।

19. restorationId → String?
    - Scroll offset restoration-এর জন্য identifier।

20. hitTestBehavior → HitTestBehavior
    - Scrollable-এর gesture hit-test behavior নির্ধারণ করে।

================================================================================
🇧🇩 4.1 GRIDVIEW NAMED CONSTRUCTORS
================================================================================

📌 A. GridView.builder

GridView.builder({
  Key? key,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  ScrollController? controller,
  bool? primary,
  ScrollPhysics? physics,
  bool shrinkWrap = false,
  EdgeInsetsGeometry? padding,
  required SliverGridDelegate gridDelegate,
  required NullableIndexedWidgetBuilder itemBuilder,
  ChildIndexGetter? findChildIndexCallback,
  int? itemCount,
  bool addAutomaticKeepAlives = true,
  bool addRepaintBoundaries = true,
  bool addSemanticIndexes = true,
  double? cacheExtent,
  ScrollCacheExtent? scrollCacheExtent,
  int? semanticChildCount,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  ScrollViewKeyboardDismissBehavior? keyboardDismissBehavior,
  String? restorationId,
  Clip clipBehavior = Clip.hardEdge,
  HitTestBehavior hitTestBehavior = HitTestBehavior.opaque,
})

   - Children on demand তৈরি করে।
   - Large বা dynamic grid-এর জন্য উপযোগী।
   - itemCount null হলে builder child count নির্দিষ্ট করে না।

📌 B. GridView.count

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
  double? cacheExtent,
  ScrollCacheExtent? scrollCacheExtent,
  List<Widget> children = const <Widget>[],
  int? semanticChildCount,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  ScrollViewKeyboardDismissBehavior? keyboardDismissBehavior,
  String? restorationId,
  Clip clipBehavior = Clip.hardEdge,
  HitTestBehavior hitTestBehavior = HitTestBehavior.opaque,
})

   - Fixed crossAxisCount-এর grid তৈরি করে।
   - children list আগে থেকে দেওয়া হয়।

📌 C. GridView.extent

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
  double? cacheExtent,
  ScrollCacheExtent? scrollCacheExtent,
  List<Widget> children = const <Widget>[],
  int? semanticChildCount,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  ScrollViewKeyboardDismissBehavior? keyboardDismissBehavior,
  String? restorationId,
  Clip clipBehavior = Clip.hardEdge,
  HitTestBehavior hitTestBehavior = HitTestBehavior.opaque,
})

   - Maximum cross-axis extent দিয়ে responsive tile count নির্ধারণ করে।

📌 D. GridView.custom

GridView.custom({
  Key? key,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  ScrollController? controller,
  bool? primary,
  ScrollPhysics? physics,
  bool shrinkWrap = false,
  EdgeInsetsGeometry? padding,
  required SliverGridDelegate gridDelegate,
  required SliverChildDelegate childrenDelegate,
  double? cacheExtent,
  ScrollCacheExtent? scrollCacheExtent,
  int? semanticChildCount,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  ScrollViewKeyboardDismissBehavior? keyboardDismissBehavior,
  String? restorationId,
  Clip clipBehavior = Clip.hardEdge,
  HitTestBehavior hitTestBehavior = HitTestBehavior.opaque,
})

   - Custom SliverChildDelegate ও SliverGridDelegate গ্রহণ করে।

================================================================================
🇧🇩 4.2 GRIDVIEW COUNT / EXTENT – GRID PARAMETERS
================================================================================

1. crossAxisCount → int
   - GridView.count-এর required parameter।
   - Vertical grid-এ column সংখ্যা; horizontal grid-এ row সংখ্যা।

2. maxCrossAxisExtent → double
   - GridView.extent-এর required parameter।
   - Cross axis-এ একটি tile-এর maximum size।

3. mainAxisSpacing → double
   - Default 0.0।
   - Main axis বরাবর tile gap।

4. crossAxisSpacing → double
   - Default 0.0।
   - Cross axis বরাবর tile gap।

5. childAspectRatio → double
   - Default 1.0।
   - Cross-axis extent / main-axis extent ratio।

6. mainAxisExtent → double?
   - Default null।
   - Non-null হলে main-axis child extent fixed করে; childAspectRatio-এর extent
     calculation override করে।

================================================================================
🇧🇩 4.3 SCROLLCACHEEXTENT – CONSTRUCTORS
================================================================================

1. ScrollCacheExtent.pixels(double pixels)
   - Viewport-এর আগে ও পরে fixed logical pixels cache করে।

2. ScrollCacheExtent.viewport(double value)
   - Viewport-এর main-axis extent-এর multiplier হিসেবে cache area নির্ধারণ করে।

📌 cacheExtent deprecated; current Flutter SDK-তে scrollCacheExtent ব্যবহার করো।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. SliverGridDelegateWithFixedCrossAxisCount
   - Fixed cross-axis tile count নির্ধারণ করে।

2. SliverGridDelegateWithMaxCrossAxisExtent
   - Maximum cross-axis tile extent নির্ধারণ করে।

3. SliverChildBuilderDelegate
   - Builder callback দিয়ে child on demand তৈরি করে।

4. SliverChildListDelegate
   - Existing children list থেকে child সরবরাহ করে।

5. CustomScrollView
   - GridView-এর সমতুল্য SliverGrid-কে অন্য sliver-এর সঙ্গে combine করতে পারে।

6. ScrollController
   - Scroll position control করে।

7. ScrollPhysics
   - Scroll interaction behavior নির্ধারণ করে।

8. MediaQuery
   - GridView-এর default safe padding-এর source হতে পারে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. GridView.builder for large data

Expanded(
  child: GridView.builder(
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
    ),
    itemCount: 100,
    itemBuilder: (context, index) {
      return Card(child: Center(child: Text('Item $index')));
    },
  ),
);

📌 B. GridView.count

GridView.count(
  crossAxisCount: 3,
  mainAxisSpacing: 8,
  crossAxisSpacing: 8,
  children: const [
    ColoredBox(color: Colors.teal),
    ColoredBox(color: Colors.teal),
    ColoredBox(color: Colors.teal),
  ],
);

📌 C. GridView.extent

GridView.extent(
  maxCrossAxisExtent: 160,
  mainAxisSpacing: 8,
  crossAxisSpacing: 8,
  children: const [
    ColoredBox(color: Colors.teal),
    ColoredBox(color: Colors.teal),
    ColoredBox(color: Colors.teal),
  ],
);

📌 D. Remove automatic safe padding

GridView.count(
  padding: EdgeInsets.zero,
  crossAxisCount: 2,
  children: const [
    ColoredBox(color: Colors.teal),
    ColoredBox(color: Colors.teal),
  ],
);

📌 E. Custom cache extent

GridView.builder(
  scrollCacheExtent: const ScrollCacheExtent.viewport(1.0),
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
  ),
  itemCount: 50,
  itemBuilder: (context, index) => Text('Item $index'),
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
- SliverChildListDelegate
- ScrollCacheExtent
- ScrollController
- ScrollPhysics
- CustomScrollView
- SliverGrid

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a GridView.builder with 30 items.
2. Change scrollDirection to Axis.horizontal.
3. Compare GridView.count and GridView.extent.
4. Use padding: EdgeInsets.zero and compare MediaQuery padding.
5. Change shrinkWrap and observe layout behavior.
6. Configure addAutomaticKeepAlives and addRepaintBoundaries.
7. Use scrollCacheExtent.pixels and scrollCacheExtent.viewport.
8. Replace deprecated cacheExtent with scrollCacheExtent.
9. Use GridView.custom with SliverChildBuilderDelegate.
10. Convert a GridView into SliverGrid inside CustomScrollView.

================================================================================
*/
