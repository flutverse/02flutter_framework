import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ListViewPracticeApp());

class ListViewPracticeApp extends StatelessWidget {
  const ListViewPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ListView Practice')),
        body: ListView(
          scrollDirection: Axis.vertical,
          padding: const EdgeInsets.all(12),
          itemExtent: 72,
          children: List.generate(
            30,
            (index) => Card(
              child: ListTile(
                leading: CircleAvatar(child: Text('${index + 1}')),
                title: Text('List item ${index + 1}'),
                subtitle: const Text('ListView explicit children example'),
              ),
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
2. ListView পুরো Scaffold body-তে scrollable linear list তৈরি করে।
3. scrollDirection: Axis.vertical vertical scrolling নির্ধারণ করে।
4. padding: EdgeInsets.all(12) list-এর চারপাশে spacing দেয়।
5. itemExtent: 72 প্রতিটি list child-এর main-axis extent 72 logical pixels করে।
6. List.generate 30টি Card তৈরি করে।
7. প্রতিটি Card-এর মধ্যে ListTile, CircleAvatar, title ও subtitle রয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – LISTVIEW
================================================================================

📌 ListView-এর কাজ:
   - একাধিক child-কে linear sequence-এ সাজিয়ে scrollable list তৈরি করে।
   - Vertical direction-এ children উপর থেকে নিচে; horizontal direction-এ পাশাপাশি সাজে।
   - ListView একটি StatelessWidget এবং ScrollView/BoxScrollView-এর subclass।

📌 Constructors:
   1. ListView(children: ...)
      - আগে থেকে তৈরি ছোট list-এর জন্য।
   2. ListView.builder(...)
      - Large বা dynamic list-এর জন্য lazy child creation।
   3. ListView.separated(...)
      - Items-এর মাঝে separator তৈরি করে।
   4. ListView.custom(...)
      - Custom SliverChildDelegate ব্যবহার করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. scrollDirection default Axis.vertical।
   2. reverse default false।
   3. shrinkWrap default false।
   4. padding default null; null হলে MediaQuery padding automatically apply হতে পারে।
   5. itemExtent, prototypeItem ও itemExtentBuilder একসঙ্গে দেওয়া যাবে না।
   6. itemExtent fixed main-axis extent নির্ধারণ করে।
   7. prototypeItem prototype widget-এর extent সব item-এ প্রয়োগ করে।
   8. itemExtentBuilder index অনুযায়ী main-axis extent নির্ধারণ করে।
   9. ListView নিজে stateful নয়; scroll position ScrollController/Scrollable পরিচালনা করে।
   10. ListView নিজে data model বা item state সংরক্ষণের ব্যবস্থা নয়; প্রয়োজনে
       AutomaticKeepAliveClientMixin ব্যবহার করা যায়।

📌 Performance:
   - ছোট, fixed child list-এর জন্য ListView(children: ...) ব্যবহার করা যায়।
   - বড় বা dynamic list-এর জন্য ListView.builder বেশি efficient; visible area-এর
     প্রয়োজন অনুযায়ী child তৈরি করে।
   - itemExtent/prototypeItem/itemExtentBuilder দিলে scroll machinery child extent
     আগে থেকে জানতে পারে, ফলে scrolling performance উন্নত হতে পারে।
   - shrinkWrap true layout cost বাড়াতে পারে।

📌 শেখার লক্ষ্য:
   - ListView-এর চারটি constructor বোঝা।
   - Lazy child creation ও explicit children-এর পার্থক্য বোঝা।
   - Item extent control করা।
   - ScrollController ও scroll physics ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – LISTVIEW
================================================================================

ListView({
  Key? key,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  ScrollController? controller,
  bool? primary,
  ScrollPhysics? physics,
  bool shrinkWrap = false,
  EdgeInsetsGeometry? padding,
  double? itemExtent,
  ItemExtentBuilder? itemExtentBuilder,
  Widget? prototypeItem,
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
   - Horizontal বা vertical scroll direction নির্ধারণ করে।

2. reverse → bool
   - Default false।
   - Scroll direction reverse করে।

3. controller → ScrollController?
   - Scroll position read, jump ও animate করতে ব্যবহৃত হয়।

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
   - List content-এর চারপাশে padding।
   - Null হলে MediaQuery padding automatically apply হতে পারে।

8. itemExtent → double?
   - Default null।
   - প্রতিটি child-এর fixed main-axis extent নির্ধারণ করে।

9. itemExtentBuilder → ItemExtentBuilder?
   - Default null।
   - Index অনুযায়ী child-এর main-axis extent নির্ধারণ করে।

10. prototypeItem → Widget?
    - Default null।
    - Prototype widget-এর main-axis extent সব child-এর জন্য ব্যবহার করে।

11. addAutomaticKeepAlives → bool
    - Default true।
    - Child delegate automatic keep-alive wrapper যোগ করবে কি না।

12. addRepaintBoundaries → bool
    - Default true।
    - Child-দের আলাদা repaint boundary দিয়ে wrap করবে কি না।

13. addSemanticIndexes → bool
    - Default true।
    - Child semantic indexing wrapper যোগ করবে কি না।

14. cacheExtent → double?
    - Deprecated after Flutter 3.41.0-0.0.pre।
    - নতুন code-এ scrollCacheExtent ব্যবহার করো।

15. scrollCacheExtent → ScrollCacheExtent?
    - Viewport-এর আগে/পরে কতটা content cache/layout হবে তা নির্ধারণ করে।

16. children → List<Widget>
    - Default empty list।
    - Explicit child widgets-এর list।

17. semanticChildCount → int?
    - Accessibility semantics-এ child count নির্ধারণ করে।

18. dragStartBehavior → DragStartBehavior
    - Default DragStartBehavior.start।
    - Drag gesture শুরু হওয়ার behavior নির্ধারণ করে।

19. keyboardDismissBehavior → ScrollViewKeyboardDismissBehavior?
    - Scroll করার সময় keyboard dismiss behavior নির্ধারণ করে।

20. restorationId → String?
    - Scroll position restoration-এর identifier।

21. clipBehavior → Clip
    - Default Clip.hardEdge।
    - Scroll viewport clipping behavior নির্ধারণ করে।

22. hitTestBehavior → HitTestBehavior
    - Default HitTestBehavior.opaque।
    - Scrollable gesture detector-এর hit-test behavior নির্ধারণ করে।

================================================================================
🇧🇩 4.1 LISTVIEW NAMED CONSTRUCTORS
================================================================================

📌 A. ListView.builder

ListView.builder({
  Key? key,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  ScrollController? controller,
  bool? primary,
  ScrollPhysics? physics,
  bool shrinkWrap = false,
  EdgeInsetsGeometry? padding,
  double? itemExtent,
  ItemExtentBuilder? itemExtentBuilder,
  Widget? prototypeItem,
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

   - itemBuilder দিয়ে child on demand তৈরি করে।
   - Large বা infinite list-এর জন্য উপযোগী।
   - itemCount দিলে maximum scroll extent estimate করা সহজ হয়।

📌 B. ListView.separated

ListView.separated({
  Key? key,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  ScrollController? controller,
  bool? primary,
  ScrollPhysics? physics,
  bool shrinkWrap = false,
  EdgeInsetsGeometry? padding,
  ItemExtentBuilder? itemExtentBuilder,
  required NullableIndexedWidgetBuilder itemBuilder,
  ChildIndexGetter? findChildIndexCallback,
  ChildIndexGetter? findItemIndexCallback,
  required IndexedWidgetBuilder separatorBuilder,
  required int itemCount,
  bool addAutomaticKeepAlives = true,
  bool addRepaintBoundaries = true,
  bool addSemanticIndexes = true,
  double? cacheExtent,
  ScrollCacheExtent? scrollCacheExtent,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  ScrollViewKeyboardDismissBehavior? keyboardDismissBehavior,
  String? restorationId,
  Clip clipBehavior = Clip.hardEdge,
  HitTestBehavior hitTestBehavior = HitTestBehavior.opaque,
})

   - itemBuilder দিয়ে item এবং separatorBuilder দিয়ে separator তৈরি করে।
   - findChildIndexCallback deprecated; নতুন code-এ findItemIndexCallback ব্যবহার করো।
   - findChildIndexCallback interleaved child index (separator-সহ) ফেরত দেয়;
     findItemIndexCallback শুধু item index ফেরত দেয়।

📌 C. ListView.custom

ListView.custom({
  Key? key,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  ScrollController? controller,
  bool? primary,
  ScrollPhysics? physics,
  bool shrinkWrap = false,
  EdgeInsetsGeometry? padding,
  double? itemExtent,
  Widget? prototypeItem,
  ItemExtentBuilder? itemExtentBuilder,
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

   - Custom SliverChildDelegate ব্যবহার করে child model নিয়ন্ত্রণ করে।

================================================================================
🇧🇩 4.2 ITEM EXTENT – RELATED CONFIGURATION
================================================================================

📌 ItemExtentBuilder typedef:

typedef ItemExtentBuilder = double? Function(
  int index,
  SliverLayoutDimensions dimensions,
);

   - index: child-এর zero-based index।
   - dimensions: বর্তমান sliver layout-এর dimensions; যেমন viewportMainAxisExtent
     ও crossAxisExtent।
   - Child count-এর বাইরে index এলে null ফেরত দিতে হয়।

1. itemExtent
   - সব child-এর main-axis extent একই fixed value করে।

2. prototypeItem
   - একটি prototype widget layout করে তার main-axis extent সব child-এ প্রয়োগ করে।

3. itemExtentBuilder
   - Index অনুযায়ী child-এর main-axis extent ফেরত দেয়।
   - Child extent ভিন্ন হতে পারে।
   - List-এর বাইরে index চাইলে null ফেরত দিতে হবে।

📌 একই ListView-তে itemExtent, prototypeItem ও itemExtentBuilder-এর মধ্যে
   সর্বোচ্চ একটি ব্যবহার করা যাবে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ScrollController
   - Scroll position read, jump ও animate করে।

2. ScrollPosition
   - Current scroll offset ও metrics ধারণ করে।

3. ScrollPhysics
   - Scroll interaction behavior নির্ধারণ করে।

4. SliverChildDelegate
   - ListView-এর child creation model নির্ধারণ করে।

5. SliverChildListDelegate
   - Explicit children list থেকে child সরবরাহ করে।

6. SliverChildBuilderDelegate
   - Builder callback দিয়ে child on demand তৈরি করে।

7. CustomScrollView
   - SliverList, SliverGrid ও অন্যান্য sliver combine করে।

8. ListTile
   - Common list item UI তৈরি করে।

9. ReorderableListView
   - Reorderable linear list তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. ListView.builder for large data

ListView.builder(
  itemCount: 100,
  itemBuilder: (context, index) {
    return ListTile(title: Text('Item $index'));
  },
);

📌 B. ListView.separated

ListView.separated(
  itemCount: 20,
  itemBuilder: (context, index) {
    return ListTile(title: Text('Item $index'));
  },
  separatorBuilder: (context, index) => const Divider(),
);

📌 C. Fixed item extent

ListView.builder(
  itemExtent: 72,
  itemCount: 30,
  itemBuilder: (context, index) {
    return ListTile(title: Text('Item $index'));
  },
);

📌 D. Prototype item extent

ListView.builder(
  prototypeItem: const ListTile(title: Text('Prototype item')),
  itemCount: 30,
  itemBuilder: (context, index) {
    return ListTile(title: Text('Item $index'));
  },
);

📌 E. Horizontal ListView

SizedBox(
  height: 100,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: 20,
    itemBuilder: (context, index) {
      return SizedBox(
        width: 120,
        child: Card(child: Center(child: Text('Item $index'))),
      );
    },
  ),
);

📌 F. ScrollController

final controller = ScrollController();

ListView.builder(
  controller: controller,
  itemCount: 50,
  itemBuilder: (context, index) => ListTile(title: Text('Item $index')),
);

// Dispose controller from the owning State:
// @override
// void dispose() {
//   controller.dispose();
//   super.dispose();
// }

📌 G. New scroll cache extent

ListView.builder(
  scrollCacheExtent: const ScrollCacheExtent.viewport(1.0),
  itemCount: 50,
  itemBuilder: (context, index) => ListTile(title: Text('Item $index')),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ListView
- ListView.builder
- ListView.separated
- ListView.custom
- ScrollController
- ScrollPosition
- ScrollPhysics
- SliverChildDelegate
- SliverChildListDelegate
- SliverChildBuilderDelegate
- ScrollCacheExtent
- ListTile
- CustomScrollView
- SliverList
- ReorderableListView

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a ListView with 10 explicit children.
2. Rebuild the same list using ListView.builder.
3. Compare ListView.builder and ListView.separated.
4. Use itemExtent and observe fixed item height.
5. Use prototypeItem and compare the result.
6. Use itemExtentBuilder for different item heights.
7. Change scrollDirection to horizontal.
8. Add a ScrollController and animate to the top.
9. Replace deprecated cacheExtent with scrollCacheExtent.
10. Compare ListView with SingleChildScrollView and CustomScrollView.

================================================================================
*/
