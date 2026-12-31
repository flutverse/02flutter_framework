import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const GridViewCustomPracticeApp());

class GridViewCustomPracticeApp extends StatelessWidget {
  const GridViewCustomPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('GridView.custom Practice')),
        body: GridView.custom(
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
          ),
          childrenDelegate: SliverChildBuilderDelegate(
            (context, index) {
              return Card(
                color: Colors.teal.shade100,
                child: Center(child: Text('Grid item $index')),
              );
            },
            childCount: 30,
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
2. GridView.custom scrollable grid layout তৈরি করে।
3. gridDelegate tile geometry নির্ধারণ করে; এখানে দুইটি column।
4. childrenDelegate child creation strategy নির্ধারণ করে।
5. SliverChildBuilderDelegate callback দিয়ে child on demand তৈরি করে।
6. childCount: 30 মোট grid item সংখ্যা নির্ধারণ করে।
7. padding grid content-এর চারপাশে spacing দেয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – GRIDVIEW.CUSTOM
================================================================================

📌 GridView.custom-এর কাজ:
   - Custom SliverChildDelegate ও SliverGridDelegate ব্যবহার করে grid তৈরি করে।
   - Child creation এবং grid tile layout আলাদাভাবে configure করা যায়।
   - Advanced grid child lifecycle, semantics ও keep-alive behavior নিয়ন্ত্রণ করা যায়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. gridDelegate required।
   2. childrenDelegate required।
   3. SliverChildBuilderDelegate lazy child creation করে।
   4. SliverChildListDelegate existing children list ব্যবহার করে।
   5. addAutomaticKeepAlives, addRepaintBoundaries ও addSemanticIndexes delegate-এ
      configure করা হয়।
   6. GridView.custom নিজে itemBuilder বা children parameter নেয় না।
   7. shrinkWrap default false।
   8. cacheExtent deprecated; scrollCacheExtent ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - GridView.custom-এর দুই delegate-এর দায়িত্ব বোঝা।
   - Builder ও list delegate ব্যবহার করা।
   - Child keep-alive, repaint boundary ও semantic index configure করা।
   - Custom grid layout ও child creation strategy তৈরি করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – GRIDVIEW.CUSTOM
================================================================================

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

8. gridDelegate → SliverGridDelegate
   - Required।
   - Grid tile geometry নির্ধারণ করে।

9. childrenDelegate → SliverChildDelegate
   - Required।
   - Grid child creation, keep-alive, repaint boundary ও semantic behavior নিয়ন্ত্রণ করে।

10. cacheExtent → double?
    - Deprecated after Flutter 3.41.0-0.0.pre।
    - scrollCacheExtent ব্যবহার করো।

11. scrollCacheExtent → ScrollCacheExtent?
    - Viewport-এর আগে/পরে content cache area নির্ধারণ করে।

12. semanticChildCount → int?
    - Accessibility semantics-এ child count নির্ধারণ করে।

13. dragStartBehavior → DragStartBehavior
    - Default DragStartBehavior.start।

14. keyboardDismissBehavior → ScrollViewKeyboardDismissBehavior?
    - Scroll করার সময় keyboard dismiss behavior নির্ধারণ করে।

15. restorationId → String?
    - Scroll position restoration identifier।

16. clipBehavior → Clip
    - Default Clip.hardEdge।

17. hitTestBehavior → HitTestBehavior
    - Default HitTestBehavior.opaque।

================================================================================
🇧🇩 4.1 SLIVERCHILDBUILDERDELEGATE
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

📌 Parameters:

1. builder
   - Type: NullableIndexedWidgetBuilder
   - Required।
   - BuildContext ও index নিয়ে grid child তৈরি করে; out-of-range হলে null ফেরত দিতে পারে।

2. childCount
   - Type: int?
   - Default null।
   - মোট child count নির্ধারণ করে।

3. addAutomaticKeepAlives
   - Type: bool
   - Default true।
   - AutomaticKeepAlive wrapper যোগ করে।

4. addRepaintBoundaries
   - Type: bool
   - Default true।
   - RepaintBoundary wrapper যোগ করে।

5. addSemanticIndexes
   - Type: bool
   - Default true।
   - IndexedSemantics wrapper যোগ করে।

6. semanticIndexCallback
   - Type: SemanticIndexCallback
   - Default: framework-এর built-in semantic index callback।
   - Child-এর semantic index নির্ধারণ করে; null return করলে child index পায় না।

7. semanticIndexOffset
   - Type: int
   - Default 0।
   - Semantic index offset নির্ধারণ করে।

8. findChildIndexCallback
   - Type: ChildIndexGetter?
   - Default null।
   - Key থেকে reordered child-এর নতুন index খুঁজে দেয়।

================================================================================
🇧🇩 4.2 SLIVERCHILDLISTDELEGATE
================================================================================

SliverChildListDelegate(
  List<Widget> children, {
  bool addAutomaticKeepAlives = true,
  bool addRepaintBoundaries = true,
  bool addSemanticIndexes = true,
  SemanticIndexCallback semanticIndexCallback,
  int semanticIndexOffset = 0,
})

📌 কাজ:
   - Existing Widget list থেকে grid child সরবরাহ করে।
   - Small বা static grid-এর জন্য উপযোগী।
   - Large/dynamic grid-এর জন্য SliverChildBuilderDelegate বেশি উপযোগী।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. SliverChildDelegate
   - GridView.custom-এর required child delegate type।

2. SliverGridDelegate
   - Grid tile layout geometry নির্ধারণ করে।

3. SliverGridDelegateWithFixedCrossAxisCount
   - Fixed column/row count নির্ধারণ করে।

4. SliverGridDelegateWithMaxCrossAxisExtent
   - Maximum tile cross-axis extent নির্ধারণ করে।

5. AutomaticKeepAliveClientMixin
   - Child নিজের state keep-alive রাখতে signal দিতে পারে।

6. RepaintBoundary
   - Child painting আলাদা boundary-তে রাখে।

7. IndexedSemantics
   - Accessibility semantic index সরবরাহ করে।

8. ScrollCacheExtent
   - Viewport-এর cache area নির্ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Use SliverChildListDelegate

GridView.custom(
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
  ),
  childrenDelegate: SliverChildListDelegate(
    const [
      Card(child: Center(child: Text('A'))),
      Card(child: Center(child: Text('B'))),
      Card(child: Center(child: Text('C'))),
    ],
  ),
);

📌 B. Use SliverChildBuilderDelegate

GridView.custom(
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 3,
  ),
  childrenDelegate: SliverChildBuilderDelegate(
    (context, index) => Card(child: Center(child: Text('Item $index'))),
    childCount: 100,
  ),
);

📌 C. Disable keep-alives

GridView.custom(
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
  ),
  childrenDelegate: SliverChildBuilderDelegate(
    (context, index) => Card(child: Text('Item $index')),
    childCount: 100,
    addAutomaticKeepAlives: false,
  ),
);

📌 D. Custom semantic index

GridView.custom(
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
  ),
  childrenDelegate: SliverChildBuilderDelegate(
    (context, index) => Card(child: Text('Item $index')),
    childCount: 100,
    semanticIndexCallback: (widget, localIndex) => localIndex,
    semanticIndexOffset: 10,
  ),
);

📌 E. Preserve keyed child state after reorder

GridView.custom(
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
  ),
  childrenDelegate: SliverChildBuilderDelegate(
    (context, index) {
      final item = items[index];
      return Card(
        key: ValueKey(item.id),
        child: Center(child: Text(item.title)),
      );
    },
    childCount: items.length,
    findChildIndexCallback: (key) {
      final valueKey = key as ValueKey<String>;
      final index = items.indexWhere((item) => item.id == valueKey.value);
      return index == -1 ? null : index;
    },
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- GridView.custom
- GridView
- SliverChildDelegate
- SliverChildBuilderDelegate
- SliverChildListDelegate
- SliverGridDelegate
- SliverGridDelegateWithFixedCrossAxisCount
- SliverGridDelegateWithMaxCrossAxisExtent
- AutomaticKeepAliveClientMixin
- RepaintBoundary
- IndexedSemantics
- ScrollCacheExtent

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a custom grid using SliverChildListDelegate.
2. Rebuild it using SliverChildBuilderDelegate.
3. Compare list and builder delegates.
4. Change childCount and observe grid length.
5. Disable addAutomaticKeepAlives and test state behavior.
6. Disable addRepaintBoundaries and observe painting.
7. Customize semanticIndexCallback and semanticIndexOffset.
8. Use findChildIndexCallback with stable keys.
9. Change the gridDelegate to max cross-axis extent.
10. Replace deprecated cacheExtent with scrollCacheExtent.

================================================================================
*/
