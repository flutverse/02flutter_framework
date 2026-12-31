import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SliverListPracticeApp());

class SliverListPracticeApp extends StatelessWidget {
  const SliverListPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: CustomScrollView(
          slivers: [
            const SliverAppBar(
              title: Text('SliverList Practice'),
              pinned: true,
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => ListTile(
                  leading: CircleAvatar(child: Text('$index')),
                  title: Text('Sliver item $index'),
                  subtitle: const Text('Built on demand'),
                ),
                childCount: 50,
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

1. CustomScrollView sliver widgets-এর একটি scrollable viewport তৈরি করে।
2. SliverAppBar pinned অবস্থায় scroll-এর সময় top-এ থাকে।
3. SliverList একটি linear sliver list তৈরি করে।
4. SliverChildBuilderDelegate builder callback দিয়ে child on demand তৈরি করে।
5. childCount: 50 মোট child সংখ্যা নির্ধারণ করে।
6. ListTile প্রতিটি row-এর visual content তৈরি করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SLIVERLIST
================================================================================

📌 SliverList-এর কাজ:
   - CustomScrollView-এর মধ্যে lazy linear list তৈরি করে।
   - Child-এর height/extent variable হতে পারে।
   - Visible ও cache area-র প্রয়োজন অনুযায়ী child layout/build করে।

📌 Widget type:
   - SliverList একটি SliverMultiBoxAdaptorWidget।
   - RenderSliverList তৈরি করে।
   - Child creation-এর জন্য SliverChildDelegate প্রয়োজন।

📌 Delegates:
   1. SliverChildBuilderDelegate
      - Builder callback দিয়ে child on demand তৈরি করে।
      - Large/dynamic list-এর জন্য উপযোগী।

   2. SliverChildListDelegate
      - Existing List<Widget> থেকে child সরবরাহ করে।
      - Small/static list-এর জন্য উপযোগী।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. delegate required।
   2. SliverList নিজে childCount নেয় না; delegate child count নির্ধারণ করে।
   3. Variable extent child-এর জন্য উপযোগী।
   4. Child extent আগে থেকে জানা না থাকলে SliverList layout-এর সময় child মাপে।
   5. Known item count থাকলে delegate-এর childCount নির্দিষ্ট করো।
   6. Fixed-height child হলে SliverFixedExtentList বেশি efficient হতে পারে।
   7. একই scroll view-তে SliverGrid ও অন্য sliver-এর সঙ্গে combine করা যায়।

📌 শেখার লক্ষ্য:
   - SliverList ও ListView-এর পার্থক্য বোঝা।
   - SliverChildDelegate ব্যবহার করা।
   - Lazy child creation বোঝা।
   - Variable ও fixed extent list-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SLIVERLIST
================================================================================

SliverList({
  Key? key,
  required SliverChildDelegate delegate,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. delegate
   - Type: SliverChildDelegate
   - Required।
   - Child কীভাবে তৈরি হবে, child count, keep-alive ও semantic behavior নির্ধারণ করে।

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

1. builder → NullableIndexedWidgetBuilder
   - Required।
   - BuildContext ও index নিয়ে child তৈরি করে; out-of-range হলে null ফেরত দিতে পারে।

2. childCount → int?
   - Default null।
   - মোট child count নির্ধারণ করে।

3. addAutomaticKeepAlives → bool
   - Default true।
   - AutomaticKeepAlive wrapper যোগ করে।

4. addRepaintBoundaries → bool
   - Default true।
   - RepaintBoundary wrapper যোগ করে।

5. addSemanticIndexes → bool
   - Default true।
   - IndexedSemantics wrapper যোগ করে।

6. semanticIndexCallback → SemanticIndexCallback
   - Framework-এর built-in default callback ব্যবহার হয়।
   - Child-এর semantic index নির্ধারণ করে; null return করলে child index পায় না।

7. semanticIndexOffset → int
   - Default 0।
   - Semantic index-এর offset।

8. findChildIndexCallback → ChildIndexGetter?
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
   - Existing Widget list থেকে child সরবরাহ করে।
   - Small বা static list-এর জন্য উপযোগী।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CustomScrollView
   - এক viewport-এ একাধিক sliver combine করে।

2. SliverFixedExtentList
   - Fixed main-axis extent-এর list তৈরি করে।

3. SliverPrototypeExtentList
   - Prototype widget-এর extent দিয়ে list layout করে।

4. SliverGrid
   - Grid-based sliver layout তৈরি করে।

5. SliverChildDelegate
   - Sliver child creation strategy-এর base class।

6. SliverChildBuilderDelegate
   - Lazy builder child creation।

7. SliverChildListDelegate
   - Existing widget list child creation।

8. AutomaticKeepAliveClientMixin
   - Child state keep-alive রাখতে signal দেয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. SliverChildListDelegate

SliverList(
  delegate: SliverChildListDelegate(
    const [
      ListTile(title: Text('One')),
      ListTile(title: Text('Two')),
      ListTile(title: Text('Three')),
    ],
  ),
);

📌 B. SliverChildBuilderDelegate

SliverList(
  delegate: SliverChildBuilderDelegate(
    (context, index) => ListTile(title: Text('Item $index')),
    childCount: 100,
  ),
);

📌 C. Preserve state after reorder

SliverList(
  delegate: SliverChildBuilderDelegate(
    (context, index) {
      final item = items[index];
      return ListTile(
        key: ValueKey(item.id),
        title: Text(item.title),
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

📌 D. Combine SliverList and SliverGrid

CustomScrollView(
  slivers: [
    SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => ListTile(title: Text('List $index')),
        childCount: 10,
      ),
    ),
    SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
      ),
      delegate: SliverChildBuilderDelegate(
        (context, index) => Card(child: Center(child: Text('Grid $index'))),
        childCount: 8,
      ),
    ),
  ],
);

📌 E. Fixed extent alternative

SliverFixedExtentList(
  itemExtent: 72,
  delegate: SliverChildBuilderDelegate(
    (context, index) => ListTile(title: Text('Fixed item $index')),
    childCount: 100,
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SliverList
- SliverMultiBoxAdaptorWidget
- RenderSliverList
- SliverChildDelegate
- SliverChildBuilderDelegate
- SliverChildListDelegate
- SliverFixedExtentList
- SliverPrototypeExtentList
- SliverGrid
- CustomScrollView
- AutomaticKeepAliveClientMixin
- RepaintBoundary

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a SliverList with 20 items using SliverChildBuilderDelegate.
2. Rebuild it using SliverChildListDelegate.
3. Compare lazy builder and explicit list delegates.
4. Add childCount and observe scroll extent.
5. Add stable keys and reorder data.
6. Use findChildIndexCallback to preserve child state.
7. Combine SliverList with SliverGrid.
8. Compare SliverList with SliverFixedExtentList.
9. Use AutomaticKeepAliveClientMixin in a stateful list child.
10. Build a profile activity list using SliverList.

================================================================================
*/
