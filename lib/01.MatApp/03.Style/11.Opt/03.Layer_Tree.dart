import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const LayerTreePracticeApp());
}

class LayerTreePracticeApp extends StatelessWidget {
  const LayerTreePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Layer Tree Practice'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: RepaintBoundary(
            child: Container(
              width: 240,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  "Render pipeline",
                  style: TextStyle(color: Colors.white),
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
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Layer Tree / RepaintBoundary)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ [ Layer ] ➔ Scaffold ➔ [ Layer ] ➔ Center ➔ [ 🎯 RepaintBoundary / ContainerLayer ] ➔ Container ➔ Center ➔ Text

📌 Layer Tree-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Flutter render pipeline-এ Layer Tree-এর ধারণা ব্যাখ্যা করা।
   - Widget Tree → Element Tree → Render Tree → Layer Tree রূপান্তর দেখানো।
   - RepaintBoundary কীভাবে নতুন layer তৈরি করে তা বোঝা।
   - Paint, Compositing এবং Rasterization এর সম্পর্ক উপলব্ধি করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - RepaintBoundary widget (Layer Tree demonstration এর জন্য):
     - child: Widget (required) - Layer subtree-এর content。
     - key: Key? - Optional widget key।
   - Layer classes (flutter/rendering & flutter/foundation):
     - Layer: abstract base class (সব layers এর মূল)।
     - ContainerLayer: শিশু layers ধারণ করে (RepaintBoundary এর layer)।
     - PictureLayer: রেকর্ড করা picture data ধারণ করে, rasterize হয়।
     - OffsetLayer: child layer এর position offset।
     - ClipPathLayer, ClipRectLayer, OpacityLayer: নির্দিষ্ট effect layer।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Layer Isolation
   - Picture Recording
   - Compositing (GPU)
   - Rasterization (CPU থেকে GPU texture)
   - Painting Optimization

4. Child Relationship:
   - ContainerLayer	child layers (multiple) ধারণ করে।
   - PictureLayer	কোনো child layers নেই (এটি ঢালাকৃতি picture)।
   - RepaintBoundary নিজের ContainerLayer তৈরি করে এবং child RenderObject-কে sনীত ধারণ করে।

5. State Management:
   - Layer নিজে কোনো state maintain করে না।
   - PictureLayer pre-recorded paint operations এর list ধরে।
   - RepaintBoundary এর layer reused হয় যতক্ষণ child repaint না হলে।

6. গুরুত্বপূর্ণ বিষয় (Important Notes):
   - প্রতিটি RepaintBoundary একটি নতুন Container Layer তৈরি করে।
   - Layer Tree GPU তে Composite হয় (engine).
   - Debug এর জন্য debugPaintLayerBordersEnabled = true সেট করা যায়।
   - Too many layers (paint boundaries) performance এর জন্য ক্ষতিকর হতে পারে.
   - Layer Tree inspect করতে: debugPaintLayerBordersEnabled & Performance overlay.

📌 শেখার লক্ষ্য (Learning Objectives):
   - Widget Tree, Element Tree, Render Tree, Layer Tree এর সম্পর্ক।
   - কেন RepaintBoundary একটি layer তৈরি করে।
   - ContainerLayer এবং PictureLayer এর পার্থক্য।
   - Compositing ও rasterization প্রসেস বোঝা।

================================================================================
🇧🇩 3. LAYER – MAIN CLASSES WITH DEFAULT VALUES
================================================================================

Layer(
  // 1. owner
  // Type: PipelineOwner?
  // Default: null
  // The pipeline owner that owns this layer.
  PipelineOwner? owner,

  // 2. debugLabel
  // Type: String?
  // Default: null
  // Label for debugging.
  String? debugLabel,
)

// --- Concrete Layer Classes in the Tree ---

ContainerLayer(
  // child layers প্রতিটি ContainerLayer child list হিসেবে রাখে
  // RepaintBoundary এর main layer
)

PictureLayer(
  // 1. rect
  // Type: Rect
  // Required: Yes
  // The bounds of the picture.
  final Rect rect,

  // 2. picture
  // Type: Picture?
  // Recorded painting commands.
  Picture? picture,

  // 3. isComplex
  // Type: bool
  // Default: false
  // Whether painting is computationally expensive.
  bool isComplex,

  // 4. willChange
  // Type: bool
  // Default: false
  // Whether the picture will be repainted next frame.
  bool willChange,
)

OffsetLayer({
  // 1. offset
  // Type: Offset
  // Default: Offset.zero
  // Shifts child layer position.
  Offset offset,
})

*/
/*
================================================================================
🇧🇩 4. REPAINTBOUNDARY – DEMONSTRATION WIDGET PROPERTIES
================================================================================

RepaintBoundary({
  // 1. child
  // Type: Widget
  // Required: Yes
  // Creates a new ContainerLayer for this subtree.
  required Widget child,

  // 2. key
  // Type: Key?
  // Default: null
  Key? key,
})

// CustomPaint is used for layer demonstration
CustomPaint({
  // painter: CustomPainter
  // size: Size?
  // foregroundPainter: CustomPainter?
  // willChange: bool?
  // isComplex: bool?
})

*/
/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. RepaintBoundary creates a layer

RepaintBoundary(
  child: Container(),
)
// Creates ContainerLayer

📌 B. CustomPaint creates PictureLayer

CustomPaint(
  size: const Size(200, 200),
  painter: MyPainter(),
)
// Creates PictureLayer inside ContainerLayer

📌 C. Nested RepaintBoundaries

RepaintBoundary(
  child: Column(
    children: [
      RepaintBoundary(child: HeaderWidget()),
      RepaintBoundary(child: BodyWidget()),
    ],
  ),
)
// Each boundary = separate layer, enables independent repaint

📌 D. Visualize Layer Borders (debug only)

void main() {
  debugPaintLayerBordersEnabled = true;
  runApp(MyApp());
}

📌 E. Performance Overlay to inspect layers

MaterialApp(
  showPerformanceOverlay: true,
  debugShowCheckedModeBanner: false,
  home: MyApp(),
)

📌 F. Important Related Classes:
   - RepaintBoundary
   - RenderRepaintBoundary
   - Layer
   - ContainerLayer
   - PictureLayer
   - OffsetLayer
   - OpacityLayer
   - ClipPathLayer
   - ClipRectLayer
   - TransformLayer
   - PipelineOwner
   - PictureRecorder

📌 G. Practice Tasks:
   1. Inspect layer tree with debugPaintLayerBordersEnabled in debug mode.
   2. Watch repaint regions using Performance Overlay (shrink-wrap).
   3. Wrap an expensive CustomPaint in RepaintBoundary and verify independent repaint.
   4. Observe nested layers: outer boundary vs inner boundary.
   5. Study how Opacity widgets create OpacityLayer.

================================================================================
*/