import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SliverFixedExtentListPracticeApp());

class SliverFixedExtentListPracticeApp extends StatelessWidget {
  const SliverFixedExtentListPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: CustomScrollView(
          slivers: [
            const SliverAppBar(
              title: Text('SliverFixedExtentList Practice'),
              pinned: true,
            ),
            SliverFixedExtentList(
              itemExtent: 64,
              delegate: SliverChildBuilderDelegate(
                (context, index) => ListTile(
                  leading: CircleAvatar(child: Text('$index')),
                  title: Text('Fixed item $index'),
                ),
                childCount: 30,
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
3. SliverFixedExtentList প্রতিটি child-এর main-axis extent 64 logical pixels করে।
4. SliverChildBuilderDelegate item on demand তৈরি করে।
5. childCount: 30 মোট list item সংখ্যা নির্ধারণ করে।
6. ListTile প্রতিটি fixed-extent row-এর content তৈরি করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SLIVERFIXEDEXTENTLIST
================================================================================

📌 SliverFixedExtentList-এর কাজ:
   - সব child-এর main-axis extent একই fixed value করে।
   - Child height/width আগে থেকে জানা থাকায় SliverList-এর তুলনায় layout সহজ ও efficient হয়।
   - Vertical scroll-এ itemExtent হলো item height।
   - Horizontal scroll-এ itemExtent হলো item width।

📌 Widget type:
   - SliverFixedExtentList একটি SliverMultiBoxAdaptorWidget।
   - RenderSliverFixedExtentList তৈরি করে।
   - Child creation-এর জন্য SliverChildDelegate প্রয়োজন।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. itemExtent required।
   2. delegate required।
   3. itemExtent প্রতিটি child-এর main-axis size নির্ধারণ করে।
   4. Child content itemExtent-এর চেয়ে বড় হলে overflow/constraint issue হতে পারে।
   5. Variable-height child-এর জন্য SliverList ব্যবহার করো।
   6. Prototype widget-এর extent ব্যবহার করতে SliverPrototypeExtentList ব্যবহার করো।
   7. Large list-এর জন্য SliverChildBuilderDelegate উপযোগী।

📌 শেখার লক্ষ্য:
   - Fixed main-axis extent বোঝা।
   - SliverFixedExtentList ও SliverList তুলনা করা।
   - Child extent জানা থাকলে layout optimization করা।
   - Vertical ও horizontal axis-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SLIVERFIXEDEXTENTLIST
================================================================================

SliverFixedExtentList({
  Key? key,
  required double itemExtent,
  required SliverChildDelegate delegate,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. itemExtent
   - Type: double
   - Required।
   - প্রতিটি child-এর main-axis extent নির্ধারণ করে।
   - Vertical scroll-এ height; horizontal scroll-এ width।

3. delegate
   - Type: SliverChildDelegate
   - Required।
   - Child creation, count, keep-alive ও semantic behavior নির্ধারণ করে।

================================================================================
🇧🇩 4.1 SLIVERCHILDBUILDERDELEGATE – IMPORTANT PARAMETERS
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
   - Default null; মোট child count নির্ধারণ করে।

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

1. SliverList
   - Variable main-axis extent-এর list তৈরি করে।

2. SliverPrototypeExtentList
   - Prototype widget-এর main-axis extent সব child-এ প্রয়োগ করে।

3. SliverChildDelegate
   - Sliver child creation strategy-এর base class।

4. SliverChildBuilderDelegate
   - Builder callback দিয়ে child on demand তৈরি করে।

5. SliverChildListDelegate
   - Existing widget list থেকে child সরবরাহ করে।

6. CustomScrollView
   - এক viewport-এ একাধিক sliver combine করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Fixed-height list

SliverFixedExtentList(
  itemExtent: 72,
  delegate: SliverChildBuilderDelegate(
    (context, index) => ListTile(title: Text('Item $index')),
    childCount: 50,
  ),
);

📌 B. Horizontal fixed-width list

CustomScrollView(
  scrollDirection: Axis.horizontal,
  slivers: [
    SliverFixedExtentList(
      itemExtent: 160,
      delegate: SliverChildBuilderDelegate(
        (context, index) => Card(child: Center(child: Text('Item $index'))),
        childCount: 20,
      ),
    ),
  ],
);

📌 C. Compare with variable extent list

SliverList(
  delegate: SliverChildBuilderDelegate(
    (context, index) => ListTile(
      title: Text('Item $index'),
      subtitle: index.isEven ? const Text('Extra content') : null,
    ),
    childCount: 30,
  ),
);

📌 D. Fixed extent inside a mixed sliver view

CustomScrollView(
  slivers: [
    const SliverAppBar(title: Text('Header'), pinned: true),
    SliverFixedExtentList(
      itemExtent: 64,
      delegate: SliverChildBuilderDelegate(
        (context, index) => ListTile(title: Text('Fixed item $index')),
        childCount: 20,
      ),
    ),
  ],
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SliverFixedExtentList
- RenderSliverFixedExtentList
- SliverList
- SliverPrototypeExtentList
- SliverChildDelegate
- SliverChildBuilderDelegate
- SliverChildListDelegate
- CustomScrollView
- ListTile

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a SliverFixedExtentList with itemExtent 60.
2. Change itemExtent to 80 and compare.
3. Use SliverChildBuilderDelegate with childCount 50.
4. Create a horizontal fixed-width list.
5. Compare SliverFixedExtentList with SliverList.
6. Place a long text child inside a small fixed extent and observe constraints.
7. Use SliverPrototypeExtentList as another extent strategy.
8. Combine fixed extent list with SliverAppBar and SliverGrid.
9. Use SliverChildListDelegate for a small static list.
10. Choose fixed extent or variable extent for a practical list.

================================================================================
*/
