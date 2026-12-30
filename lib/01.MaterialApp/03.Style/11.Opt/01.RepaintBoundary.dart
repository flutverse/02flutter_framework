import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const RepaintBoundaryPracticeApp());
}

class RepaintBoundaryPracticeApp extends StatelessWidget {
  const RepaintBoundaryPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('RepaintBoundary Widget Practice'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: RepaintBoundary(
            key: const ValueKey('repaint-boundary-demo'),
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Center(
                child: Icon(
                  Icons.speed,
                  size: 80,
                  color: Colors.white,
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
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: RepaintBoundary)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 RepaintBoundary ] ➔ Container ➔ Center ➔ Icon

📌 RepaintBoundary-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - একটি subtree-এর repaint operation কে isolate করা যাতে parent widget rebuild হলে সেটি re-paint না হয়।
   - Rendering performance উন্নত করার জন্য layer boundary তৈরি করা।
   - Complex widget subtree কে একটি окреম layer-এ promote করা।
   - Raster cache ব্যবহারের সুযোগ তৈরি করা (complex UI কে texture হিসেবে cache করা)।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - child: Widget (required) - যে widget subtree কে isolate করা হবে।
   - key: Key? - Optional key for identification and widget tree diffing.

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Repaint Isolation
   - Layer Promotion
   - Raster Cache Integration
   - Performance Optimization
   - Subtree Boundary

4. Child Relationship:
   - RepaintBoundary একটি Single Child Widget (exactly one child required)।
   - এর child property মাধ্যমে nested widget tree accept করে।
   - Child subtree তার নিজস্ব Layer-এ render হয়।

5. State Management:
   - RepaintBoundary নিজে কোনো state manage করে না।
   - এটি RenderRepaintBoundary render object তৈরি করে।
   - Parent rebuild হলে child subtree re-paint হয় না (যদি child-এর কোনো intrinsic change না থাকে)।

6. গুরুত্বপূর্ণ বিষয় (Important Notes):
   - Overuse করলে memory overhead বেড়ে যেতে পারে (প্রতিটি boundary একটি layer তৈরি করে)।
   - Complex static content (maps, charts, heavy graphics) এর জন্য ভালো।
   - RenderRepaintBoundary হলো underlying render object (companion render class)।
   - debugPaintLayerBordersEnabled = true দিয়ে layer boundaries visualize করা যায়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - RepaintBoundary কখন এবং কেন ব্যবহার করা উচিত।
   - Child parameter এর মাধ্যমে widget subtree isolate করা।
   - Layer promotion এবং raster cache-এর সম্পর্ক বোঝা।
   - Performance profiling এ RepaintBoundary-এর প্রভাব দেখা।

================================================================================
🇧🇩 3. REPAINTBOUNDARY – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

RepaintBoundary({
  // 1. child
  // Type: Widget
  // Required: Yes
  // The widget subtree that will be isolated in its own layer.
  // This subtree will not be repainted when ancestors repaint.
  required Widget child,

  // 2. key
  // Type: Key?
  // Default: null
  // Optional key for widget identification and tree diffing.
  // Useful for preserving state when the boundary moves in the tree.
  Key? key,
})

*/
/*
================================================================================
🇧🇩 4. RENDERREPAINTBOUNDARY – COMPANION RENDER OBJECT
================================================================================

RenderRepaintBoundary হলো RepaintBoundary-এর underlying RenderObject class:

RenderRepaintBoundary(
  // 1. child
  // Type: RenderBox?
  // The render object child that will be isolated.
  RenderBox? child,

  // 2. debugLabel
  // Type: String?
  // Default: null
  // Debug label for identifying this boundary in dev tools.
  String? debugLabel,
)

Key RenderRepaintBoundary Properties:
- layer: ContainerLayer? - The layer this boundary creates/owns.
- paintBounds: Rect - The bounding box for painting.
- semanticBounds: Rect - The bounding box for semantics.
- debugNeedsPaint: bool - Whether this boundary needs repainting.
- isRepaintBoundary: bool - Always true for this class.

Methods:
- void markNeedsPaint() - Marks the boundary as needing repaint.
- void dispose() - Cleans up the layer when boundary is removed.
- void attach(PipelineOwner owner) - Attaches to pipeline owner.
- void detach() - Detaches from pipeline owner.

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic RepaintBoundary

RepaintBoundary(
  child: MyComplexStaticWidget(),
)

📌 B. RepaintBoundary with Key (for state preservation)

RepaintBoundary(
  key: const ValueKey('chart-container'),
  child: ExpensiveChartWidget(data: chartData),
)

📌 C. Nested RepaintBoundaries (use sparingly)

RepaintBoundary(
  child: Column(
    children: [
      RepaintBoundary(key: const ValueKey('header'), child: HeaderWidget()),
      RepaintBoundary(key: const ValueKey('list'), child: LongListWidget()),
      RepaintBoundary(key: const ValueKey('footer'), child: FooterWidget()),
    ],
  ),
)

📌 D. RepaintBoundary with CustomPaint (raster cache demo)

RepaintBoundary(
  child: CustomPaint(
    size: const Size(300, 300),
    painter: ComplexChartPainter(data: largeDataset),
  ),
)

📌 E. Performance Overlay to verify

MaterialApp(
  showPerformanceOverlay: true, // Enable to see repaint regions
  checkerboardRasterCacheImages: true, // Visualize cached layers
  checkerboardOffscreenLayers: true, // Visualize offscreen layers
  home: MyApp(),
)

📌 F. Important Related Widgets/Classes:
   - RepaintBoundary
   - RenderRepaintBoundary
   - CustomPaint
   - CustomPainter
   - Layer
   - ContainerLayer
   - PictureLayer
   - PerformanceOverlay

📌 G. Practice Tasks:
   1. Wrap a complex static chart in RepaintBoundary and measure frame time.
   2. Compare repaint behavior with and without RepaintBoundary using PerformanceOverlay.
   3. Use debugPaintLayerBordersEnabled to visualize layer boundaries.
   4. Implement a list where only changed items repaint using keyed RepaintBoundaries.
   5. Test raster cache by enabling checkerboardRasterCacheImages.

================================================================================
*/