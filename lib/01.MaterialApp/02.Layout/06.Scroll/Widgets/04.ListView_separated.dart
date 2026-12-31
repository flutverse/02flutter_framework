import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ListViewSeparatedPracticeApp());

class ListViewSeparatedPracticeApp extends StatelessWidget {
  const ListViewSeparatedPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ListView.separated Practice')),
        body: ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: 20,
          itemBuilder: (context, index) {
            return ListTile(
              leading: CircleAvatar(child: Text('${index + 1}')),
              title: Text('Item ${index + 1}'),
              subtitle: const Text('List item with a separator'),
            );
          },
          separatorBuilder: (context, index) {
            return const Divider(
              height: 1,
              thickness: 1,
              indent: 16,
              endIndent: 16,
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
2. ListView.separated lazy scrollable item list তৈরি করে।
3. itemCount: 20 মোট item সংখ্যা নির্ধারণ করে।
4. itemBuilder প্রতিটি item-এর ListTile তৈরি করে।
5. separatorBuilder adjacent item-এর মাঝে Divider তৈরি করে।
6. itemCount 20 হলে item 20টির মাঝে separator 19টি তৈরি হয়।
7. padding list content-এর চারপাশে spacing দেয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – LISTVIEW.SEPARATED
================================================================================

📌 ListView.separated-এর কাজ:
   - Scrollable list তৈরি করে, যেখানে প্রতিটি adjacent item-এর মাঝে separator থাকে।
   - itemBuilder দিয়ে item এবং separatorBuilder দিয়ে separator on demand তৈরি হয়।
   - Divider, SizedBox, Container বা custom widget separator হিসেবে ব্যবহার করা যায়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. itemBuilder required।
   2. separatorBuilder required।
   3. itemCount required এবং item সংখ্যা বোঝায়; separator সংখ্যা নয়।
   4. itemCount = N হলে separator count সাধারণত N - 1।
   5. শেষ item-এর পরে trailing separator তৈরি হয় না।
   6. itemBuilder ও separatorBuilder visible/cached area অনুযায়ী call হয়।
   7. itemExtentBuilder optional।
   8. findItemIndexCallback current API; findChildIndexCallback deprecated।
   9. cacheExtent deprecated; scrollCacheExtent ব্যবহার করো।
   10. shrinkWrap default false।

📌 findItemIndexCallback ও state:
   - Items reorder হলে stable Key ব্যবহার করো।
   - findItemIndexCallback key থেকে নতুন item index ফেরত দিয়ে state mapping
     বজায় রাখতে সাহায্য করে।
   - পুরোনো findChildIndexCallback interleaved item/separator child index ফেরত দিত;
     নতুন findItemIndexCallback শুধু item index ফেরত দেয়।

📌 শেখার লক্ষ্য:
   - Item ও separator আলাদাভাবে তৈরি করা।
   - itemCount ও separator count-এর সম্পর্ক বোঝা।
   - Lazy separated list তৈরি করা।
   - Reordering-এর সময় child state preserve করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – LISTVIEW.SEPARATED
================================================================================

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
  @Deprecated(
    'Use findItemIndexCallback instead. '
    'findChildIndexCallback returns child indices (which include separators), '
    'while findItemIndexCallback returns item indices (which do not). '
    'This feature was deprecated after v3.37.0-1.0.pre.',
  )
  ChildIndexGetter? findChildIndexCallback,
  ChildIndexGetter? findItemIndexCallback,
  required IndexedWidgetBuilder separatorBuilder,
  required int itemCount,
  bool addAutomaticKeepAlives = true,
  bool addRepaintBoundaries = true,
  bool addSemanticIndexes = true,
  double? cacheExtent, // Deprecated after Flutter 3.41.0-0.0.pre
  ScrollCacheExtent? scrollCacheExtent,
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
   - Scroll position control করে।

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

8. itemExtentBuilder → ItemExtentBuilder?
   - Default null।
   - Signature: double? Function(int index, SliverLayoutDimensions dimensions)
   - index interleaved child index: even index item, odd index separator।
   - index ও SliverLayoutDimensions অনুযায়ী child-এর main-axis extent নির্ধারণ করে।

9. itemBuilder → NullableIndexedWidgetBuilder
   - Required।
   - BuildContext ও item index নিয়ে item Widget? ফেরত দেয়।

10. findChildIndexCallback → ChildIndexGetter?
    - Default null।
    - Deprecated; interleaved child index ফেরত দেয়।

11. findItemIndexCallback → ChildIndexGetter?
    - Default null।
    - Key থেকে item-এর নতুন index ফেরত দেয়।

12. separatorBuilder → IndexedWidgetBuilder
    - Required।
    - Adjacent item-এর মাঝখানের separator widget তৈরি করে।

13. itemCount → int
    - Required।
    - মোট item সংখ্যা নির্ধারণ করে।

14. addAutomaticKeepAlives → bool
    - Default true।

15. addRepaintBoundaries → bool
    - Default true।

16. addSemanticIndexes → bool
    - Default true।

17. cacheExtent → double?
    - Deprecated after Flutter 3.41.0-0.0.pre।
    - scrollCacheExtent ব্যবহার করো।

18. scrollCacheExtent → ScrollCacheExtent?
    - Viewport-এর আগে/পরে content cache area নির্ধারণ করে।

19. dragStartBehavior → DragStartBehavior
    - Default DragStartBehavior.start।

20. keyboardDismissBehavior → ScrollViewKeyboardDismissBehavior?
    - Scroll করার সময় keyboard dismiss behavior নির্ধারণ করে।

21. restorationId → String?
    - Scroll position restoration identifier।

22. clipBehavior → Clip
    - Default Clip.hardEdge।

23. hitTestBehavior → HitTestBehavior
    - Default HitTestBehavior.opaque।

================================================================================
🇧🇩 4.1 ITEMBUILDER AND SEPARATORBUILDER
================================================================================

📌 itemBuilder:

NullableIndexedWidgetBuilder

Widget? Function(BuildContext context, int index)

   - একটি list item তৈরি করে।
   - index হলো zero-based item index।

📌 separatorBuilder:

IndexedWidgetBuilder

Widget Function(BuildContext context, int index)

   - index এবং index + 1 item-এর মাঝের separator তৈরি করে।
   - itemCount = 0 বা 1 হলে separator প্রয়োজন হয় না।

================================================================================
🇧🇩 4.2 FINDITEMINDEXCALLBACK – STATE MAPPING
================================================================================

ChildIndexGetter:

int? Function(Key key)

📌 findItemIndexCallback:
   - Child-এর stable key থেকে reordered data list-এ item-এর নতুন index ফেরত দেয়।
   - Item না পাওয়া গেলে null ফেরত দিতে হবে।
   - Child order বদলালে existing state সঠিক item-এর সঙ্গে রাখতে সাহায্য করে।

📌 findChildIndexCallback:
   - Deprecated after Flutter 3.37.0-1.0.pre।
   - Interleaved item/separator child index ফেরত দিত।
   - নতুন code-এ findItemIndexCallback ব্যবহার করো।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ListView
   - Explicit child list-এর scrollable linear layout।

2. ListView.builder
   - Lazy item builder ব্যবহার করে; separator নিজে তৈরি করতে হয়।

3. ListView.custom
   - Custom SliverChildDelegate ব্যবহার করে।

4. Divider
   - Horizontal separator line তৈরি করে।

5. VerticalDivider
   - Vertical separator line তৈরি করে।

6. SliverChildBuilderDelegate
   - Builder callback দিয়ে child on demand তৈরি করে।

7. ScrollController
   - Scroll position control করে।

8. ScrollCacheExtent
   - Viewport-এর cache area নির্ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Divider separator

ListView.separated(
  itemCount: 20,
  itemBuilder: (context, index) {
    return ListTile(title: Text('Item $index'));
  },
  separatorBuilder: (context, index) => const Divider(),
);

📌 B. Custom spacing separator

ListView.separated(
  itemCount: 20,
  itemBuilder: (context, index) {
    return ListTile(title: Text('Item $index'));
  },
  separatorBuilder: (context, index) {
    return const SizedBox(height: 12);
  },
);

📌 C. Card separator

ListView.separated(
  itemCount: 10,
  itemBuilder: (context, index) {
    return ListTile(title: Text('Item $index'));
  },
  separatorBuilder: (context, index) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Divider(),
    );
  },
);

📌 D. Horizontal separated list

SizedBox(
  height: 100,
  child: ListView.separated(
    scrollDirection: Axis.horizontal,
    itemCount: 10,
    itemBuilder: (context, index) {
      return SizedBox(
        width: 100,
        child: Card(child: Center(child: Text('Item $index'))),
      );
    },
    separatorBuilder: (context, index) => const SizedBox(width: 8),
  ),
);

📌 E. State mapping after reorder

ListView.separated(
  itemCount: items.length,
  findItemIndexCallback: (key) {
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
  separatorBuilder: (context, index) => const Divider(),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ListView.separated
- ListView
- ListView.builder
- NullableIndexedWidgetBuilder
- IndexedWidgetBuilder
- ChildIndexGetter
- SliverChildBuilderDelegate
- Divider
- VerticalDivider
- ScrollController
- ScrollCacheExtent
- ValueKey

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a list with 20 items and Divider separators.
2. Replace Divider with SizedBox spacing.
3. Create a custom Container separator.
4. Create a horizontal separated list.
5. Compare ListView.builder and ListView.separated.
6. Verify itemCount 1 creates no separator.
7. Add stable keys to items.
8. Reorder items and use findItemIndexCallback.
9. Replace deprecated cacheExtent with scrollCacheExtent.
10. Create a chat list with separators and unread indicators.

================================================================================
*/
