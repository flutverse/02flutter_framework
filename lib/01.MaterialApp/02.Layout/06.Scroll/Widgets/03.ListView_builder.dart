import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ListViewBuilderPracticeApp());

class ListViewBuilderPracticeApp extends StatelessWidget {
  const ListViewBuilderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ListView.builder Practice')),
        body: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: 100,
          itemExtent: 72,
          itemBuilder: (context, index) {
            return Card(
              child: ListTile(
                leading: CircleAvatar(child: Text('${index + 1}')),
                title: Text('Builder item ${index + 1}'),
                subtitle: const Text('Created when needed'),
              ),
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
2. ListView.builder একটি lazy scrollable list তৈরি করে।
3. itemCount: 100 মোট item সংখ্যা নির্ধারণ করে।
4. itemBuilder প্রয়োজন অনুযায়ী প্রতিটি item-এর widget তৈরি করে।
5. index হলো zero-based item index।
6. itemExtent: 72 প্রতিটি item-এর main-axis extent 72 logical pixels করে।
7. CircleAvatar ও ListTile প্রতিটি item-এর visual content তৈরি করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – LISTVIEW.BUILDER
================================================================================

📌 ListView.builder-এর কাজ:
   - ItemBuilder callback দিয়ে child on demand তৈরি করে।
   - Large, dynamic বা infinite list-এর জন্য উপযোগী।
   - Scroll viewport-এর visible ও cache area-র প্রয়োজন অনুযায়ী child তৈরি হয়।

📌 Widget type:
   - ListView.builder হলো ListView-এর named constructor।
   - ListView একটি StatelessWidget; scrolling state Scrollable/ScrollPosition
     দ্বারা পরিচালিত হয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. itemBuilder required।
   2. itemCount optional; নির্দিষ্ট করলে scroll extent estimate করা সহজ হয়।
   3. itemBuilder-এর index zero-based।
   4. NullableIndexedWidgetBuilder null ফেরত দিতে পারে; এতে list generation থেমে যায়,
      তবে maximum scroll extent estimate সঠিক নাও হতে পারে।
   5. findChildIndexCallback child reorder হলে existing child state সঠিক index-এ
      map করতে সাহায্য করে।
   6. itemExtent, prototypeItem ও itemExtentBuilder একসঙ্গে দেওয়া যাবে না।
   7. itemExtent/prototypeItem/itemExtentBuilder scroll layout optimization-এ সাহায্য করে।
   8. addAutomaticKeepAlives default true।
   9. addRepaintBoundaries default true।
   10. addSemanticIndexes default true।
   11. cacheExtent deprecated; scrollCacheExtent ব্যবহার করো।

📌 Performance:
   - Large list-এ ListView(children: ...) না দিয়ে ListView.builder ব্যবহার করো।
   - itemBuilder-এর মধ্যে expensive synchronous কাজ অকারণে করো না।
   - itemCount নির্দিষ্ট করো, যদি item সংখ্যা জানা থাকে।
   - Child reorder হতে পারে এবং state ধরে রাখতে হলে stable Key ও
     findChildIndexCallback বিবেচনা করো।

📌 শেখার লক্ষ্য:
   - Lazy child creation বোঝা।
   - itemBuilder ও itemCount ব্যবহার করা।
   - Child identity ও state preservation বোঝা।
   - Item extent optimization ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – LISTVIEW.BUILDER
================================================================================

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
  double? cacheExtent, // Deprecated after Flutter 3.41.0-0.0.pre
  ScrollCacheExtent? scrollCacheExtent,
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
   - List content-এর চারপাশে padding দেয়।

8. itemExtent → double?
   - Default null।
   - প্রতিটি child-এর fixed main-axis extent নির্ধারণ করে।

9. itemExtentBuilder → ItemExtentBuilder?
   - Default null।
   - index ও SliverLayoutDimensions অনুযায়ী child-এর main-axis extent নির্ধারণ করে।

10. prototypeItem → Widget?
    - Default null।
    - Prototype widget-এর main-axis extent সব child-এ প্রয়োগ করে।

11. itemBuilder → NullableIndexedWidgetBuilder
    - Required।
    - BuildContext ও index নিয়ে child Widget? ফেরত দেয়।

12. findChildIndexCallback → ChildIndexGetter?
    - Default null।
    - Key থেকে নতুন child index খুঁজে দেয়; child order বদলালে state mapping-এ সাহায্য করে।

13. itemCount → int?
    - Default null।
    - সর্বোচ্চ item count নির্ধারণ করে।

14. addAutomaticKeepAlives → bool
    - Default true।
    - Automatic keep-alive wrapper যোগ করে।

15. addRepaintBoundaries → bool
    - Default true।
    - Child-এর repaint boundary wrapper যোগ করে।

16. addSemanticIndexes → bool
    - Default true।
    - Child semantic index wrapper যোগ করে।

17. cacheExtent → double?
    - Deprecated after Flutter 3.41.0-0.0.pre।
    - scrollCacheExtent ব্যবহার করো।

18. scrollCacheExtent → ScrollCacheExtent?
    - Viewport-এর আগে/পরে content cache area নির্ধারণ করে।

19. semanticChildCount → int?
    - Accessibility semantics-এ child count নির্ধারণ করে।

20. dragStartBehavior → DragStartBehavior
    - Default DragStartBehavior.start।

21. keyboardDismissBehavior → ScrollViewKeyboardDismissBehavior?
    - Scroll করার সময় keyboard dismiss behavior নির্ধারণ করে।

22. restorationId → String?
    - Scroll position restoration-এর identifier।

23. clipBehavior → Clip
    - Default Clip.hardEdge।

24. hitTestBehavior → HitTestBehavior
    - Default HitTestBehavior.opaque।

================================================================================
🇧🇩 4.1 ITEMBUILDER – CALLBACK
================================================================================

NullableIndexedWidgetBuilder:

Widget? Function(BuildContext context, int index)

📌 Parameters:
   1. context
      - Current item-এর BuildContext।

   2. index
      - Current item-এর zero-based index।

📌 Return:
   - Widget?।
   - null ফেরত দিলে builder পরবর্তী index তৈরি করা বন্ধ করতে পারে।

================================================================================
🇧🇩 4.2 ITEMCOUNT AND FINDCHILDINDEXCALLBACK
================================================================================

1. itemCount
   - Known item count নির্ধারণ করে।
   - Scroll extent estimate উন্নত করে।
   - index valid range-এর মধ্যে রাখে।

2. findChildIndexCallback
   - Signature: int? Function(Key key)
   - Child key থেকে নতুন index ফেরত দেয়।
   - Data reorder হলে existing child state preserve করতে সাহায্য করে।
   - Stable Key ব্যবহার করা গুরুত্বপূর্ণ।

================================================================================
🇧🇩 4.3 ITEM EXTENT CONFIGURATION
================================================================================

1. itemExtent
   - সব child-এর main-axis extent একই fixed value।

2. prototypeItem
   - Prototype widget-এর main-axis extent সব child-এর জন্য ব্যবহার হয়।

3. itemExtentBuilder
   - Type: ItemExtentBuilder?
   - Signature: double? Function(int index, SliverLayoutDimensions dimensions)
   - Index ও বর্তমান viewport dimensions অনুযায়ী child extent নির্ধারণ করে।
   - Different item-এর extent ভিন্ন হতে পারে।
   - List-এর বাইরে index চাইলে null ফেরত দিতে হবে।

📌 একই সঙ্গে itemExtent, prototypeItem ও itemExtentBuilder-এর মধ্যে একটি মাত্র
   ব্যবহার করা যাবে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ListView
   - Explicit children list-এর scrollable linear layout।

2. ListView.separated
   - Items-এর মাঝে separator তৈরি করে।

3. ListView.custom
   - Custom SliverChildDelegate ব্যবহার করে।

4. SliverChildBuilderDelegate
   - Builder callback দিয়ে child on demand তৈরি করে।

5. ChildIndexGetter
   - Key থেকে child index lookup করে।

6. ScrollController
   - Scroll position control করে।

7. ScrollCacheExtent
   - Viewport-এর cache area নির্ধারণ করে।

8. AutomaticKeepAliveClientMixin
   - Child subtree-এর state keep-alive করতে signal দেয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Large list

ListView.builder(
  itemCount: 1000,
  itemBuilder: (context, index) {
    return ListTile(title: Text('Item $index'));
  },
);

📌 B. Infinite list pattern

ListView.builder(
  itemBuilder: (context, index) {
    return ListTile(title: Text('Item $index'));
  },
);

📌 C. Fixed item extent

ListView.builder(
  itemExtent: 64,
  itemCount: 100,
  itemBuilder: (context, index) {
    return ListTile(title: Text('Item $index'));
  },
);

📌 D. Prototype item

ListView.builder(
  prototypeItem: const ListTile(title: Text('Prototype item')),
  itemCount: 100,
  itemBuilder: (context, index) {
    return ListTile(title: Text('Item $index'));
  },
);

📌 E. Scroll cache extent

ListView.builder(
  scrollCacheExtent: const ScrollCacheExtent.viewport(1.0),
  itemCount: 100,
  itemBuilder: (context, index) {
    return ListTile(title: Text('Item $index'));
  },
);

📌 F. Preserve state when items reorder

ListView.builder(
  itemCount: items.length,
  findChildIndexCallback: (key) {
    final valueKey = key as ValueKey<String>;
    final index = items.indexWhere((item) => item.id == valueKey.value);
    return index == -1 ? null : index;
  },
  itemBuilder: (context, index) {
    final item = items[index];
    return ListTile(
      key: ValueKey(item.id),
      title: Text(item.title),
    );
  },
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ListView
- ListView.builder
- NullableIndexedWidgetBuilder
- ChildIndexGetter
- ItemExtentBuilder
- SliverChildBuilderDelegate
- ScrollController
- ScrollPosition
- ScrollCacheExtent
- AutomaticKeepAliveClientMixin
- ValueKey
- ListTile

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Build a list of 100 items using ListView.builder.
2. Compare builder with ListView(children: ...).
3. Use itemCount and observe maximum scroll extent.
4. Create an unbounded list by omitting itemCount.
5. Use itemExtent and compare scroll performance.
6. Use prototypeItem for equal-height items.
7. Use itemExtentBuilder for variable-height items.
8. Add stable ValueKey to each child.
9. Reorder data and use findChildIndexCallback to preserve state.
10. Replace deprecated cacheExtent with scrollCacheExtent.

================================================================================
*/
