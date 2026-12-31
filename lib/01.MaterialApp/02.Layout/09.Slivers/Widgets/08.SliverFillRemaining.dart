import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SliverFillRemainingPracticeApp());

class SliverFillRemainingPracticeApp extends StatelessWidget {
  const SliverFillRemainingPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: CustomScrollView(
          slivers: [
            const SliverAppBar(
              title: Text('SliverFillRemaining Practice'),
              pinned: true,
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => ListTile(title: Text('Item $index')),
                childCount: 3,
              ),
            ),
            SliverFillRemaining(
              hasScrollBody: false,
              child: Container(
                color: Colors.teal.shade100,
                alignment: Alignment.center,
                child: const Text('Fills the remaining viewport space'),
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
3. SliverList তিনটি list item তৈরি করে।
4. SliverFillRemaining বাকি viewport space-এর জন্য child layout করে।
5. hasScrollBody: false non-scrollable child-কে remaining space fill করতে দেয়।
6. Container remaining area-তে center aligned text দেখায়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SLIVERFILLREMAINING
================================================================================

📌 SliverFillRemaining-এর কাজ:
   - CustomScrollView-এর remaining viewport space-এ একটি child layout করে।
   - Short content-এর পর footer, empty state বা full-height message দেখাতে উপযোগী।

📌 Widget type:
   - SliverFillRemaining একটি SingleChildRenderObjectWidget।
   - এটি child ও hasScrollBody অনুযায়ী উপযুক্ত render sliver তৈরি করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. child optional; default null।
   2. hasScrollBody default true।
   3. fillOverscroll default false।
   4. hasScrollBody true হলে child scrollable content হিসেবে বিবেচিত হয়।
   5. hasScrollBody false হলে non-scrollable child remaining viewport space fill করে।
   6. Preceding slivers viewport-এর অধিকাংশ/পুরোটা consume করলে remaining space কমে
      যেতে পারে; তখন child স্বাভাবিকভাবে অতিরিক্ত scroll extent নিতে পারে।
   7. fillOverscroll true হলে supported overscroll behavior-এ child overscroll area
      পর্যন্ত fill করতে পারে।

📌 hasScrollBody নির্বাচন:
   - Inner ListView/CustomScrollView-এর মতো scrollable child হলে true (default)।
   - Static footer, empty state বা centered message হলে false।

📌 শেখার লক্ষ্য:
   - Remaining viewport space fill করা।
   - hasScrollBody true/false-এর পার্থক্য বোঝা।
   - Empty state ও footer layout তৈরি করা।
   - Overscroll fill behavior বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SLIVERFILLREMAINING
================================================================================

SliverFillRemaining({
  Key? key,
  Widget? child,
  bool hasScrollBody = true,
  bool fillOverscroll = false,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. child
   - Type: Widget?
   - Default: null
   - Remaining viewport space-এ layout করা widget।

3. hasScrollBody
   - Type: bool
   - Default true।
   - Child-এর নিজস্ব scroll body আছে কি না নির্ধারণ করে।
   - false হলে non-scrollable child remaining space fill করে।

4. fillOverscroll
   - Type: bool
   - Default false।
   - Overscroll area-তেও child fill করবে কি না নির্ধারণ করে।
   - hasScrollBody false configuration-এ প্রাসঙ্গিক।

================================================================================
🇧🇩 4.1 SLIVERFILLREMAINING – LAYOUT MODES
================================================================================

1. hasScrollBody: true
   - Child scrollable content হতে পারে।
   - Remaining viewport extent-এর বাইরে child-এর scroll extent থাকতে পারে।
   - Nested scrollable child-এর জন্য উপযোগী।

2. hasScrollBody: false
   - Child non-scrollable content।
   - Remaining viewport space fill করার জন্য child layout হয়।
   - Footer, empty state ও centered message-এর জন্য উপযোগী।

3. fillOverscroll: true
   - Supported overscroll effect-এর সময় remaining child overscroll region-এও extend করতে পারে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CustomScrollView
   - SliverFillRemaining-সহ sliver widgets এক viewport-এ scroll করে।

2. SliverList
   - Lazy linear list তৈরি করে।

3. SliverToBoxAdapter
   - Normal box widget-কে sliver sequence-এ যুক্ত করে।

4. SliverFillViewport
   - প্রতিটি child-কে viewport-এর নির্দিষ্ট fraction অনুযায়ী layout করে।

5. SliverAppBar
   - Expandable/pinned/floating header তৈরি করে।

6. ListView
   - Scrollable linear list; hasScrollBody true child-এর উদাহরণ।

7. RenderSliverFillRemaining
   - SliverFillRemaining-এর render implementation।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Static footer

SliverFillRemaining(
  hasScrollBody: false,
  child: const Center(child: Text('Footer')),
);

📌 B. Empty state

SliverFillRemaining(
  hasScrollBody: false,
  child: Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        Icon(Icons.inbox_outlined, size: 48),
        SizedBox(height: 12),
        Text('No items found'),
      ],
    ),
  ),
);

📌 C. Scrollable child

SliverFillRemaining(
  hasScrollBody: true,
  child: ListView(
    children: const [
      ListTile(title: Text('Inner item 1')),
      ListTile(title: Text('Inner item 2')),
    ],
  ),
);

📌 D. Fill overscroll

SliverFillRemaining(
  hasScrollBody: false,
  fillOverscroll: true,
  child: const ColoredBox(
    color: Colors.teal,
    child: Center(child: Text('Overscroll background')),
  ),
);

📌 E. Footer after short list

CustomScrollView(
  slivers: [
    SliverList(
      delegate: SliverChildListDelegate(
        const [
          ListTile(title: Text('One')),
          ListTile(title: Text('Two')),
        ],
      ),
    ),
    const SliverFillRemaining(
      hasScrollBody: false,
      child: Center(child: Text('End of content')),
    ),
  ],
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SliverFillRemaining
- RenderSliverFillRemaining
- CustomScrollView
- SliverList
- SliverToBoxAdapter
- SliverFillViewport
- SliverAppBar
- ListView
- Column
- Center

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a static footer using hasScrollBody: false.
2. Create an empty state that fills the remaining viewport.
3. Change hasScrollBody to true and compare behavior.
4. Put a ListView inside SliverFillRemaining.
5. Test with zero, one and many preceding list items.
6. Enable fillOverscroll and test on a bouncing scroll platform.
7. Combine SliverFillRemaining with SliverAppBar.
8. Build a full-height empty search result page.
9. Compare SliverFillRemaining with SliverToBoxAdapter.
10. Choose the correct hasScrollBody value for a footer and for an inner scrollable.

================================================================================
*/
