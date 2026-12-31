import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const RenderSliverPracticeApp());

class RenderSliverPracticeApp extends StatelessWidget {
  const RenderSliverPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: CustomScrollView(
          slivers: [
            const SliverAppBar(
              pinned: true,
              expandedHeight: 160,
              flexibleSpace: FlexibleSpaceBar(
                title: Text('RenderSliver Practice'),
                background: ColoredBox(color: Colors.teal),
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text('Sliver-based scroll layout'),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => ListTile(
                  leading: CircleAvatar(child: Text('$index')),
                  title: Text('Sliver item $index'),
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

1. CustomScrollView একটি viewport তৈরি করে, যা Sliver widgets layout করে।
2. SliverAppBar একটি header sliver তৈরি করে।
3. SliverToBoxAdapter একটি normal box widget-কে sliver sequence-এ যুক্ত করে।
4. SliverList lazy child creation-এর মাধ্যমে list items render করে।
5. এই widgets-এর নিচে RenderSliver-based render objects কাজ করে।
6. Viewport প্রতিটি RenderSliver-কে SliverConstraints দেয়।
7. প্রতিটি RenderSliver layout শেষে SliverGeometry ফেরত দেয়।

📌 Simplified mapping:
   SliverAppBar         → RenderSliverAppBar
   SliverToBoxAdapter   → RenderSliverToBoxAdapter
   SliverList           → RenderSliverList

================================================================================
🇧🇩 3. LEARNING TOPIC – RENDERSLIVER
================================================================================

📌 RenderSliver কী?
   - RenderObject-এর subclass, যা viewport-based sliver layout protocol implement করে।
   - Scrollable viewport-এর মধ্যে content কতটা scroll, paint ও cache হবে তা নির্ধারণ করে।
   - CustomScrollView, NestedScrollView ও অন্যান্য sliver viewport-এ ব্যবহৃত হয়।

📌 Box protocol বনাম Sliver protocol:
   - RenderBox: BoxConstraints গ্রহণ করে এবং Size ফেরত দেয়।
   - RenderSliver: SliverConstraints গ্রহণ করে এবং SliverGeometry ফেরত দেয়।
   - RenderSliver-এর layout output সাধারণ width/height Size নয়; scroll/paint extent data।

📌 Sliver layout flow:
   1. Viewport scroll position ও available area হিসাব করে।
   2. SliverConstraints প্রতিটি sliver-এ পাঠায়।
   3. RenderSliver performLayout() চালায়।
   4. RenderSliver geometry সেট করে।
   5. Viewport geometry ব্যবহার করে scroll extent, paint ও cache area হিসাব করে।

📌 শেখার লক্ষ্য:
   - RenderSliver ও RenderBox-এর পার্থক্য বোঝা।
   - SliverConstraints-এর role বোঝা।
   - SliverGeometry-এর গুরুত্বপূর্ণ values বোঝা।
   - Sliver viewport-এর সঙ্গে RenderSliver-এর coordination বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – RENDERSLIVER
================================================================================

📌 RenderSliver:
   - Abstract RenderObject subclass।
   - সাধারণত SliverRenderObjectWidget-এর মাধ্যমে তৈরি হয়।
   - নিজে direct instantiate করা যায় না।

📌 Important properties:

1. constraints → SliverConstraints
   - Viewport থেকে পাওয়া current sliver constraints।

2. geometry → SliverGeometry?
   - performLayout() শেষে sliver-এর layout result।
   - Layout-এর আগে null থাকতে পারে।

3. parentData → ParentData?
   - Parent viewport/sliver-এর জন্য child-specific metadata।

4. centerOffsetAdjustment → double
   - Center-based viewport layout-এ sliver-এর center adjustment।

================================================================================
🇧🇩 4.1 SLIVERCONSTRAINTS – IMPORTANT PROPERTIES
================================================================================

1. axisDirection → AxisDirection
   - Main scroll axis-এর direction।

2. growthDirection → GrowthDirection
   - Sliver-এর growth direction।

3. userScrollDirection → ScrollDirection
   - User কোন দিকে scroll করছে।

4. scrollOffset → double
   - Sliver-এর start থেকে current scroll offset।

5. precedingScrollExtent → double
   - আগের sliver-গুলোর মোট scroll extent।

6. overlap → double
   - আগের sliver-এর paint overlap amount।

7. remainingPaintExtent → double
   - Viewport-এ paint করার জন্য বাকি extent।

8. crossAxisExtent → double
   - Cross-axis available extent।

9. crossAxisDirection → AxisDirection
   - Cross-axis direction।

10. viewportMainAxisExtent → double
    - Viewport-এর main-axis extent।

11. remainingCacheExtent → double
    - Cache/layout-এর জন্য available remaining extent।

12. cacheOrigin → double
    - Cache region-এর scroll offset origin।

================================================================================
🇧🇩 4.2 SLIVERGEOMETRY – IMPORTANT PROPERTIES
================================================================================

1. scrollExtent → double
   - Sliver-এর total scroll extent।

2. paintExtent → double
   - Current viewport-এ কতটা paint হবে।

3. layoutExtent → double
   - পরবর্তী sliver-এর layout position নির্ধারণে কতটা extent consume হবে।

4. maxPaintExtent → double
   - Sliver-এর maximum paint extent।

5. maxScrollObstructionExtent → double
   - Pinned sliver viewport-এর কতটা obstruct করতে পারে।

6. hitTestExtent → double
   - Hit testing-এর জন্য extent।

7. cacheExtent → double
   - Cache region-এ কতটা extent রাখা হবে।

8. scrollOffsetCorrection → double?
   - Viewport-কে scroll offset correction করতে বলে।

9. hasVisualOverflow → bool
   - Sliver-এর visual content paint bounds-এর বাইরে যেতে পারে কি না।

10. visible → bool
    - Sliver visible কি না।

================================================================================
🇧🇩 4.3 RENDERSLIVER – IMPORTANT METHODS
================================================================================

1. performLayout() → void
   - SliverConstraints ব্যবহার করে layout হিসাব করে।
   - geometry property সেট করে।

2. paint(PaintingContext context, Offset offset) → void
   - Sliver-এর visual content paint করে।

3. hitTest(
     SliverHitTestResult result, {
       required double mainAxisPosition,
       required double crossAxisPosition,
     }
   ) → bool
   - Sliver coordinate-এ pointer hit test করে।

4. hitTestChildren(
     SliverHitTestResult result, {
       required double mainAxisPosition,
       required double crossAxisPosition,
   }) → bool
   - Child sliver/render objects-এর hit test করে।

5. applyPaintTransform(
     RenderObject child,
     Matrix4 transform,
   ) → void
   - Child-এর paint transform apply করে।

6. childMainAxisPosition(RenderObject child) → double (protected)
   - Main axis-এ child-এর position নির্ধারণ করে।

7. childCrossAxisPosition(RenderObject child) → double (protected)
   - Cross axis-এ child-এর position নির্ধারণ করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. RenderObject
   - RenderSliver-এর base class।

2. RenderBox
   - Box layout protocol implement করে।

3. SliverConstraints
   - Viewport থেকে sliver-এ পাঠানো layout input।

4. SliverGeometry
   - RenderSliver-এর layout output।

5. SliverMultiBoxAdaptorParentData
   - Multi-box sliver-এর child layout metadata।

6. RenderSliverList
   - Lazy linear list layout করে।

7. RenderSliverGrid
   - Lazy grid layout করে।

8. RenderSliverToBoxAdapter
   - Single RenderBox-কে sliver হিসেবে host করে।

9. RenderViewport
   - Sliver layout ও scroll position coordinate করে।

10. CustomScrollView
    - Sliver widgets-এর viewport তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Observe sliver constraints
   - Custom RenderSliver-এর performLayout()-এ constraints values inspect করো।
   - scrollOffset, remainingPaintExtent ও crossAxisExtent observe করো।

📌 B. Observe sliver geometry
   - geometry.scrollExtent ও geometry.paintExtent-এর পার্থক্য বোঝো।
   - Pinned SliverAppBar-এর maxScrollObstructionExtent observe করো।

📌 C. Box-to-sliver adapter
   - SliverToBoxAdapter একটি RenderBox child-কে sliver viewport-এ যুক্ত করে।

📌 D. Sliver list/grid
   - RenderSliverList ও RenderSliverGrid lazy child creation করে।
   - Viewport-এর বাইরে থাকা child সবসময় তৈরি/paint হয় না।

📌 E. Custom sliver
   - RenderSliver subclass তৈরি করে performLayout() implement করতে হয়।
   - geometry valid না হলে viewport layout/scroll behavior ভুল হতে পারে।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- RenderSliver
- RenderObject
- RenderBox
- SliverConstraints
- SliverGeometry
- SliverHitTestResult
- RenderViewport
- RenderSliverList
- RenderSliverGrid
- RenderSliverToBoxAdapter
- SliverAppBar
- SliverList
- SliverGrid
- CustomScrollView
- SliverMultiBoxAdaptorParentData

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect its sliver render objects.
2. Compare RenderSliver and RenderBox.
3. Read SliverConstraints.scrollOffset.
4. Compare remainingPaintExtent and remainingCacheExtent.
5. Read SliverGeometry.scrollExtent and paintExtent.
6. Inspect a pinned SliverAppBar geometry.
7. Compare RenderSliverList and RenderSliverGrid.
8. Explain how SliverToBoxAdapter bridges box and sliver protocols.
9. Create a simple custom RenderSliver and set valid geometry.
10. Inspect sliver layout using Flutter DevTools.

================================================================================
*/
