import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SliverGridPracticeApp());

class SliverGridPracticeApp extends StatelessWidget {
  const SliverGridPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: CustomScrollView(
          slivers: [
            const SliverAppBar(
              title: Text('SliverGrid Practice'),
              pinned: true,
            ),
            SliverGrid(
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 1,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => Container(
                  color: Colors.teal.shade100,
                  alignment: Alignment.center,
                  child: Text('Grid $index'),
                ),
                childCount: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. CustomScrollView একটি sliver-based scrollable viewport তৈরি করে।
2. SliverAppBar pinned অবস্থায় top-এ থাকে।
3. SliverGrid একটি grid sliver তৈরি করে।
4. SliverGridDelegateWithFixedCrossAxisCount তিনটি column নির্ধারণ করে।
5. mainAxisSpacing ও crossAxisSpacing tile-এর মাঝে gap নির্ধারণ করে।
6. SliverChildBuilderDelegate item on demand তৈরি করে।
7. childCount: 18 মোট grid child সংখ্যা নির্ধারণ করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SLIVERGRID
================================================================================

📌 SliverGrid-এর কাজ:
   - CustomScrollView-এর মধ্যে lazy two-dimensional grid তৈরি করে।
   - Grid geometry এবং child creation আলাদা delegate দিয়ে নিয়ন্ত্রণ করে।
   - SliverList, SliverAppBar ও অন্য sliver-এর সঙ্গে একই viewport-এ ব্যবহার করা যায়।

📌 Widget type:
   - SliverGrid একটি SliverMultiBoxAdaptorWidget।
   - RenderSliverGrid তৈরি করে।
   - gridDelegate এবং delegate—দুটি required configuration।

📌 দুই delegate-এর দায়িত্ব:
   1. gridDelegate
      - Tile count/extent, spacing, aspect ratio ও main-axis extent নির্ধারণ করে।

   2. delegate
      - Child widgets কীভাবে তৈরি হবে, কতটি child থাকবে ও keep-alive/semantics
        behavior নির্ধারণ করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. gridDelegate required।
   2. delegate required।
   3. Vertical grid-এ crossAxisCount হলো column সংখ্যা।
   4. Horizontal grid-এ crossAxisCount হলো row সংখ্যা।
   5. childAspectRatio = cross-axis extent / main-axis extent।
   6. mainAxisExtent non-null হলে child-এর main-axis extent fixed হয়।
   7. Large/dynamic grid-এর জন্য SliverChildBuilderDelegate উপযোগী।

📌 শেখার লক্ষ্য:
   - SliverGrid-এর দুই delegate-এর পার্থক্য বোঝা।
   - Fixed count ও max extent grid layout তৈরি করা।
   - SliverGrid-কে CustomScrollView-এর অন্য sliver-এর সঙ্গে combine করা।
   - Grid-এর vertical/horizontal axis বুঝতে পারা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SLIVERGRID
================================================================================

SliverGrid({
  Key? key,
  required SliverGridDelegate gridDelegate,
  required SliverChildDelegate delegate,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. gridDelegate
   - Type: SliverGridDelegate
   - Required।
   - Grid tile-এর geometry/layout strategy নির্ধারণ করে।

3. delegate
   - Type: SliverChildDelegate
   - Required।
   - Grid child creation, count, keep-alive ও semantic behavior নির্ধারণ করে।

================================================================================
🇧🇩 4.1 SLIVERGRIDDELEGATE – COMMON IMPLEMENTATIONS
================================================================================

📌 A. SliverGridDelegateWithFixedCrossAxisCount

SliverGridDelegateWithFixedCrossAxisCount({
  required int crossAxisCount,
  double mainAxisSpacing = 0.0,
  double crossAxisSpacing = 0.0,
  double childAspectRatio = 1.0,
  double? mainAxisExtent,
})

1. crossAxisCount
   - Required; cross axis-এ tile count।

2. mainAxisSpacing
   - Default 0.0; main axis-এ tile gap।

3. crossAxisSpacing
   - Default 0.0; cross axis-এ tile gap।

4. childAspectRatio
   - Default 1.0; cross-axis extent / main-axis extent।

5. mainAxisExtent
   - Default null; non-null হলে main-axis child extent fixed করে।

📌 B. SliverGridDelegateWithMaxCrossAxisExtent

SliverGridDelegateWithMaxCrossAxisExtent({
  required double maxCrossAxisExtent,
  double mainAxisSpacing = 0.0,
  double crossAxisSpacing = 0.0,
  double childAspectRatio = 1.0,
  double? mainAxisExtent,
})

1. maxCrossAxisExtent
   - Required; cross axis-এ tile-এর maximum extent।

2. mainAxisSpacing
   - Default 0.0; main axis-এ tile gap।

3. crossAxisSpacing
   - Default 0.0; cross axis-এ tile gap।

4. childAspectRatio
   - Default 1.0; cross-axis extent / main-axis extent।

5. mainAxisExtent
   - Default null; non-null হলে main-axis child extent fixed করে।

================================================================================
🇧🇩 4.2 SLIVERCHILDBUILDERDELEGATE – IMPORTANT PARAMETERS
================================================================================

SliverChildBuilderDelegate(
  NullableIndexedWidgetBuilder builder, {
  ChildIndexGetter? findChildIndexCallback,
  int? childCount,
  bool addAutomaticKeepAlives = true,
  bool addRepaintBoundaries = true,
  bool addSemanticIndexes = true,
  SemanticIndexCallback semanticIndexCallback,
  int semanticIndexOffset = 0,
})

1. builder → NullableIndexedWidgetBuilder
   - Required; BuildContext ও index নিয়ে child তৈরি করে; out-of-range হলে null ফেরত দিতে পারে।

2. childCount → int?
   - Default null; total child count নির্ধারণ করে।

3. addAutomaticKeepAlives → bool
   - Default true; AutomaticKeepAlive wrapper যোগ করে।

4. addRepaintBoundaries → bool
   - Default true; RepaintBoundary wrapper যোগ করে।

5. addSemanticIndexes → bool
   - Default true; IndexedSemantics wrapper যোগ করে।

6. semanticIndexCallback → SemanticIndexCallback
   - Framework-এর built-in default callback ব্যবহার হয়; child-এর semantic index নির্ধারণ করে।

7. semanticIndexOffset → int
   - Default 0; semantic index offset নির্ধারণ করে।

8. findChildIndexCallback → ChildIndexGetter?
   - Key থেকে reordered child-এর নতুন index খুঁজে দেয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CustomScrollView
   - এক viewport-এ একাধিক sliver combine করে।

2. GridView
   - BoxScrollView-based scrollable grid widget।

3. SliverGridDelegate
   - Grid layout strategy-এর abstract base class।

4. SliverGridLayout
   - Grid child geometry ও scroll offset calculation নির্ধারণ করে।

5. SliverGridGeometry
   - Child-এর main/cross axis offset ও extent ধারণ করে।

6. SliverChildDelegate
   - Grid child creation strategy-এর base class।

7. SliverChildBuilderDelegate
   - Builder callback দিয়ে child on demand তৈরি করে।

8. SliverChildListDelegate
   - Existing Widget list থেকে child সরবরাহ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Fixed three-column grid

SliverGrid(
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 3,
    mainAxisSpacing: 8,
    crossAxisSpacing: 8,
  ),
  delegate: SliverChildBuilderDelegate(
    (context, index) => Card(child: Center(child: Text('$index'))),
    childCount: 30,
  ),
);

📌 B. Responsive maximum tile extent

SliverGrid(
  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: 160,
    mainAxisSpacing: 8,
    crossAxisSpacing: 8,
  ),
  delegate: SliverChildBuilderDelegate(
    (context, index) => Card(child: Center(child: Text('$index'))),
    childCount: 30,
  ),
);

📌 C. Fixed main-axis extent

SliverGrid(
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
    mainAxisExtent: 140,
  ),
  delegate: SliverChildBuilderDelegate(
    (context, index) => Card(child: Center(child: Text('$index'))),
    childCount: 20,
  ),
);

📌 D. Grid and list in one viewport

CustomScrollView(
  slivers: [
    SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      delegate: SliverChildBuilderDelegate(
        (context, index) => Card(child: Center(child: Text('Grid $index'))),
        childCount: 8,
      ),
    ),
    SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => ListTile(title: Text('List $index')),
        childCount: 20,
      ),
    ),
  ],
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SliverGrid
- RenderSliverGrid
- SliverGridDelegate
- SliverGridDelegateWithFixedCrossAxisCount
- SliverGridDelegateWithMaxCrossAxisExtent
- SliverGridLayout
- SliverGridGeometry
- SliverChildDelegate
- SliverChildBuilderDelegate
- SliverChildListDelegate
- CustomScrollView
- GridView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a SliverGrid with three columns.
2. Change crossAxisCount to two and four.
3. Compare fixed count and maximum cross-axis extent delegates.
4. Change mainAxisSpacing and crossAxisSpacing.
5. Change childAspectRatio and observe tile size.
6. Use mainAxisExtent to fix tile height.
7. Create a horizontal CustomScrollView with SliverGrid.
8. Combine SliverGrid with SliverList.
9. Use SliverChildListDelegate for a small grid.
10. Use SliverChildBuilderDelegate for a large grid.

================================================================================
*/
