import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const GridViewBuilderPracticeApp());

class GridViewBuilderPracticeApp extends StatelessWidget {
  const GridViewBuilderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('GridView.builder Practice')),
        body: GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 1,
          ),
          itemCount: 100,
          itemBuilder: (context, index) {
            return Card(
              color: Colors.teal.shade100,
              child: Center(child: Text('Grid item $index')),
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
2. GridView.builder lazy grid child creation করে।
3. gridDelegate দুইটি column এবং tile spacing নির্ধারণ করে।
4. itemCount: 100 মোট grid item সংখ্যা নির্ধারণ করে।
5. itemBuilder প্রয়োজন অনুযায়ী index-এর জন্য Card তৈরি করে।
6. padding grid content-এর চারপাশে spacing দেয়।
7. Scroll viewport-এর visible ও cache area-র প্রয়োজন অনুযায়ী builder call হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – GRIDVIEW.BUILDER
================================================================================

📌 GridView.builder-এর কাজ:
   - Builder callback দিয়ে grid child on demand তৈরি করে।
   - Large বা dynamic grid-এর জন্য উপযোগী।
   - Visible ও cached viewport area-র প্রয়োজন অনুযায়ী child তৈরি হয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. gridDelegate required।
   2. itemBuilder required।
   3. itemCount optional; জানা থাকলে নির্দিষ্ট করা উচিত।
   4. itemBuilder-এর index zero-based।
   5. findChildIndexCallback data reorder হলে keyed child-এর state mapping-এ সাহায্য করে।
   6. semanticIndexCallback accessibility index customization করতে পারে।
   7. addAutomaticKeepAlives default true।
   8. addRepaintBoundaries default true।
   9. addSemanticIndexes default true।
   10. shrinkWrap default false।
   11. cacheExtent deprecated; scrollCacheExtent ব্যবহার করো।

📌 Performance:
   - Large/dynamic grid-এর জন্য GridView(children: ...) না দিয়ে GridView.builder ব্যবহার করো।
   - itemCount জানা থাকলে নির্দিষ্ট করো।
   - Child reorder হতে পারে এবং state ধরে রাখতে হলে stable Key ও
     findChildIndexCallback ব্যবহার করো।
   - shrinkWrap true হলে viewport content অনুযায়ী size নেয়; layout cost বাড়তে পারে।

📌 শেখার লক্ষ্য:
   - Lazy grid child creation বোঝা।
   - itemBuilder ও itemCount ব্যবহার করা।
   - Grid delegate ও item builder-এর দায়িত্ব আলাদা করা।
   - Reordering-এর সময় state preserve করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – GRIDVIEW.BUILDER
================================================================================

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

9. itemBuilder → NullableIndexedWidgetBuilder
   - Required।
   - BuildContext ও index নিয়ে grid child তৈরি করে; প্রয়োজনে null ফেরত দিতে পারে।

10. findChildIndexCallback → ChildIndexGetter?
    - Default null।
    - Key থেকে reordered child-এর নতুন index খুঁজে দেয়।

11. itemCount → int?
    - Default null।
    - Total item count নির্ধারণ করে।

12. addAutomaticKeepAlives → bool
    - Default true।
    - Automatic keep-alive wrapper যোগ করে।

13. addRepaintBoundaries → bool
    - Default true।
    - Child repaint boundary wrapper যোগ করে।

14. addSemanticIndexes → bool
    - Default true।
    - Child semantic index wrapper যোগ করে।

15. cacheExtent → double?
    - Deprecated after Flutter 3.41.0-0.0.pre।
    - scrollCacheExtent ব্যবহার করো।

16. scrollCacheExtent → ScrollCacheExtent?
    - Viewport-এর আগে/পরে content cache area নির্ধারণ করে।

17. semanticChildCount → int?
    - Accessibility semantics-এ child count নির্ধারণ করে।

18. dragStartBehavior → DragStartBehavior
    - Default DragStartBehavior.start।

19. keyboardDismissBehavior → ScrollViewKeyboardDismissBehavior?
    - Scroll করার সময় keyboard dismiss behavior নির্ধারণ করে।

20. restorationId → String?
    - Scroll position restoration identifier।

21. clipBehavior → Clip
    - Default Clip.hardEdge।

22. hitTestBehavior → HitTestBehavior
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
      - Current grid child-এর zero-based index।

📌 Return:
   - Widget?।
   - Out-of-range index হলে null ফেরত দেওয়া যায়।

================================================================================
🇧🇩 4.2 FINDCHILDINDEXCALLBACK – STATE MAPPING
================================================================================

ChildIndexGetter:

int? Function(Key key)

📌 কাজ:
   - Child key থেকে reordered data list-এ child-এর নতুন index ফেরত দেয়।
   - Grid data reorder হলে existing child state সঠিক item-এর সঙ্গে রাখতে সাহায্য করে।
   - Stable Key ব্যবহার করা গুরুত্বপূর্ণ।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. GridView
   - Explicit children list দিয়ে grid তৈরি করে।

2. GridView.count
   - Fixed cross-axis count দিয়ে grid তৈরি করে।

3. GridView.extent
   - Maximum cross-axis extent দিয়ে responsive grid তৈরি করে।

4. GridView.custom
   - Custom SliverChildDelegate ব্যবহার করে।

5. SliverChildBuilderDelegate
   - Builder callback দিয়ে child on demand তৈরি করে।

6. SliverGridDelegate
   - Grid tile geometry নির্ধারণ করে।

7. ScrollController
   - Scroll position control করে।

8. ScrollCacheExtent
   - Viewport-এর cache area নির্ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Large grid

GridView.builder(
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 3,
  ),
  itemCount: 1000,
  itemBuilder: (context, index) {
    return Card(child: Center(child: Text('Item $index')));
  },
);

📌 B. Responsive max extent grid

GridView.builder(
  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
    maxCrossAxisExtent: 180,
    mainAxisSpacing: 8,
    crossAxisSpacing: 8,
  ),
  itemCount: 100,
  itemBuilder: (context, index) {
    return Card(child: Center(child: Text('Item $index')));
  },
);

📌 C. Horizontal grid

SizedBox(
  height: 300,
  child: GridView.builder(
    scrollDirection: Axis.horizontal,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
    ),
    itemCount: 30,
    itemBuilder: (context, index) {
      return Card(child: Center(child: Text('Item $index')));
    },
  ),
);

📌 D. Custom child key mapping

GridView.builder(
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
  ),
  itemCount: items.length,
  findChildIndexCallback: (key) {
    final valueKey = key as ValueKey<String>;
    final index = items.indexWhere((item) => item.id == valueKey.value);
    return index == -1 ? null : index;
  },
  itemBuilder: (context, index) {
    final item = items[index];
    return Card(
      key: ValueKey(item.id),
      child: Center(child: Text(item.title)),
    );
  },
);

📌 E. Custom semantic indexes with GridView.custom

GridView.custom(
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2,
  ),
  childrenDelegate: SliverChildBuilderDelegate(
    (context, index) => Card(child: Center(child: Text('Item $index'))),
    childCount: 20,
    semanticIndexCallback: (widget, localIndex) => localIndex,
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- GridView.builder
- GridView
- GridView.count
- GridView.extent
- GridView.custom
- IndexedWidgetBuilder
- ChildIndexGetter
- SemanticIndexCallback (through SliverChildBuilderDelegate)
- SliverChildBuilderDelegate
- SliverGridDelegate
- ScrollController
- ScrollCacheExtent
- ValueKey

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a 100-item grid using GridView.builder.
2. Compare it with GridView(children: ...).
3. Change crossAxisCount from 2 to 3.
4. Use SliverGridDelegateWithMaxCrossAxisExtent.
5. Change childAspectRatio.
6. Create a horizontal GridView.builder.
7. Add stable keys to grid children.
8. Reorder data and use findChildIndexCallback.
9. Customize semanticIndexCallback.
10. Replace deprecated cacheExtent with scrollCacheExtent.

================================================================================
*/
