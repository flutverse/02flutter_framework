import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SliverFillViewportPracticeApp());

class SliverFillViewportPracticeApp extends StatelessWidget {
  const SliverFillViewportPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverFillViewport(
              viewportFraction: 1.0,
              delegate: SliverChildBuilderDelegate(
                (context, index) => Container(
                  color: index.isEven
                      ? Colors.teal
                      : Colors.teal.shade200,
                  alignment: Alignment.center,
                  child: Text(
                    'Page ${index + 1}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                    ),
                  ),
                ),
                childCount: 4,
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
2. SliverFillViewport child-দের main-axis extent viewport size-এর fraction অনুযায়ী দেয়।
3. viewportFraction: 1.0 হলে প্রতিটি child viewport-এর পুরো main-axis extent নেয়।
4. SliverChildBuilderDelegate page-like child on demand তৈরি করে।
5. childCount: 4 মোট child সংখ্যা নির্ধারণ করে।
6. প্রতিটি child-এর background color index অনুযায়ী পরিবর্তিত হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SLIVERFILLVIEWPORT
================================================================================

📌 SliverFillViewport-এর কাজ:
   - Sliver child-দের main-axis extent viewport-এর নির্দিষ্ট fraction করে।
   - viewportFraction 1.0 হলে প্রতিটি child এক viewport extent নেয়।
   - Page-like full-screen section বা carousel-style sliver content তৈরিতে ব্যবহার হয়।

📌 Widget type:
   - SliverFillViewport একটি SliverMultiBoxAdaptorWidget।
   - RenderSliverFillViewport তৈরি করে।
   - Child creation-এর জন্য SliverChildDelegate প্রয়োজন।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. delegate required।
   2. viewportFraction default 1.0।
   3. padEnds default true।
   4. viewportFraction 1.0 হলে প্রতিটি child পুরো viewport main-axis extent নেয়।
   5. viewportFraction 1.0-এর কম হলে child ছোট হয় এবং একাধিক child এক viewport-এ
      আংশিকভাবে দেখা যেতে পারে।
   6. padEnds true হলে first/last child-এর আগে/পরে padding যোগ করে তাদের center করতে পারে।
   7. এটি নিজে PageController বা page snapping behavior দেয় না; PageView ব্যবহার করলে
      page controller ও snapping পাওয়া যায়।

📌 Axis:
   - Vertical CustomScrollView-এ child height viewport fraction অনুযায়ী হয়।
   - Horizontal CustomScrollView-এ child width viewport fraction অনুযায়ী হয়।

📌 শেখার লক্ষ্য:
   - Viewport fraction বোঝা।
   - Full-viewport sliver child তৈরি করা।
   - padEnds-এর কাজ বোঝা।
   - SliverFillViewport ও PageView তুলনা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SLIVERFILLVIEWPORT
================================================================================

SliverFillViewport({
  Key? key,
  required SliverChildDelegate delegate,
  double viewportFraction = 1.0,
  bool padEnds = true,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. delegate
   - Type: SliverChildDelegate
   - Required।
   - Child creation, count, keep-alive ও semantic behavior নির্ধারণ করে।

3. viewportFraction
   - Type: double
   - Default 1.0।
   - প্রতিটি child viewport-এর কত fraction main-axis extent নেবে তা নির্ধারণ করে।
   - Positive value হতে হবে।

4. padEnds
   - Type: bool
   - Default true।
   - viewportFraction 1.0-এর কম হলে first ও last child-এর পাশে padding যোগ করে,
     যাতে start/end অবস্থায় child center-এ থাকে।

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
   - Default null; total child count নির্ধারণ করে।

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

1. PageView
   - Page-based scrollable widget; PageController ও page snapping support করে।

2. CustomScrollView
   - এক viewport-এ একাধিক sliver combine করে।

3. SliverFillRemaining
   - Remaining viewport space fill করে।

4. SliverList
   - Variable extent sliver list তৈরি করে।

5. SliverChildDelegate
   - Sliver child creation strategy-এর base class।

6. SliverChildBuilderDelegate
   - Builder callback দিয়ে child on demand তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Full viewport children

SliverFillViewport(
  delegate: SliverChildListDelegate(
    const [
      ColoredBox(color: Colors.teal),
      ColoredBox(color: Colors.teal),
      ColoredBox(color: Colors.teal),
    ],
  ),
);

📌 B. Partial viewport children

SliverFillViewport(
  viewportFraction: 0.8,
  delegate: SliverChildBuilderDelegate(
    (context, index) => Card(
      child: Center(child: Text('Page $index')),
    ),
    childCount: 10,
  ),
);

📌 C. Disable end padding

SliverFillViewport(
  viewportFraction: 0.8,
  padEnds: false,
  delegate: SliverChildBuilderDelegate(
    (context, index) => Card(child: Center(child: Text('$index'))),
    childCount: 10,
  ),
);

📌 D. Horizontal viewport sliver

CustomScrollView(
  scrollDirection: Axis.horizontal,
  slivers: [
    SliverFillViewport(
      viewportFraction: 0.9,
      delegate: SliverChildBuilderDelegate(
        (context, index) => Card(child: Center(child: Text('Page $index'))),
        childCount: 8,
      ),
    ),
  ],
);

📌 E. Compare with PageView
   - SliverFillViewport: CustomScrollView-এর একটি sliver; নিজস্ব page controller নেই।
   - PageView: page-based scrollable widget; PageController ও pageSnapping support করে।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SliverFillViewport
- RenderSliverFillViewport
- SliverChildDelegate
- SliverChildBuilderDelegate
- SliverChildListDelegate
- CustomScrollView
- PageView
- PageController
- SliverFillRemaining

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create four full-viewport sliver children.
2. Change viewportFraction to 0.8.
3. Compare padEnds true and false.
4. Create a horizontal SliverFillViewport.
5. Use SliverChildListDelegate for a small static page list.
6. Use SliverChildBuilderDelegate for a large page list.
7. Compare SliverFillViewport with PageView.
8. Combine SliverAppBar with SliverFillViewport.
9. Observe how viewport size affects child extent.
10. Build a full-screen onboarding section using SliverFillViewport.

================================================================================
*/
