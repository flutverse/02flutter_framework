import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const PipelinePhasesPracticeApp());

class PipelinePhasesPracticeApp extends StatelessWidget {
  const PipelinePhasesPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: PipelinePhasesPage(),
    );
  }
}

class PipelinePhasesPage extends StatefulWidget {
  const PipelinePhasesPage({super.key});

  @override
  State<PipelinePhasesPage> createState() => _PipelinePhasesPageState();
}

class _PipelinePhasesPageState extends State<PipelinePhasesPage> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pipeline Phases Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
              width: _expanded ? 240 : 120,
              height: _expanded ? 160 : 100,
              decoration: BoxDecoration(
                color: _expanded ? Colors.teal : Colors.teal.shade700,
                borderRadius: BorderRadius.circular(_expanded ? 28 : 8),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Frame update',
                style: TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () {
                setState(() => _expanded = !_expanded);
              },
              child: const Text('Animate'),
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

1. Button press setState() call করে State-কে dirty mark করে।
2. Framework পরবর্তী frame schedule করে।
3. Build phase-এ dirty Element rebuild হয় এবং AnimatedContainer-এর নতুন configuration
   তৈরি হয়।
4. AnimatedContainer নতুন width, height, color ও radius-এ transition শুরু করে।
5. Animation value পরিবর্তনের সঙ্গে প্রয়োজনীয় frame schedule হয়।
6. Layout phase-এ affected RenderObject নতুন constraints/size হিসাব করে।
7. Paint phase-এ changed visual output paint হয়।
8. Compositing phase layer tree engine-এ submit করে frame display হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – FLUTTER FRAME PIPELINE PHASES
================================================================================

📌 Frame Pipeline কী?
   - Flutter একটি frame তৈরি করতে build, layout, paint ও related rendering work নির্দিষ্ট
     order-এ সম্পন্ন করে।
   - Scheduler ও rendering pipeline dirty work track করে; প্রয়োজনীয় phase execute হয়।
   - সব frame-এ প্রতিটি RenderObject আবার build/layout/paint হয় না; শুধু প্রয়োজনীয় dirty
     subtree/process update হয়।

📌 Frame-এর প্রধান phases:
   1. Build
   2. Layout
   3. Compositing bits update
   4. Paint
   5. Compositing
   6. Semantics
   7. Widget tree finalization

📌 Animation:
   - Frame-এর আগে scheduler transient callbacks/Ticker animation values update করতে পারে।
   - Animation value change হলে listener/build/layout/paint-এর প্রয়োজন অনুযায়ী নতুন frame schedule হয়।

📌 শেখার লক্ষ্য:
   - Build, layout ও paint-এর পার্থক্য বোঝা।
   - Dirty Element/RenderObject ধারণা বোঝা।
   - Frame scheduling ও animation-এর সম্পর্ক বোঝা।
   - Compositing ও semantics phase-এর কাজ বোঝা।

================================================================================
🇧🇩 4. FRAME PIPELINE – PHASE OVERVIEW
================================================================================

1. Animation / transient callbacks
   - Scheduler frame-এর শুরুতে registered transient callbacks চালায়।
   - Ticker/AnimationController নতুন animation value তৈরি করতে পারে।
   - এটি WidgetsBinding.drawFrame-এর সাতটি rendering phase-এর আগে ঘটে।

2. Build phase
   - Dirty Element rebuild হয়।
   - Widget configuration update হয়।
   - WidgetsBinding/BuildOwner build scope পরিচালনা করে।

3. Layout phase
   - Dirty RenderObject layout হয়।
   - Parent constraints child-এ propagate হয়।
   - RenderBox size ও position নির্ধারিত হয়।
   - PipelineOwner.flushLayout() layout work flush করে।

4. Compositing bits phase
   - RenderObject subtree-তে compositing প্রয়োজন কি না update হয়।
   - PipelineOwner.flushCompositingBits() কাজটি করে।

5. Paint phase
   - Dirty RenderObject painting operations record করে।
   - Layer tree update হয়।
   - PipelineOwner.flushPaint() paint work flush করে।

6. Compositing phase
   - Layer tree scene-এ composite হয়।
   - RenderView/RendererBinding frame engine-এ submit করে।

7. Semantics phase
   - Accessibility semantics tree update হয়।
   - PipelineOwner.flushSemantics() semantics work flush করে।

8. Finalization
   - BuildOwner.finalizeTree() removed Elements unmount/dispose করার final cleanup করে।
   - এটি frame lifecycle-এর finalization step।

================================================================================
🇧🇩 4.1 BUILD PHASE
================================================================================

📌 Main responsibilities:
   - Dirty Element rebuild করা।
   - build() থেকে নতুন Widget configuration তৈরি করা।
   - পুরোনো/new Widget compatibility অনুযায়ী Element update/reuse করা।

📌 Common triggers:
   - setState()
   - InheritedWidget dependency update
   - Parent widget rebuild
   - Listenable/animation-driven builder rebuild

📌 Important:
   - build() call মানেই সব RenderObject repaint হবে এমন নয়।
   - Framework প্রয়োজন অনুযায়ী পরের phase dirty mark করে।

================================================================================
🇧🇩 4.2 LAYOUT AND PAINT PHASE
================================================================================

📌 Layout:
   - Parent → child constraints পাঠায়।
   - Child → নিজের size ফেরত দেয়।
   - Parent child position নির্ধারণ করে।

📌 Paint:
   - RenderObject visual commands record করে।
   - Paint phase layout-এর পরে চলে।
   - শুধু paint dirty হলে build/layout পুনরায় প্রয়োজন নাও হতে পারে।

📌 RepaintBoundary:
   - আলাদা repaint layer boundary তৈরি করতে পারে।
   - এটি layout boundary নয়।
   - অপ্রয়োজনীয়ভাবে ব্যবহার করলে layer/memory overhead বাড়তে পারে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. SchedulerBinding
   - Frame scheduling ও scheduler callbacks পরিচালনা করে।

2. Ticker
   - Frame tick-এর সঙ্গে animation update করে।

3. AnimationController
   - Animation value ও lifecycle পরিচালনা করে।

4. WidgetsBinding
   - Widget framework-এর frame processing পরিচালনা করে।

5. BuildOwner
   - Dirty Element build ও tree finalization পরিচালনা করে।

6. PipelineOwner
   - Layout, compositing bits, paint ও semantics pipeline পরিচালনা করে।

7. RenderObject
   - Layout, paint ও hit testing-এর base class।

8. RenderView
   - Render tree-এর root-side view object; scene composition-এ অংশ নেয়।

9. RepaintBoundary
   - Repaint isolation/layer boundary তৈরি করে।

10. SemanticsOwner
    - Semantics tree manage করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Observe build calls

class BuildLogExample extends StatelessWidget {
  const BuildLogExample({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('Build phase: BuildLogExample');
    return const Text('Build logging');
  }
}

📌 B. Observe layout constraints

LayoutBuilder(
  builder: (context, constraints) {
    debugPrint('Constraints: $constraints');
    return const SizedBox(width: 100, height: 60);
  },
);

📌 C. Observe animation
   - AnimatedContainer duration পরিবর্তন করে frame transition observe করো।
   - DevTools Performance view-এ frame timeline inspect করো।

📌 D. Debug repaint
   - MaterialApp-এর debugShowMaterialGrid বা debugRepaintRainbowEnabled-এর মতো debug tools
     সম্পর্কে জানো।
   - Debug-only flags ব্যবহার করার আগে সংশ্লিষ্ট API documentation দেখো।

📌 E. Important distinction
   - Build: Widget configuration।
   - Layout: Geometry/size।
   - Paint: Drawing commands।
   - Compositing: Layer composition।
   - Semantics: Accessibility representation।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SchedulerBinding
- WidgetsBinding
- BuildOwner
- PipelineOwner
- RenderObject
- RenderBox
- RenderSliver
- RenderView
- Ticker
- AnimationController
- RepaintBoundary
- SemanticsOwner
- AnimatedContainer
- LayoutBuilder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and animate the container.
2. Explain which state change triggers the build phase.
3. Use debugPrint() inside build() and observe rebuilds.
4. Use LayoutBuilder to inspect incoming constraints.
5. Compare build and layout phases.
6. Compare layout and paint phases.
7. Observe animation ticks in Flutter DevTools.
8. Inspect a frame using the Performance view.
9. Compare repaint behavior with and without RepaintBoundary.
10. Explain all frame phases in order.

================================================================================
*/
