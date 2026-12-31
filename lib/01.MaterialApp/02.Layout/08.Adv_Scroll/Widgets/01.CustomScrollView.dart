import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const CustomScrollViewPracticeApp());

class CustomScrollViewPracticeApp extends StatelessWidget {
  const CustomScrollViewPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: CustomScrollView(
          slivers: [
            const SliverAppBar(
              pinned: true,
              expandedHeight: 180,
              flexibleSpace: FlexibleSpaceBar(
                title: Text('CustomScrollView'),
                background: ColoredBox(color: Colors.teal),
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'A single scroll view can combine different sliver layouts.',
                ),
              ),
            ),
            SliverGrid(
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return Card(
                    color: Colors.teal.shade100,
                    child: Center(child: Text('Grid $index')),
                  );
                },
                childCount: 6,
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return ListTile(title: Text('List item $index'));
                },
                childCount: 12,
              ),
            ),
            const SliverToBoxAdapter(
              child: SizedBox(
                height: 100,
                child: Center(child: Text('Footer')),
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

1. CustomScrollView একটিমাত্র scrollable viewport তৈরি করে।
2. SliverAppBar scroll-এর সঙ্গে collapse হয় এবং pinned: true থাকায় top-এ থাকে।
3. SliverToBoxAdapter সাধারণ box widget-কে sliver sequence-এ যুক্ত করে।
4. SliverGrid grid layout তৈরি করে; gridDelegate দুইটি column নির্ধারণ করে।
5. SliverList builder delegate দিয়ে list item on demand তৈরি করে।
6. শেষ SliverToBoxAdapter footer content যোগ করে।
7. সব sliver একই CustomScrollView-এর scroll position share করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – CUSTOMSCROLLVIEW
================================================================================

📌 CustomScrollView-এর কাজ:
   - একাধিক sliver-কে একটি scrollable viewport-এ combine করে।
   - SliverAppBar, SliverList, SliverGrid ও SliverToBoxAdapter একসঙ্গে ব্যবহার করা যায়।
   - Collapsing header, mixed list/grid, pinned section header ও complex scrolling
     layout তৈরি করতে উপযোগী।

📌 Widget type:
   - CustomScrollView একটি StatelessWidget এবং ScrollView-এর subclass।
   - এটি slivers: List<Widget> গ্রহণ করে।
   - slivers list-এর প্রতিটি child-কে RenderSliver তৈরি করতে হবে।

📌 Box widget ও Sliver:
   - Container, Text, Row, Column হলো box widgets; সরাসরি slivers list-এ দেওয়া যাবে না।
   - Box widget-কে SliverToBoxAdapter দিয়ে wrap করতে হয়।
   - SliverList ও SliverGrid lazy child creation করতে পারে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. scrollDirection default Axis.vertical।
   2. reverse default false।
   3. controller default null।
   4. primary default null; vertical scroll view-এ controller না থাকলে
      PrimaryScrollController inherit করতে পারে।
   5. physics default null।
   6. shrinkWrap default false।
   7. center default null।
   8. anchor default 0.0; value 0.0 থেকে 1.0-এর মধ্যে হতে হবে।
   9. cacheExtent deprecated; scrollCacheExtent ব্যবহার করো।
   10. paintOrder default SliverPaintOrder.firstIsTop।
   11. slivers default empty list।
   12. clipBehavior default Clip.hardEdge।
   13. hitTestBehavior default HitTestBehavior.opaque।

📌 center ও anchor:
   - center একটি sliver-এর Key; সেটি slivers list-এর কোনো child-এর key হতে হবে।
   - anchor zero scroll offset viewport-এর কোন relative position-এ থাকবে তা নির্ধারণ করে।
   - center ব্যবহার করে center-এর আগে ও পরে sliver-গুলো বিপরীত growth direction-এ
     grow করতে পারে।

📌 শেখার লক্ষ্য:
   - Box widget ও sliver-এর পার্থক্য বোঝা।
   - একই viewport-এ list, grid ও header combine করা।
   - SliverAppBar collapse/pin behavior বোঝা।
   - center, anchor ও paintOrder ব্যবহার করা।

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

📌 Constructor Parameters:

1. scrollDirection → Axis
   - Default Axis.vertical।
   - Scroll axis নির্ধারণ করে।

2. reverse → bool
   - Default false।
   - Scroll direction reverse করে।

3. controller → ScrollController?
   - Scroll position read, jump ও animate করে।

4. primary → bool?
   - Default null।
   - PrimaryScrollController inherit করবে কি না নির্ধারণ করে।
   - primary true হলে explicit controller দেওয়া যাবে না।

5. physics → ScrollPhysics?
   - Default null।
   - Scroll interaction behavior নির্ধারণ করে।

6. scrollBehavior → ScrollBehavior?
   - Default null।
   - এই scroll view-এর ScrollBehavior override করে।

7. shrinkWrap → bool
   - Default false।
   - Scroll view-এর main-axis size content অনুযায়ী নির্ধারণ করে কি না।
   - true হলে center null হতে হবে।

8. center → Key?
   - Default null।
   - GrowthDirection.forward-এর প্রথম sliver নির্ধারণ করে।
   - Key অবশ্যই slivers list-এর একটি sliver child-এর key হতে হবে।

9. anchor → double
   - Default 0.0।
   - Zero scroll offset viewport-এর কোন relative position-এ থাকবে তা নির্ধারণ করে।
   - Range: 0.0 থেকে 1.0।

10. cacheExtent → double?
    - Deprecated after Flutter 3.41.0-0.0.pre।
    - scrollCacheExtent ব্যবহার করো।

11. scrollCacheExtent → ScrollCacheExtent?
    - Viewport-এর আগে/পরে কতটা sliver content cache/layout হবে তা নির্ধারণ করে।

12. paintOrder → SliverPaintOrder
    - Default SliverPaintOrder.firstIsTop।
    - Sliver-গুলো কোন paint order-এ render হবে তা নির্ধারণ করে।

13. slivers → List<Widget>
    - Default const empty list।
    - RenderSliver তৈরি করে এমন sliver widgets-এর list।

14. semanticChildCount → int?
    - Accessibility semantics-এ child count নির্ধারণ করে।

15. dragStartBehavior → DragStartBehavior
    - Default DragStartBehavior.start।

16. keyboardDismissBehavior → ScrollViewKeyboardDismissBehavior?
    - Scroll করার সময় keyboard dismiss behavior নির্ধারণ করে।

17. restorationId → String?
    - Scroll position restoration identifier।

18. clipBehavior → Clip
    - Default Clip.hardEdge।

19. hitTestBehavior → HitTestBehavior
    - Default HitTestBehavior.opaque।

================================================================================
🇧🇩 4.1 SLIVERPAINTORDER – ENUM VALUES
================================================================================

1. SliverPaintOrder.firstIsTop
   - Sliver list-এর প্রথম child top-most paint order-এ থাকে।
   - Default value।

2. SliverPaintOrder.lastIsTop
   - Sliver list-এর শেষ child top-most paint order-এ থাকে।

================================================================================
🇧🇩 4.2 IMPORTANT SLIVER CONSTRUCTORS
================================================================================

📌 A. SliverList

SliverList({
  Key? key,
  required SliverChildDelegate delegate,
})

   - Linear list sliver তৈরি করে।
   - Builder বা list delegate ব্যবহার করা যায়।

📌 B. SliverGrid

SliverGrid({
  Key? key,
  required SliverGridDelegate gridDelegate,
  required SliverChildDelegate delegate,
})

   - Grid sliver তৈরি করে।
   - Grid geometry ও child creation আলাদা delegate দিয়ে নির্ধারিত হয়।

📌 C. SliverToBoxAdapter

SliverToBoxAdapter({
  Key? key,
  Widget? child,
})

   - একটি box widget-কে sliver sequence-এ যুক্ত করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. SliverAppBar
   - Expandable, floating বা pinned app bar তৈরি করে।

2. SliverList
   - Lazy linear list sliver তৈরি করে।

3. SliverGrid
   - Lazy grid sliver তৈরি করে।

4. SliverToBoxAdapter
   - একটি box widget-কে sliver-এ convert করে।

5. SliverPadding
   - Sliver-এর চারপাশে padding যোগ করে।

6. SliverFillRemaining
   - Viewport-এর remaining area fill করে।

7. SliverPersistentHeader
   - Pinned/floating section header তৈরি করে।

8. SliverChildBuilderDelegate
   - Builder callback দিয়ে sliver child on demand তৈরি করে।

9. ScrollController
   - Scroll position control করে।

10. NestedScrollView
    - Coordinated nested scrollable layout তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. SliverAppBar + SliverList

CustomScrollView(
  slivers: [
    const SliverAppBar(
      pinned: true,
      title: Text('Pinned title'),
    ),
    SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => ListTile(title: Text('Item $index')),
        childCount: 30,
      ),
    ),
  ],
);

📌 B. SliverAppBar + SliverGrid

CustomScrollView(
  slivers: [
    const SliverAppBar(
      expandedHeight: 160,
      flexibleSpace: FlexibleSpaceBar(title: Text('Gallery')),
    ),
    SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      delegate: SliverChildBuilderDelegate(
        (context, index) => Card(child: Center(child: Text('$index'))),
        childCount: 20,
      ),
    ),
  ],
);

📌 C. Box widget inside slivers

CustomScrollView(
  slivers: [
    SliverToBoxAdapter(
      child: Container(
        height: 100,
        color: Colors.teal,
        child: const Center(child: Text('Box content')),
      ),
    ),
  ],
);

📌 D. Fill remaining viewport

CustomScrollView(
  slivers: [
    SliverList(
      delegate: SliverChildListDelegate(
        const [ListTile(title: Text('One'))],
      ),
    ),
    const SliverFillRemaining(
      hasScrollBody: false,
      child: Center(child: Text('Remaining area')),
    ),
  ],
);

📌 E. Sliver padding

CustomScrollView(
  slivers: [
    SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: SliverList(
        delegate: SliverChildListDelegate(
          const [
            ListTile(title: Text('One')),
            ListTile(title: Text('Two')),
          ],
        ),
      ),
    ),
  ],
);

📌 F. Use center and anchor
   - একটি sliver-এ GlobalKey/ValueKey দাও।
   - সেই key CustomScrollView.center-এ দাও।
   - anchor পরিবর্তন করে zero scroll offset-এর অবস্থান পরীক্ষা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CustomScrollView
- ScrollView
- SliverAppBar
- SliverList
- SliverGrid
- SliverToBoxAdapter
- SliverPadding
- SliverFillRemaining
- SliverPersistentHeader
- SliverChildDelegate
- SliverChildBuilderDelegate
- SliverGridDelegate
- SliverPaintOrder
- ScrollCacheExtent
- ScrollController
- NestedScrollView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a CustomScrollView with SliverAppBar and SliverList.
2. Add a SliverGrid below the list.
3. Add a normal Container using SliverToBoxAdapter.
4. Pin the SliverAppBar.
5. Create a SliverFillRemaining footer.
6. Add SliverPadding around a SliverList.
7. Change paintOrder and observe overlapping slivers.
8. Use center and anchor to create a two-direction growth layout.
9. Replace deprecated cacheExtent with scrollCacheExtent.
10. Build a profile page with a collapsing header, grid and activity list.

================================================================================
*/
