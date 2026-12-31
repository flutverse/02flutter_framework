import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const LayerTreePracticeApp());

class LayerTreePracticeApp extends StatelessWidget {
  const LayerTreePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Layer Tree Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const RepaintBoundary(
                child: _StaticLayerContent(
                  color: Colors.teal,
                  label: 'Static subtree',
                ),
              ),
              const SizedBox(height: 24),
              const RepaintBoundary(
                child: _StaticLayerContent(
                  color: Colors.teal,
                  label: 'Separate subtree',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StaticLayerContent extends StatelessWidget {
  const _StaticLayerContent({
    required this.color,
    required this.label,
  });

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      height: 80,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. দুইটি RepaintBoundary আলাদা child subtree-কে repaint boundary-তে রাখে।
2. RenderRepaintBoundary সাধারণত একটি OffsetLayer তৈরি/ব্যবহার করে।
3. Child paint হলে তার drawing commands PictureLayer-এ record হতে পারে।
4. OffsetLayer child layer-গুলোকে একটি compositing subtree-তে group করে।
5. Engine layer tree-কে scene হিসেবে composite করে rasterize করে।
6. Layer Tree Widget Tree বা Render Tree-এর সঙ্গে one-to-one নয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – LAYER TREE
================================================================================

📌 Layer Tree কী?
   - Flutter rendering pipeline-এর compositing layer objects-এর hierarchy।
   - Paint phase-এ RenderObject-গুলো PaintingContext-এর মাধ্যমে layer/picture তৈরি করে।
   - Compositing phase-এ layer tree SceneBuilder/engine-এর কাছে পাঠানো হয়।

📌 Layer Tree-এর কাজ:
   1. Recorded drawing operations group করা।
   2. Transform, clip, opacity ও compositing effects represent করা।
   3. Repaint boundary-এর subtree আলাদা compositing unit হিসেবে রাখা।
   4. Engine-কে scene composition/rasterization-এর তথ্য দেওয়া।

📌 Widget/Element/Render/Layer Tree:
   - Widget Tree: UI configuration।
   - Element Tree: mounted widget instances।
   - Render Tree: layout/paint/hit-test objects।
   - Layer Tree: compositing objects ও recorded pictures।
   - সব RenderObject-এর জন্য আলাদা Layer তৈরি হয় না।

📌 Important:
   - Layer object মানেই GPU texture নয়।
   - PictureLayer recorded drawing commands ধারণ করে।
   - Engine scene composite করে rasterizes; GPU/CPU কাজ platform/engine implementation-এর উপর নির্ভর করে।
   - RepaintBoundary layer isolation দেয়; raster cache guarantee করে না।

📌 শেখার লক্ষ্য:
   - Render Tree ও Layer Tree-এর পার্থক্য বোঝা।
   - PictureLayer ও ContainerLayer-এর কাজ বোঝা।
   - RepaintBoundary-এর compositing ভূমিকা বোঝা।
   - Paint থেকে scene composition পর্যন্ত flow বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – LAYER
================================================================================

📌 Layer:
   - Abstract base class; compositing tree-এর node।
   - সাধারণ application code-এ সরাসরি instantiate করা হয় না।

📌 Important concepts/properties:
   1. owner: Layer কোন PipelineOwner-এর অধীনে আছে।
   2. engineLayer: Engine-side compositing layer handle।
   3. needsAddToScene: Layer-কে scene-এ আবার add করতে হবে কি না।
   4. debugSubtreeNeedsAddToScene: Debug mode-এ subtree scene update প্রয়োজন কি না।
   5. debugDisposed: Debug mode-এ layer dispose হয়েছে কি না।

📌 Layer নিজে Widget নয়; RenderObject/painting infrastructure এটি manage করে।

================================================================================
🇧🇩 4.1 COMMON LAYER CLASSES
================================================================================

1. ContainerLayer
   - Child layers ধারণ করে।
   - Child layer append/insert/remove/traverse করতে পারে।

2. OffsetLayer
   - Child layer subtree-কে নির্দিষ্ট Offset-এ position করে।
   - RenderRepaintBoundary সাধারণত OffsetLayer ব্যবহার করে।

3. PictureLayer
   - Recorded ui.Picture ও canvas bounds ধারণ করে।
   - Drawing commands-এর recorded picture scene-এ যোগ করে।

4. OpacityLayer
   - Child layer subtree-তে opacity apply করে।

5. ClipRectLayer
   - Rect দিয়ে child layer clip করে।

6. ClipRRectLayer
   - Rounded rectangle দিয়ে child layer clip করে।

7. ClipPathLayer
   - Path দিয়ে child layer clip করে।

8. TransformLayer
   - Matrix transformation child layer subtree-তে apply করে।

9. PhysicalModelLayer
   - Physical shape/elevation/shadow-related compositing layer।

================================================================================
🇧🇩 4.2 REPAINTBOUNDARY AND LAYER TREE
================================================================================

1. RepaintBoundary
   - Widget-level repaint boundary তৈরি করে।

2. RenderRepaintBoundary
   - Underlying RenderObject।
   - isRepaintBoundary true।
   - সাধারণত OffsetLayer manage করে।

3. Repaint isolation
   - Parent repaint হলে boundary child-এর recorded layer reuse হতে পারে।
   - Child নিজে repaint dirty হলে boundary content update হয়।

4. Layer overhead
   - অতিরিক্ত boundary layer count/memory/compositing cost বাড়াতে পারে।
   - Profiling ছাড়া অকারণে boundary add করো না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. PaintingContext
   - RenderObject paint operations record ও layer management করে।

2. ContainerLayer
   - Layer child hierarchy manage করে।

3. PictureLayer
   - Recorded Picture ধারণ করে।

4. OffsetLayer
   - Layer subtree position করে।

5. SceneBuilder
   - Engine scene/layer tree build করে।

6. PipelineOwner
   - Render pipeline ও compositing work coordinate করে।

7. RenderRepaintBoundary
   - RepaintBoundary-এর RenderObject implementation।

8. PictureRecorder
   - Canvas drawing commands Picture-এ record করে।

9. RepaintBoundary
   - Widget subtree repaint isolate করে।

10. PerformanceOverlay
    - UI/raster frame performance graph দেখায়; এটি Layer Tree viewer নয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Visualize layer borders
   - Debug mode-এ debugPaintLayerBordersEnabled = true ব্যবহার করো।
   - Layer boundary-এর outline observe করো।

📌 B. Repaint visualization
   - debugRepaintRainbowEnabled দিয়ে repaint হওয়া region observe করো।

📌 C. Inspect layer tree
   - Flutter DevTools/Inspector-এর available layer diagnostics ব্যবহার করো।
   - Widget Tree, Render Tree ও compositing layer output আলাদাভাবে compare করো।

📌 D. PictureLayer
   - CustomPaint-এর recorded commands কীভাবে picture হিসেবে রাখা হয় বোঝো।

📌 E. Clip/Opacity/Transform
   - ClipRect, Opacity ও Transform-এর compositing behavior observe করো।

📌 F. Performance
   - Layer count বাড়ানো সবসময় performance improvement নয়।
   - UI thread/raster thread frame timing profile করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Layer
- ContainerLayer
- OffsetLayer
- PictureLayer
- OpacityLayer
- ClipRectLayer
- ClipRRectLayer
- ClipPathLayer
- TransformLayer
- PhysicalModelLayer
- SceneBuilder
- PaintingContext
- PipelineOwner
- RepaintBoundary
- RenderRepaintBoundary
- PictureRecorder
- PerformanceOverlay

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example with two RepaintBoundary widgets.
2. Enable debugPaintLayerBordersEnabled.
3. Compare layer borders with repaint rainbow visualization.
4. Inspect the layer output using Flutter DevTools.
5. Compare Widget Tree, Render Tree and Layer Tree.
6. Identify PictureLayer and OffsetLayer.
7. Add Opacity and Transform widgets and inspect compositing behavior.
8. Add/remove RepaintBoundary and compare layer count.
9. Profile UI and raster frame timing.
10. Explain why a Layer is not necessarily a GPU texture.

================================================================================
*/
