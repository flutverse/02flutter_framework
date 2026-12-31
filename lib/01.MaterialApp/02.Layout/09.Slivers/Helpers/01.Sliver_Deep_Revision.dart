import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SliverRevisionApp());

class SliverRevisionApp extends StatelessWidget {
  const SliverRevisionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 180,
              pinned: true,
              floating: true,
              flexibleSpace: FlexibleSpaceBar(
                title: const Text('Sliver Revision'),
                background: Container(
                  color: Colors.teal,
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.layers,
                    size: 80,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('SliverToBoxAdapter — normal box widget as sliver'),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => ListTile(
                    title: Text('SliverList item $index'),
                  ),
                  childCount: 5,
                ),
              ),
            ),
            SliverGrid(
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => Container(
                  color: Colors.teal.shade100,
                  alignment: Alignment.center,
                  child: Text('Grid $index'),
                ),
                childCount: 6,
              ),
            ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: Container(
                padding: const EdgeInsets.all(16),
                color: Colors.teal.shade100,
                alignment: Alignment.center,
                child: const Text('SliverFillRemaining — fills remaining space'),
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
🇧🇩 2. SLIVER SYSTEM – OVERVIEW
================================================================================

📌 Sliver কী?
   - Sliver হলো scrollable viewport-এর সঙ্গে কাজ করা একটি scrolling layout component।
   - CustomScrollView-এর slivers list-এ একাধিক sliver একসঙ্গে ব্যবহার করা যায়।
   - Header, list, grid, padding ও remaining viewport space একই scroll experience-এ
     সাজানো যায়।

📌 Sliver বনাম Box Widget:
   - Container, Text, Row, Column সাধারণ box widgets।
   - SliverAppBar, SliverList, SliverGrid sliver widgets।
   - Box widget সরাসরি CustomScrollView.slivers-এ দেওয়া যায় না।
   - Box widget-কে SliverToBoxAdapter দিয়ে wrap করতে হয়।

📌 Main sliver groups:

1. Header:
   - SliverAppBar
   - SliverPersistentHeader

2. List:
   - SliverList
   - SliverFixedExtentList
   - SliverPrototypeExtentList

3. Grid:
   - SliverGrid

4. Adapter / spacing:
   - SliverToBoxAdapter
   - SliverPadding

5. Fill:
   - SliverFillRemaining
   - SliverFillViewport

📌 শেখার লক্ষ্য:
   - Sliver protocol ও viewport-এর সম্পর্ক বোঝা।
   - Box widget-কে sliver sequence-এ যুক্ত করা।
   - একই CustomScrollView-এ বিভিন্ন sliver combine করা।
   - Large scrollable content efficientভাবে তৈরি করা।

================================================================================
🇧🇩 3. CUSTOMSCROLLVIEW – IMPORTANT CONFIGURATION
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

📌 Key properties:
   - slivers: RenderSliver তৈরি করে এমন widgets-এর list।
   - scrollDirection: vertical বা horizontal scroll।
   - controller: scroll position control করে।
   - shrinkWrap: content অনুযায়ী viewport size নির্ধারণ করে।
   - center: growth direction-এর center sliver key।
   - anchor: zero scroll offset viewport-এর relative position।
   - paintOrder: sliver-এর paint stacking order।
   - scrollCacheExtent: viewport-এর আগে/পরে content cache area।
   - cacheExtent deprecated; নতুন code-এ scrollCacheExtent ব্যবহার করো।

================================================================================
🇧🇩 4. SLIVER WIDGETS – QUICK API REFERENCE
================================================================================

📌 A. SliverList

SliverList({
  Key? key,
  required SliverChildDelegate delegate,
})

   - Variable extent child-সহ lazy linear list তৈরি করে।

📌 B. SliverFixedExtentList

SliverFixedExtentList({
  Key? key,
  required double itemExtent,
  required SliverChildDelegate delegate,
})

   - প্রতিটি child-এর main-axis extent একই fixed value করে।

📌 C. SliverPrototypeExtentList

SliverPrototypeExtentList({
  Key? key,
  required Widget prototypeItem,
  required SliverChildDelegate delegate,
})

   - Prototype widget-এর main-axis extent সব child-এর জন্য ব্যবহার করে।

📌 D. SliverGrid

SliverGrid({
  Key? key,
  required SliverGridDelegate gridDelegate,
  required SliverChildDelegate delegate,
})

   - Grid layout তৈরি করে; geometry ও child creation আলাদা delegate দিয়ে নিয়ন্ত্রণ হয়।

📌 E. SliverPadding

SliverPadding({
  Key? key,
  required EdgeInsetsGeometry padding,
  required Widget sliver,
})

   - একটি sliver-এর চারপাশে padding যোগ করে।

📌 F. SliverToBoxAdapter

SliverToBoxAdapter({
  Key? key,
  Widget? child,
})

   - একটি box widget-কে sliver sequence-এ যুক্ত করে।

📌 G. SliverFillRemaining

SliverFillRemaining({
  Key? key,
  Widget? child,
  bool hasScrollBody = true,
  bool fillOverscroll = false,
})

   - Viewport-এর remaining space fill করে।
   - hasScrollBody true হলে child scrollable content হতে পারে।
   - hasScrollBody false হলে non-scrollable child remaining space fill করে।

📌 H. SliverFillViewport

SliverFillViewport({
  Key? key,
  required SliverChildDelegate delegate,
  double viewportFraction = 1.0,
  bool padEnds = true,
})

   - প্রতিটি child viewport-এর নির্দিষ্ট fraction fill করে।

📌 I. SliverPersistentHeader

SliverPersistentHeader({
  Key? key,
  required SliverPersistentHeaderDelegate delegate,
  bool pinned = false,
  bool floating = false,
})

   - Scroll অনুযায়ী shrink/expand হওয়া persistent header তৈরি করে।

================================================================================
🇧🇩 5. SLIVER DELEGATES AND RELATED CLASSES
================================================================================

1. SliverChildBuilderDelegate
   - Builder callback দিয়ে child on demand তৈরি করে।
   - Large/dynamic list ও grid-এর জন্য উপযোগী।

2. SliverChildListDelegate
   - Existing Widget list থেকে child সরবরাহ করে।

3. SliverGridDelegateWithFixedCrossAxisCount
   - Fixed cross-axis count দিয়ে grid layout করে।

4. SliverGridDelegateWithMaxCrossAxisExtent
   - Maximum cross-axis extent দিয়ে responsive grid layout করে।

5. SliverPersistentHeaderDelegate
   - Custom persistent header-এর minExtent, maxExtent ও build behavior নির্ধারণ করে।

6. SliverAppBar / FlexibleSpaceBar
   - Collapsing, pinned ও floating header তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / PERFORMANCE PATTERNS
================================================================================

📌 A. Lazy child creation
   - Large list/grid-এর জন্য SliverChildBuilderDelegate ব্যবহার করো।

📌 B. Fixed/prototype extent
   - সব child-এর extent জানা থাকলে SliverFixedExtentList ব্যবহার করো।
   - Prototype widget দিয়ে extent নির্ধারণ করতে SliverPrototypeExtentList ব্যবহার করো।

📌 C. Mixed sliver content
   - SliverAppBar + SliverToBoxAdapter + SliverList + SliverGrid এক viewport-এ
     combine করা যায়।

📌 D. Remaining space
   - Footer বা empty state viewport-এর remaining space fill করতে
     SliverFillRemaining(hasScrollBody: false) ব্যবহার করো।

📌 E. Persistent header
   - Custom sticky/collapsible section header-এর জন্য
     SliverPersistentHeaderDelegate subclass করো।

📌 F. Avoid unnecessary nesting
   - CustomScrollView-এর মধ্যে আলাদা vertical ListView/GridView nest না করে
     SliverList/SliverGrid ব্যবহার করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CustomScrollView
- ScrollView
- SliverAppBar
- FlexibleSpaceBar
- SliverList
- SliverFixedExtentList
- SliverPrototypeExtentList
- SliverGrid
- SliverGridDelegate
- SliverPadding
- SliverToBoxAdapter
- SliverFillRemaining
- SliverFillViewport
- SliverPersistentHeader
- SliverPersistentHeaderDelegate
- SliverChildBuilderDelegate
- SliverChildListDelegate
- ScrollCacheExtent

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the complete example and observe all slivers in one scroll view.
2. Add a SliverAppBar with pinned and floating behavior.
3. Add normal Text/Container content using SliverToBoxAdapter.
4. Add SliverList and SliverGrid below the header.
5. Wrap a list in SliverPadding.
6. Compare SliverList and SliverFixedExtentList.
7. Compare SliverFixedExtentList and SliverPrototypeExtentList.
8. Use SliverFillRemaining for an empty-state page.
9. Create a custom SliverPersistentHeaderDelegate.
10. Build a profile page using a collapsing header, grid and activity list.

================================================================================
*/
