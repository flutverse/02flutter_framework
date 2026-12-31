import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SliverPaddingPracticeApp());

class SliverPaddingPracticeApp extends StatelessWidget {
  const SliverPaddingPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: CustomScrollView(
          slivers: [
            const SliverAppBar(
              title: Text('SliverPadding Practice'),
              pinned: true,
            ),
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => Card(
                    child: ListTile(title: Text('Item $index')),
                  ),
                  childCount: 20,
                ),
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

1. CustomScrollView sliver widgets-এর scrollable viewport তৈরি করে।
2. SliverPadding একটি SliverList-কে wrap করে।
3. EdgeInsets.all(16) চারপাশে 16 logical pixels padding যোগ করে।
4. SliverList builder delegate দিয়ে item on demand তৈরি করে।
5. Padding-এর main-axis অংশ scroll extent-এ যোগ হয়।
6. SliverPadding-এর child অবশ্যই sliver widget হতে হবে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SLIVERPADDING
================================================================================

📌 SliverPadding-এর কাজ:
   - একটি sliver-এর চারপাশে sliver-aware padding যোগ করে।
   - CustomScrollView-এর slivers list-এ Padding widget সরাসরি ব্যবহার করা যায় না;
     SliverPadding ব্যবহার করতে হয়।

📌 Widget type:
   - SliverPadding একটি SingleChildRenderObjectWidget।
   - এটি RenderSliverPadding তৈরি করে।
   - একটি required sliver child গ্রহণ করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. padding required EdgeInsetsGeometry।
   2. sliver required Widget; child অবশ্যই sliver widget হতে হবে।
   3. EdgeInsets, EdgeInsetsDirectional বা অন্য EdgeInsetsGeometry ব্যবহার করা যায়।
   4. Main-axis padding scroll extent-এ প্রভাব ফেলে।
   5. Cross-axis padding child sliver-এর available cross-axis constraints কমায়।
   6. একাধিক sliver group করতে SliverPadding-এর child হিসেবে অন্য sliver wrapper ব্যবহার
      করা যায়; কিন্তু child হিসেবে সাধারণ box widget দেওয়া যাবে না।

📌 Box Padding বনাম SliverPadding:
   - Padding একটি box widget; সাধারণ box child-এর চারপাশে padding দেয়।
   - SliverPadding একটি sliver; CustomScrollView.slivers-এ sliver child-এর চারপাশে
     padding দেয়।

📌 শেখার লক্ষ্য:
   - SliverPadding ও Padding-এর পার্থক্য বোঝা।
   - SliverList/SliverGrid-এর চারপাশে padding যোগ করা।
   - Main-axis ও cross-axis padding-এর প্রভাব বোঝা।
   - Sliver child requirement শনাক্ত করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SLIVERPADDING
================================================================================

SliverPadding({
  Key? key,
  required EdgeInsetsGeometry padding,
  required Widget sliver,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. padding
   - Type: EdgeInsetsGeometry
   - Required।
   - Sliver-এর চারপাশে inset/padding নির্ধারণ করে।
   - EdgeInsets, EdgeInsetsDirectional ইত্যাদি ব্যবহার করা যায়।

3. sliver
   - Type: Widget
   - Required।
   - যে sliver-কে padding-এর মধ্যে রাখা হবে।
   - SliverList, SliverGrid, SliverToBoxAdapter ইত্যাদি হতে পারে।
   - সাধারণ Container/Text সরাসরি দেওয়া যাবে না; প্রয়োজন হলে SliverToBoxAdapter দিয়ে wrap করো।

================================================================================
🇧🇩 4.1 EDGEINSETSGEOMETRY – RELATED TYPES
================================================================================

1. EdgeInsets
   - Physical top/right/bottom/left padding নির্ধারণ করে।

2. EdgeInsetsDirectional
   - start/end direction-aware padding নির্ধারণ করে।

3. EdgeInsetsGeometry
   - EdgeInsets ও EdgeInsetsDirectional-এর common abstract type।

📌 Common constructors:
   - EdgeInsets.all(double value)
   - EdgeInsets.symmetric({double vertical = 0.0, double horizontal = 0.0})
   - EdgeInsets.only({left, top, right, bottom})
   - EdgeInsets.fromLTRB(left, top, right, bottom)
   - EdgeInsetsDirectional.only({start, top, end, bottom})

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Padding
   - Box widget-এর চারপাশে padding দেয়।

2. CustomScrollView
   - SliverPadding-সহ sliver widgets এক viewport-এ scroll করে।

3. SliverList
   - Lazy linear list তৈরি করে।

4. SliverGrid
   - Lazy grid তৈরি করে।

5. SliverToBoxAdapter
   - Normal box widget-কে sliver sequence-এ যুক্ত করে।

6. SliverFillRemaining
   - Remaining viewport space fill করে।

7. RenderSliverPadding
   - SliverPadding-এর render object।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Padding around SliverList

SliverPadding(
  padding: const EdgeInsets.symmetric(horizontal: 16),
  sliver: SliverList(
    delegate: SliverChildBuilderDelegate(
      (context, index) => ListTile(title: Text('Item $index')),
      childCount: 30,
    ),
  ),
);

📌 B. Padding around SliverGrid

SliverPadding(
  padding: const EdgeInsets.all(12),
  sliver: SliverGrid(
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
    ),
    delegate: SliverChildBuilderDelegate(
      (context, index) => Card(child: Center(child: Text('$index'))),
      childCount: 20,
    ),
  ),
);

📌 C. Directional padding

SliverPadding(
  padding: const EdgeInsetsDirectional.only(
    start: 20,
    end: 12,
    top: 8,
    bottom: 16,
  ),
  sliver: SliverList(
    delegate: SliverChildListDelegate(
      const [
        ListTile(title: Text('One')),
        ListTile(title: Text('Two')),
      ],
    ),
  ),
);

📌 D. Padding around a box adapter

SliverPadding(
  padding: const EdgeInsets.all(16),
  sliver: SliverToBoxAdapter(
    child: Container(
      height: 100,
      color: Colors.teal,
      child: const Center(child: Text('Header')),
    ),
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SliverPadding
- RenderSliverPadding
- EdgeInsetsGeometry
- EdgeInsets
- EdgeInsetsDirectional
- Padding
- CustomScrollView
- SliverList
- SliverGrid
- SliverToBoxAdapter
- SliverFillRemaining

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Add all-side padding around a SliverList.
2. Use horizontal-only padding.
3. Add padding around a SliverGrid.
4. Use EdgeInsetsDirectional for start/end padding.
5. Compare Padding and SliverPadding.
6. Place a normal Container inside SliverToBoxAdapter and wrap it with SliverPadding.
7. Observe how main-axis padding changes scroll extent.
8. Observe how cross-axis padding changes child width.
9. Try nesting SliverPadding around another sliver wrapper.
10. Build a page with consistent sliver section spacing.

================================================================================
*/
