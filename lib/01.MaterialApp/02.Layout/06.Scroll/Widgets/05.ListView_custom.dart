import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ListViewCustomPracticeApp());

class ListViewCustomPracticeApp extends StatelessWidget {
  const ListViewCustomPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ListView.custom Practice')),
        body: ListView.custom(
          padding: const EdgeInsets.all(12),
          childrenDelegate: SliverChildBuilderDelegate(
            (context, index) {
              return ListTile(
                leading: CircleAvatar(child: Text('${index + 1}')),
                title: Text('Custom item ${index + 1}'),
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
2. ListView.custom scrollable linear layout তৈরি করে।
3. childrenDelegate required; এখানে SliverChildBuilderDelegate দেওয়া হয়েছে।
4. Builder callback index অনুযায়ী ListTile তৈরি করে।
5. childCount: 30 মোট child সংখ্যা নির্ধারণ করে।
6. padding list content-এর চারপাশে spacing দেয়।
7. SliverChildBuilderDelegate visible/cache area অনুযায়ী child তৈরি করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – LISTVIEW.CUSTOM
================================================================================

📌 ListView.custom-এর কাজ:
   - Custom SliverChildDelegate ব্যবহার করে scrollable linear list তৈরি করে।
   - Child creation ও child lifecycle configuration-এর উপর বেশি control দেয়।
   - ListView.builder-এর মতোই lazy creation করা যায়, তবে delegate নিজে সরবরাহ করতে হয়।

📌 childrenDelegate-এর প্রধান implementations:
   1. SliverChildBuilderDelegate
      - Builder callback দিয়ে child on demand তৈরি করে।

   2. SliverChildListDelegate
      - Existing List<Widget> থেকে child সরবরাহ করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. childrenDelegate required।
   2. childrenDelegate-এর childCount null হতে পারে।
   3. SliverChildBuilderDelegate-এ childCount জানা থাকলে নির্দিষ্ট করে দাও।
   4. addAutomaticKeepAlives, addRepaintBoundaries ও addSemanticIndexes delegate-এ
      configure করা হয়।
   5. itemExtent, prototypeItem ও itemExtentBuilder একসঙ্গে দেওয়া যাবে না।
   6. cacheExtent deprecated; scrollCacheExtent ব্যবহার করো।
   7. ListView.custom-এর scroll position controller/Scrollable দ্বারা পরিচালিত হয়।

📌 শেখার লক্ষ্য:
   - ListView.custom-এর childrenDelegate বোঝা।
   - SliverChildBuilderDelegate ও SliverChildListDelegate তুলনা করা।
   - Child keep-alive, repaint boundary ও semantic index নিয়ন্ত্রণ করা।
   - Custom child creation strategy তৈরি করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – LISTVIEW.CUSTOM
================================================================================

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
   - List content-এর চারপাশে padding।

8. itemExtent → double?
   - Default null।
   - প্রতিটি child-এর fixed main-axis extent।

9. prototypeItem → Widget?
   - Default null।
   - Prototype widget-এর main-axis extent সব child-এ প্রয়োগ করে।

10. itemExtentBuilder → ItemExtentBuilder?
    - Default null।
    - Signature: double? Function(int index, SliverLayoutDimensions dimensions)
    - index ও SliverLayoutDimensions অনুযায়ী child-এর main-axis extent নির্ধারণ করে।

11. childrenDelegate → SliverChildDelegate
    - Required।
    - Child creation, keep-alive, repaint boundary ও semantic indexing নিয়ন্ত্রণ করে।

12. cacheExtent → double?
    - Deprecated after Flutter 3.41.0-0.0.pre।
    - scrollCacheExtent ব্যবহার করো।

13. scrollCacheExtent → ScrollCacheExtent?
    - Viewport-এর আগে/পরে content cache area নির্ধারণ করে।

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
   - BuildContext ও index নিয়ে child Widget? তৈরি করে; out-of-range হলে null দিতে পারে।

2. childCount
   - Type: int?
   - Default null।
   - Total child count নির্ধারণ করে।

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
   - Default: framework-এর default semantic index callback।
   - Child-এর semantic index নির্ধারণ করে; null return করলে child index পায় না।

7. semanticIndexOffset
   - Type: int
   - Default 0।
   - Semantic index-এর starting offset নির্ধারণ করে।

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
  SemanticIndexCallback? semanticIndexCallback,
  int semanticIndexOffset = 0,
})

📌 কাজ:
   - আগে থেকে তৈরি Widget list থেকে child সরবরাহ করে।
   - Static বা ছোট list-এর জন্য উপযোগী।
   - Large/dynamic list-এর জন্য SliverChildBuilderDelegate বেশি উপযোগী।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. SliverChildDelegate
   - ListView.custom-এর required abstract child delegate type।

2. SliverChildBuilderDelegate
   - Builder callback দিয়ে child on demand তৈরি করে।

3. SliverChildListDelegate
   - Existing children list থেকে child সরবরাহ করে।

4. AutomaticKeepAliveClientMixin
   - Child নিজের state keep-alive রাখতে signal দিতে পারে।

5. RepaintBoundary
   - Child painting আলাদা layer boundary-তে সীমাবদ্ধ করে।

6. IndexedSemantics
   - Accessibility semantic child index সরবরাহ করে।

7. ItemExtentBuilder
   - Child index অনুযায়ী main-axis extent নির্ধারণ করে।

8. ScrollCacheExtent
   - Viewport-এর আগে/পরে content cache area নির্ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. SliverChildListDelegate

ListView.custom(
  childrenDelegate: SliverChildListDelegate(
    const [
      ListTile(title: Text('One')),
      ListTile(title: Text('Two')),
      ListTile(title: Text('Three')),
    ],
  ),
);

📌 B. SliverChildBuilderDelegate

ListView.custom(
  childrenDelegate: SliverChildBuilderDelegate(
    (context, index) => ListTile(title: Text('Item $index')),
    childCount: 100,
  ),
);

📌 C. Disable automatic keep-alive

ListView.custom(
  childrenDelegate: SliverChildBuilderDelegate(
    (context, index) => ListTile(title: Text('Item $index')),
    childCount: 100,
    addAutomaticKeepAlives: false,
  ),
);

📌 D. Custom semantic index

ListView.custom(
  childrenDelegate: SliverChildBuilderDelegate(
    (context, index) => ListTile(title: Text('Item $index')),
    childCount: 100,
    semanticIndexCallback: (widget, localIndex) => localIndex,
    semanticIndexOffset: 10,
  ),
);

📌 E. Custom child index after reorder

ListView.custom(
  childrenDelegate: SliverChildBuilderDelegate(
    (context, index) => ListTile(
      key: ValueKey(items[index].id),
      title: Text(items[index].title),
    ),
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

- ListView.custom
- SliverChildDelegate
- SliverChildBuilderDelegate
- SliverChildListDelegate
- AutomaticKeepAliveClientMixin
- AutomaticKeepAlive
- KeepAlive
- RepaintBoundary
- IndexedSemantics
- ItemExtentBuilder
- ScrollCacheExtent
- ScrollController

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a ListView.custom with SliverChildListDelegate.
2. Rebuild it with SliverChildBuilderDelegate.
3. Compare list delegate and builder delegate.
4. Change childCount and observe scroll extent.
5. Disable addAutomaticKeepAlives and test child state.
6. Disable addRepaintBoundaries and observe painting behavior.
7. Customize semanticIndexCallback and semanticIndexOffset.
8. Use findChildIndexCallback after reordering keyed children.
9. Add itemExtent or prototypeItem.
10. Replace deprecated cacheExtent with scrollCacheExtent.

================================================================================
*/
