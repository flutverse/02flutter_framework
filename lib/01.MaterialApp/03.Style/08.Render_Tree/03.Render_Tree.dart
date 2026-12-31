import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const RenderTreePracticeApp());

class RenderTreePracticeApp extends StatelessWidget {
  const RenderTreePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Render Tree Practice')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: DecoratedBox(
              decoration: BoxDecoration(color: Colors.teal.shade700),
              child: const Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'Render Object Tree',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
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

1. Widget configuration থেকে framework সংশ্লিষ্ট Element তৈরি/আপডেট করে।
2. RenderObjectWidget যেমন Padding, DecoratedBox ও Text সংশ্লিষ্ট RenderObject তৈরি করে।
3. Center/Align-এর মতো widget layout-এর জন্য RenderObject configuration তৈরি করে।
4. RenderObject tree layout constraints propagate করে এবং size নির্ধারণ করে।
5. Paint phase-এ RenderObject Canvas-এ visual output paint করে।
6. Hit testing pointer position কোন RenderObject-এ পড়েছে তা খুঁজে বের করে।
7. Widget Tree-এর সব node Render Tree-তে আলাদা node তৈরি করে না।

📌 Simplified relationship:

Widget Tree
    │
    ▼
Element Tree
    │
    ▼
RenderObject Tree
    ├── Layout
    ├── Paint
    └── Hit Testing

================================================================================
🇧🇩 3. LEARNING TOPIC – RENDER TREE
================================================================================

📌 Render Tree কী?
   - Flutter-এর RenderObject instances-এর hierarchy।
   - এটি UI-এর geometry, layout, painting ও hit-testing behavior পরিচালনা করে।
   - RenderObject tree Element tree-এর মাধ্যমে তৈরি ও update হয়।

📌 RenderObject-এর প্রধান দায়িত্ব:
   1. Parent থেকে constraints গ্রহণ করা।
   2. Child-কে layout করা।
   3. নিজের size ও position নির্ধারণ করা।
   4. Canvas-এ paint করা।
   5. Pointer hit testing করা।
   6. প্রয়োজন অনুযায়ী semantics information সরবরাহ করা।

📌 Widget Tree, Element Tree ও Render Tree:
   - Widget Tree: immutable UI configuration।
   - Element Tree: mounted widget instances ও lifecycle।
   - Render Tree: layout/paint/hit-test objects।
   - সব Widget-এর জন্য RenderObject থাকে না।
   - StatelessWidget/StatefulWidget সাধারণত RenderObject তৈরি করে না; তারা child widgets build করে।
   - RenderObjectWidget সংশ্লিষ্ট RenderObject তৈরি/update করে।

📌 RenderObject families:
   - RenderBox: box layout protocol।
   - RenderSliver: viewport/sliver layout protocol।

📌 শেখার লক্ষ্য:
   - RenderObject-এর কাজ বোঝা।
   - Box ও Sliver rendering-এর পার্থক্য বোঝা।
   - Constraints → Size → Paint flow বোঝা।
   - Widget/Element/RenderObject mapping বোঝা।

================================================================================
🇧🇩 4. RENDER TREE – CORE CONCEPTS
================================================================================

1. RenderObject
   - Layout, painting ও hit-testing-এর base class।

2. RenderBox
   - Box constraints ও Size-ভিত্তিক layout model।

3. RenderSliver
   - Viewport-এর সঙ্গে coordinated sliver layout model।

4. ParentData
   - Parent RenderObject child-এর অতিরিক্ত layout/positioning data রাখে।

5. Constraints
   - Parent child-কে কোন size range-এর মধ্যে layout করতে পারবে তা জানায়।

6. Size
   - RenderBox-এর final width ও height।

7. Offset/Position
   - Parent coordinate system-এ child-এর অবস্থান।

8. Painting
   - RenderObject Canvas/Layer-এ visual output আঁকে।

9. Hit Testing
   - Pointer event কোন RenderObject-এর উপর পড়েছে তা নির্ধারণ করে।

================================================================================
🇧🇩 4.1 RENDEROBJECT – COMMON LIFECYCLE/PIPELINE METHODS
================================================================================

1. performLayout()
   - RenderObject-এর layout calculation করে।
   - RenderBox subclass-এ constraints অনুযায়ী size ও child layout নির্ধারণ করে।

2. paint(PaintingContext context, Offset offset)
   - RenderObject-এর visual output paint করে।

3. hitTest(
     BoxHitTestResult result, {
       required Offset position,
     }
   )
   - Box coordinate-এ pointer hit testing করে।

4. markNeedsLayout()
   - Layout আবার করতে হবে বলে RenderObject-কে mark করে।

5. markNeedsPaint()
   - Repaint প্রয়োজন বলে RenderObject-কে mark করে।

6. markNeedsSemanticsUpdate()
   - Semantics update প্রয়োজন বলে mark করে।

📌 performLayout(), paint() ও markNeeds... হলো low-level RenderObject lifecycle/pipeline API।
   hitTest() এখানে RenderBox-এর signature; RenderObject-এর সব subclass একই hit-test signature ব্যবহার করে না।
   সাধারণ UI development-এ এগুলো সরাসরি call করার প্রয়োজন হয় না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. RenderObject
   - Render tree node-এর base class।

2. RenderBox
   - Box layout model implement করে।

3. RenderSliver
   - Sliver layout model implement করে।

4. BoxConstraints
   - RenderBox-এর min/max width/height constraints।

5. SliverConstraints
   - RenderSliver-এর viewport/layout constraints।

6. ParentData
   - Parent-child layout metadata রাখে।

7. PaintingContext
   - RenderObject painting operations coordinate করে।

8. PipelineOwner
   - Layout, compositing bits, paint ও semantics pipeline manage করে।

9. Layer
   - Compositing tree-এর visual layer।

10. RenderView
    - Render tree-এর root-side view object।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Inspect render objects
   - Flutter DevTools Widget Inspector থেকে Render Tree view inspect করো।
   - Widget Tree ও Render Tree-এর node count তুলনা করো।

📌 B. Compare layout widgets
   - Center, Padding, SizedBox ও DecoratedBox-এর render behavior observe করো।

📌 C. Box vs Sliver
   - ListView-এর RenderSliver-based viewport এবং Column-এর RenderBox layout compare করো।

📌 D. Constraints
   - LayoutBuilder দিয়ে incoming BoxConstraints print করো।
   - বিভিন্ন parent-এর মধ্যে child রাখলে constraints কীভাবে বদলায় observe করো।

📌 E. RepaintBoundary
   - RepaintBoundary একটি render boundary তৈরি করে, যা repaint isolation/caching-এ সাহায্য করতে পারে।
   - এটি সবসময় performance improve করে না; DevTools দিয়ে repaint behavior measure করো।

📌 F. Performance
   - Debug mode-এর visual debugging feature ব্যবহার করো।
   - Profile mode-এ frame timing ও repaint behavior পরীক্ষা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- RenderObject
- RenderBox
- RenderSliver
- RenderView
- ParentData
- BoxConstraints
- SliverConstraints
- PaintingContext
- PipelineOwner
- Layer
- RepaintBoundary
- RenderObjectWidget
- CustomPaint
- CustomPainter
- LayoutBuilder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect its Render Tree.
2. Compare Widget Tree, Element Tree and Render Tree.
3. Identify RenderBox objects created by the example.
4. Compare a Column with a ListView.
5. Use LayoutBuilder to print BoxConstraints.
6. Explain how constraints become a RenderBox size.
7. Inspect ParentData in a Row or Stack.
8. Observe repaint behavior with RepaintBoundary.
9. Find a RenderSliver in a CustomScrollView.
10. Explain layout, paint and hit testing in your own words.

================================================================================
*/
