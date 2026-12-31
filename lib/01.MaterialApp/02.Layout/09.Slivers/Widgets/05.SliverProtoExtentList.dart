import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SliverPrototypeExtentListPracticeApp());

class SliverPrototypeExtentListPracticeApp extends StatelessWidget {
  const SliverPrototypeExtentListPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: CustomScrollView(
          slivers: [
            const SliverAppBar(
              title: Text('SliverPrototypeExtentList Practice'),
              pinned: true,
            ),
            SliverPrototypeExtentList(
              prototypeItem: const ListTile(
                leading: CircleAvatar(child: Icon(Icons.person)),
                title: Text('Prototype item'),
                subtitle: Text('Prototype subtitle'),
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => ListTile(
                  leading: CircleAvatar(child: Text('$index')),
                  title: Text('Item $index'),
                  subtitle: const Text('Same extent as prototype'),
                ),
                childCount: 30,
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

1. CustomScrollView একটি sliver-based scrollable viewport তৈরি করে।
2. SliverAppBar pinned অবস্থায় top-এ থাকে।
3. SliverPrototypeExtentList prototypeItem-এর main-axis extent মাপে।
4. প্রতিটি actual child-কে সেই measured extent দেওয়া হয়।
5. SliverChildBuilderDelegate item on demand তৈরি করে।
6. childCount: 30 মোট item সংখ্যা নির্ধারণ করে।
7. Prototype widget নিজে visible list item হিসেবে দেখানো হয় না; এটি extent নির্ধারণ করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SLIVERPROTOTYPEEXTENTLIST
================================================================================

📌 SliverPrototypeExtentList-এর কাজ:
   - একটি prototype widget-এর measured main-axis extent সব child-এর জন্য ব্যবহার করে।
   - Numeric itemExtent আগে থেকে জানা না থাকলেও equal-size list তৈরি করা যায়।
   - Prototype widget-এর size অনুযায়ী actual child-দের fixed main-axis constraint দেওয়া হয়।

📌 Widget type:
   - SliverPrototypeExtentList একটি SliverMultiBoxAdaptorWidget।
   - RenderSliverPrototypeExtentList তৈরি করে।
   - Child creation-এর জন্য SliverChildDelegate প্রয়োজন।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. prototypeItem required।
   2. delegate required।
   3. Prototype item layout করা হয় extent মাপার জন্য; এটি visible child নয়।
   4. Vertical scroll-এ prototype height; horizontal scroll-এ prototype width ব্যবহার হয়।
   5. Actual child-এর content prototype extent-এর চেয়ে বড় হলে overflow/constraint issue হতে পারে।
   6. Extent numericভাবে জানা থাকলে SliverFixedExtentList সহজ হতে পারে।
   7. Variable extent child-এর জন্য SliverList ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - Prototype-based extent বোঝা।
   - SliverPrototypeExtentList ও SliverFixedExtentList তুলনা করা।
   - একই extent-এর list তৈরি করা।
   - Vertical ও horizontal main-axis extent বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SLIVERPROTOTYPEEXTENTLIST
================================================================================

SliverPrototypeExtentList({
  Key? key,
  required Widget prototypeItem,
  required SliverChildDelegate delegate,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. prototypeItem
   - Type: Widget
   - Required।
   - Layout করে main-axis extent মাপার prototype widget।
   - Vertical scroll-এ height; horizontal scroll-এ width নির্ধারণ করে।

3. delegate
   - Type: SliverChildDelegate
   - Required।
   - Child creation, count, keep-alive ও semantic behavior নির্ধারণ করে।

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

1. builder → NullableIndexedWidgetBuilder
   - Required; BuildContext ও index নিয়ে child তৈরি করে; out-of-range হলে null ফেরত দিতে পারে।

2. childCount → int?
   - Default null; মোট child count নির্ধারণ করে।

3. addAutomaticKeepAlives → bool
   - Default true; AutomaticKeepAlive wrapper যোগ করে।

4. addRepaintBoundaries → bool
   - Default true; RepaintBoundary wrapper যোগ করে।

5. addSemanticIndexes → bool
   - Default true; IndexedSemantics wrapper যোগ করে।

6. semanticIndexCallback → SemanticIndexCallback
   - Framework-এর built-in default callback ব্যবহার হয়; child-এর semantic index নির্ধারণ করে।

7. semanticIndexOffset → int
   - Default 0; semantic index offset নির্ধারণ করে।

8. findChildIndexCallback → ChildIndexGetter?
   - Key থেকে reordered child-এর নতুন index খুঁজে দেয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. SliverFixedExtentList
   - Numeric fixed main-axis extent ব্যবহার করে।

2. SliverList
   - Variable main-axis extent-এর list তৈরি করে।

3. SliverChildDelegate
   - Sliver child creation strategy-এর base class।

4. SliverChildBuilderDelegate
   - Builder callback দিয়ে child on demand তৈরি করে।

5. SliverChildListDelegate
   - Existing widget list থেকে child সরবরাহ করে।

6. CustomScrollView
   - এক viewport-এ একাধিক sliver combine করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Prototype with ListTile

SliverPrototypeExtentList(
  prototypeItem: const ListTile(
    title: Text('Prototype title'),
    subtitle: Text('Prototype subtitle'),
  ),
  delegate: SliverChildBuilderDelegate(
    (context, index) => ListTile(
      title: Text('Item $index'),
      subtitle: const Text('Same main-axis extent'),
    ),
    childCount: 30,
  ),
);

📌 B. Horizontal prototype extent list

CustomScrollView(
  scrollDirection: Axis.horizontal,
  slivers: [
    SliverPrototypeExtentList(
      prototypeItem: const SizedBox(
        width: 160,
        child: Card(child: Center(child: Text('Prototype'))),
      ),
      delegate: SliverChildBuilderDelegate(
        (context, index) => SizedBox(
          width: 160,
          child: Card(child: Center(child: Text('Item $index'))),
        ),
        childCount: 20,
      ),
    ),
  ],
);

📌 C. Compare fixed extent

SliverFixedExtentList(
  itemExtent: 72,
  delegate: SliverChildBuilderDelegate(
    (context, index) => ListTile(title: Text('Item $index')),
    childCount: 30,
  ),
);

📌 D. Compare variable extent

SliverList(
  delegate: SliverChildBuilderDelegate(
    (context, index) => ListTile(
      title: Text('Item $index'),
      subtitle: index.isEven ? const Text('Additional text') : null,
    ),
    childCount: 30,
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SliverPrototypeExtentList
- RenderSliverPrototypeExtentList
- SliverFixedExtentList
- SliverList
- SliverChildDelegate
- SliverChildBuilderDelegate
- SliverChildListDelegate
- CustomScrollView
- ListTile

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a SliverPrototypeExtentList using ListTile as prototype.
2. Change prototypeItem and observe actual child extent.
3. Use a prototype with subtitle and compare.
4. Create a horizontal prototype extent list.
5. Compare SliverPrototypeExtentList with SliverFixedExtentList.
6. Compare SliverPrototypeExtentList with variable-height SliverList.
7. Test an actual child whose content is larger than the prototype.
8. Use SliverChildListDelegate for a small static list.
9. Use SliverChildBuilderDelegate for a large list.
10. Choose the right extent strategy for a practical screen.

================================================================================
*/
