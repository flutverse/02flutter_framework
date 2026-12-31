import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SliverFundamentalsApp());

class SliverFundamentalsApp extends StatelessWidget {
  const SliverFundamentalsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: CustomScrollView(
          slivers: [
            const SliverAppBar(
              title: Text('Sliver Fundamentals'),
              pinned: true,
              expandedHeight: 160,
              flexibleSpace: FlexibleSpaceBar(
                background: ColoredBox(color: Colors.teal),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => ListTile(
                  title: Text('Sliver item $index'),
                ),
                childCount: 8,
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('A normal box widget inside a sliver scroll view.'),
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

1. CustomScrollView একটি scrollable viewport তৈরি করে, যা slivers গ্রহণ করে।
2. SliverAppBar একটি scroll-aware header তৈরি করে।
3. pinned: true হলে header collapse হওয়ার পর toolbar top-এ থাকে।
4. expandedHeight: 160 expanded header-এর height নির্ধারণ করে।
5. SliverList lazy builder delegate দিয়ে list item তৈরি করে।
6. SliverToBoxAdapter একটি normal Padding/Text box widget-কে sliver sequence-এ যুক্ত করে।
7. সব sliver একই scroll position share করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – SLIVER FUNDAMENTALS
================================================================================

📌 Sliver কী?
   - Sliver হলো scrollable viewport-এর সঙ্গে কাজ করা layout component।
   - SliverAppBar, SliverList ও SliverGrid-এর মতো widget CustomScrollView-এ ব্যবহার হয়।
   - এক viewport-এ header, list, grid ও normal box content combine করা যায়।

📌 Box Widget বনাম Sliver:
   1. Container, Text, Row, Column সাধারণ box widgets।
   2. SliverAppBar, SliverList, SliverGrid হলো sliver widgets।
   3. Box widget সরাসরি CustomScrollView.slivers-এ দেওয়া যায় না।
   4. Box widget-কে SliverToBoxAdapter দিয়ে wrap করতে হয়।

📌 Sliver-এর প্রধান কাজ:
   - Scroll viewport-এর layout ও paint process-এর সঙ্গে সহযোগিতা করা।
   - Visible area অনুযায়ী child layout/paint পরিচালনা করা।
   - Large list/grid-এ lazy child creation support করা।

📌 CustomScrollView-এর গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. slivers হলো sliver widgets-এর list।
   2. scrollDirection default Axis.vertical।
   3. reverse default false।
   4. controller দিয়ে scroll position control করা যায়।
   5. shrinkWrap default false।
   6. scrollCacheExtent দিয়ে viewport-এর আগে/পরে cache area নির্ধারণ করা যায়।
   7. cacheExtent deprecated; বর্তমান SDK-তে scrollCacheExtent ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - Sliver ও Box widget-এর পার্থক্য বোঝা।
   - CustomScrollView-এ sliver combine করা।
   - SliverToBoxAdapter-এর প্রয়োজনীয়তা বোঝা।
   - Lazy list ও grid layout-এর ধারণা শেখা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CUSTOMSCROLLVIEW
================================================================================

CustomScrollView({
  Key? key,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  ScrollController? controller,
  bool? primary,
  ScrollPhysics? physics,
  ScrollBehavior? scrollBehavior,
  bool shrinkWrap = false,
  Key? center,
  double anchor = 0.0,
  double? cacheExtent, // Deprecated after Flutter 3.41.0-0.0.pre
  ScrollCacheExtent? scrollCacheExtent,
  SliverPaintOrder paintOrder = SliverPaintOrder.firstIsTop,
  List<Widget> slivers = const <Widget>[],
  int? semanticChildCount,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  ScrollViewKeyboardDismissBehavior? keyboardDismissBehavior,
  String? restorationId,
  Clip clipBehavior = Clip.hardEdge,
  HitTestBehavior hitTestBehavior = HitTestBehavior.opaque,
})

📌 Important Parameters:

1. scrollDirection → Axis
   - Default Axis.vertical।
   - Vertical বা horizontal scrolling নির্ধারণ করে।

2. reverse → bool
   - Default false।
   - Scroll direction reverse করে।

3. controller → ScrollController?
   - Scroll position read, jump ও animate করতে ব্যবহৃত হয়।

4. primary → bool?
   - Default null।
   - PrimaryScrollController inherit করবে কি না নির্ধারণ করে।

5. physics → ScrollPhysics?
   - Scroll interaction behavior নির্ধারণ করে।

6. shrinkWrap → bool
   - Default false।
   - Content অনুযায়ী viewport-এর main-axis size নির্ধারণ করে কি না।

7. center → Key?
   - GrowthDirection.forward-এর প্রথম sliver নির্ধারণ করে।
   - Key অবশ্যই slivers list-এর একটি child-এর key হতে হবে।

8. anchor → double
   - Default 0.0।
   - Zero scroll offset viewport-এর relative position নির্ধারণ করে।

9. scrollCacheExtent → ScrollCacheExtent?
   - Viewport-এর আগে/পরে কতটা content cache/layout হবে তা নির্ধারণ করে।

10. paintOrder → SliverPaintOrder
    - Sliver-গুলোর paint stacking order নির্ধারণ করে।

11. slivers → List<Widget>
    - Default const empty list।
    - RenderSliver তৈরি করে এমন widget-এর list।

12. semanticChildCount → int?
    - Accessibility semantics-এর child count।

📌 Note:
   - cacheExtent deprecated; নতুন code-এ scrollCacheExtent ব্যবহার করো।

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

1. builder
   - Required NullableIndexedWidgetBuilder।
   - BuildContext ও index নিয়ে child তৈরি করে; out-of-range হলে null ফেরত দিতে পারে।

2. childCount
   - Default null।
   - মোট child count নির্ধারণ করে।

3. addAutomaticKeepAlives
   - Default true।
   - Child-এর জন্য automatic keep-alive wrapper যোগ করে।

4. addRepaintBoundaries
   - Default true।
   - Child-এর জন্য RepaintBoundary wrapper যোগ করে।

5. addSemanticIndexes
   - Default true।
   - Child-এর জন্য semantic index wrapper যোগ করে।

6. semanticIndexCallback
   - Type: SemanticIndexCallback।
   - Default: framework-এর built-in semantic index callback।
   - Child-এর semantic index নির্ধারণ করে; null return করলে child index পায় না।

7. semanticIndexOffset
   - Default 0।
   - Semantic index-এর starting offset নির্ধারণ করে।

8. findChildIndexCallback
   - Key থেকে reordered child-এর নতুন index খুঁজে দেয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. SliverAppBar
   - Scroll-aware expandable, pinned বা floating app bar।

2. SliverList
   - Lazy linear list layout।

3. SliverGrid
   - Lazy grid layout।

4. SliverToBoxAdapter
   - Normal box widget-কে sliver sequence-এ যুক্ত করে।

5. SliverPadding
   - Sliver-এর চারপাশে padding যোগ করে।

6. SliverFillRemaining
   - Viewport-এর remaining space fill করে।

7. SliverPersistentHeader
   - Custom pinned/floating header তৈরি করে।

8. SliverFixedExtentList
   - Fixed main-axis extent-এর list তৈরি করে।

9. SliverPrototypeExtentList
   - Prototype widget-এর extent দিয়ে list layout করে।

10. SliverChildListDelegate
    - Existing widget list থেকে child সরবরাহ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. SliverAppBar with SliverList

CustomScrollView(
  slivers: [
    const SliverAppBar(
      pinned: true,
      title: Text('Header'),
    ),
    SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => ListTile(title: Text('Item $index')),
        childCount: 30,
      ),
    ),
  ],
);

📌 B. Add a normal box widget

CustomScrollView(
  slivers: [
    SliverToBoxAdapter(
      child: Container(
        height: 120,
        color: Colors.teal,
        child: const Center(child: Text('Normal box content')),
      ),
    ),
  ],
);

📌 C. Combine SliverList and SliverGrid

CustomScrollView(
  slivers: [
    SliverList(
      delegate: SliverChildListDelegate(
        const [ListTile(title: Text('List section'))],
      ),
    ),
    SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      delegate: SliverChildBuilderDelegate(
        (context, index) => Card(child: Center(child: Text('$index'))),
        childCount: 8,
      ),
    ),
  ],
);

📌 D. Add padding to a sliver

SliverPadding(
  padding: const EdgeInsets.all(16),
  sliver: SliverList(
    delegate: SliverChildBuilderDelegate(
      (context, index) => ListTile(title: Text('Item $index')),
      childCount: 10,
    ),
  ),
);

📌 E. Fill remaining viewport

const SliverFillRemaining(
  hasScrollBody: false,
  child: Center(child: Text('Empty state')),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CustomScrollView
- ScrollView
- SliverAppBar
- FlexibleSpaceBar
- SliverList
- SliverGrid
- SliverToBoxAdapter
- SliverPadding
- SliverFillRemaining
- SliverPersistentHeader
- SliverFixedExtentList
- SliverPrototypeExtentList
- SliverChildBuilderDelegate
- SliverChildListDelegate
- ScrollController
- ScrollCacheExtent

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a CustomScrollView with SliverAppBar and SliverList.
2. Add a normal Container using SliverToBoxAdapter.
3. Combine SliverList and SliverGrid.
4. Add SliverPadding around a SliverList.
5. Compare pinned and floating SliverAppBar.
6. Use SliverFixedExtentList for equal-height items.
7. Use SliverFillRemaining for an empty state.
8. Build a page with header, grid and activity list.
9. Replace deprecated cacheExtent with scrollCacheExtent.
10. Explain why normal box widgets need SliverToBoxAdapter.

================================================================================
*/
