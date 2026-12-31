import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SliverToBoxAdapterPracticeApp());

class SliverToBoxAdapterPracticeApp extends StatelessWidget {
  const SliverToBoxAdapterPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('SliverToBoxAdapter Practice')),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  height: 120,
                  color: Colors.teal,
                  alignment: Alignment.center,
                  child: const Text(
                    'Normal box widget inside a sliver',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => ListTile(title: Text('Item $index')),
                childCount: 10,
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
2. SliverToBoxAdapter-এর child হিসেবে Padding দেওয়া হয়েছে।
3. Padding-এর মধ্যে Container normal box widget হিসেবে কাজ করে।
4. Container-এর height, color ও alignment নির্ধারণ করা হয়েছে।
5. SliverList একই viewport-এ lazy list content যোগ করে।
6. Box widget-কে sliver sequence-এ যুক্ত করার জন্য SliverToBoxAdapter প্রয়োজন।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SLIVERTOBOXADAPTER
================================================================================

📌 SliverToBoxAdapter-এর কাজ:
   - একটি normal box widget-কে sliver-compatible widget-এ wrap করে।
   - CustomScrollView.slivers-এ Container, Padding, Text, Card বা অন্য box widget
     ব্যবহার করতে সাহায্য করে।

📌 Widget type:
   - SliverToBoxAdapter একটি SingleChildRenderObjectWidget।
   - এটি RenderSliverToBoxAdapter তৈরি করে।

📌 Constraints:
   - Vertical CustomScrollView-এ child-এর width viewport অনুযায়ী bounded থাকে,
     কিন্তু height main axis-এ unbounded হতে পারে।
   - Horizontal CustomScrollView-এ child-এর height bounded এবং width unbounded হতে পারে।
   - Child-এর size তার নিজস্ব content/constraints অনুযায়ী নির্ধারিত হয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. child optional; default null।
   2. key optional।
   3. একটিমাত্র box child গ্রহণ করে।
   4. একাধিক child দরকার হলে child-এর মধ্যে Column/Row/Wrap ব্যবহার করা যায়।
   5. অনেক repeated child-এর জন্য একাধিক SliverToBoxAdapter না দিয়ে SliverList বা
      SliverGrid ব্যবহার করো।
   6. SliverToBoxAdapter নিজে lazy item builder নয়; repeated content-এর জন্য
      SliverChildBuilderDelegate উপযোগী।

📌 শেখার লক্ষ্য:
   - Box widget ও sliver-এর পার্থক্য বোঝা।
   - Normal widget-কে CustomScrollView-তে যুক্ত করা।
   - SliverToBoxAdapter ও SliverList-এর উপযুক্ত ব্যবহার নির্ধারণ করা।
   - Scroll-axis constraints বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SLIVERTOBOXADAPTER
================================================================================

SliverToBoxAdapter({
  Key? key,
  Widget? child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. child
   - Type: Widget?
   - Default: null
   - CustomScrollView-এর মধ্যে render করার normal box widget।
   - null হলে empty sliver তৈরি হয়।

================================================================================
🇧🇩 4.1 RENDERSLIVERTOBOXADAPTER – RELATED RENDER OBJECT
================================================================================

📌 RenderSliverToBoxAdapter:
   - SliverToBoxAdapter-এর render object।
   - Box child-এর size ও constraints ব্যবহার করে sliver geometry তৈরি করে।
   - এটি সাধারণত Flutter framework internally manage করে; application code-এ
     সরাসরি instantiate করার প্রয়োজন নেই।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CustomScrollView
   - SliverToBoxAdapter-সহ sliver widgets এক viewport-এ scroll করে।

2. SliverList
   - Repeated box children lazyভাবে render করে।

3. SliverGrid
   - Box children-কে grid layout-এ render করে।

4. SliverPadding
   - Sliver-এর চারপাশে padding যোগ করে।

5. SliverFillRemaining
   - Viewport-এর remaining area fill করে।

6. Padding
   - Box child-এর চারপাশে inset যোগ করে।

7. RenderSliverToBoxAdapter
   - SliverToBoxAdapter-এর render object।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Text as sliver

SliverToBoxAdapter(
  child: const Padding(
    padding: EdgeInsets.all(16),
    child: Text('Welcome to the page'),
  ),
);

📌 B. Card as sliver

SliverToBoxAdapter(
  child: Card(
    child: ListTile(
      title: const Text('Profile card'),
      onTap: () {},
    ),
  ),
);

📌 C. Multiple box widgets inside one adapter

SliverToBoxAdapter(
  child: Column(
    children: const [
      Text('First box child'),
      SizedBox(height: 12),
      Text('Second box child'),
    ],
  ),
);

📌 D. Header and list in one scroll view

CustomScrollView(
  slivers: [
    SliverToBoxAdapter(
      child: Container(
        height: 160,
        color: Colors.teal,
        child: const Center(child: Text('Header')),
      ),
    ),
    SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => ListTile(title: Text('Item $index')),
        childCount: 30,
      ),
    ),
  ],
);

📌 E. Repeated content – prefer SliverList

SliverList(
  delegate: SliverChildBuilderDelegate(
    (context, index) => ListTile(title: Text('Item $index')),
    childCount: 100,
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SliverToBoxAdapter
- RenderSliverToBoxAdapter
- CustomScrollView
- SliverList
- SliverGrid
- SliverPadding
- SliverFillRemaining
- Padding
- Container
- Card
- Column
- Row
- Wrap

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Add a Text widget using SliverToBoxAdapter.
2. Add a Container with fixed height.
3. Add a Card with ListTile.
4. Place multiple box widgets inside one Column child.
5. Combine SliverToBoxAdapter with SliverList.
6. Combine SliverToBoxAdapter with SliverGrid.
7. Compare SliverToBoxAdapter with SliverList.
8. Test a vertical and horizontal CustomScrollView.
9. Observe the child's constraints in the scroll direction.
10. Decide when repeated content should use SliverList instead.

================================================================================
*/
