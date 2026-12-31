import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const CompositingPracticeApp());

class CompositingPracticeApp extends StatelessWidget {
  const CompositingPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Compositing Practice')),
        body: Center(
          child: RepaintBoundary(
            child: Transform.rotate(
              angle: 0.2,
              alignment: Alignment.center,
              transformHitTests: true,
              child: Container(
                width: 240,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Compositing',
                  style: TextStyle(color: Colors.white, fontSize: 24),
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

1. RepaintBoundary child subtree-এর জন্য repaint boundary তৈরি করে।
2. Transform.rotate child-এর paint transform করে।
3. angle: 0.2 হলো radian value।
4. alignment: Alignment.center transform-এর pivot point নির্ধারণ করে।
5. transformHitTests: true হলে hit testing-ও transformed coordinate অনুযায়ী হয়।
6. Container ও Text transformed output-এর অংশ।
7. RepaintBoundary rebuild/layout বন্ধ করে না; repaint isolation-এ সাহায্য করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – COMPOSITING
================================================================================

📌 Compositing কী?
   - Painted layer-গুলোকে scene-এ combine করে final frame তৈরি করার process।
   - Render Tree paint operations ও layer objects তৈরি করে।
   - Compositing stage layer tree-কে engine scene-এ submit করে।

📌 Important distinctions:
   1. Build: Widget configuration থেকে Element update।
   2. Layout: RenderObject size/position নির্ধারণ।
   3. Paint: Canvas/layer-এ drawing record।
   4. Compositing: Layer tree scene-এ combine।
   5. Rasterization: Scene pixels/framebuffer-এ render।

📌 RepaintBoundary:
   - Child subtree-এর repaint আলাদা করতে সাহায্য করে।
   - একটি compositing boundary তৈরি করে।
   - Raster cache guarantee করে না।

📌 Transform:
   - Child-এর paint coordinate transform করে।
   - Layout size সাধারণত transform অনুযায়ী বদলায় না।
   - transformHitTests দিয়ে hit-test coordinate transformation control হয়।
   - filterQuality non-null হলে transformed content filtering/layer behavior প্রভাবিত হতে পারে।

📌 শেখার লক্ষ্য:
   - Paint, compositing ও rasterization আলাদা করা।
   - RepaintBoundary-এর ভূমিকা বোঝা।
   - Transform-এর paint ও hit-testing behavior বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – REPAINTBOUNDARY
================================================================================

const RepaintBoundary({
  Key? key,
  required Widget child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. child → Widget
   - Required।
   - Repaint boundary-এর মধ্যে থাকা subtree।

📌 RepaintBoundary-এর নিজস্ব public methods নেই।
📌 Snapshot নিতে RepaintBoundary widget-এ GlobalKey attach করো; key.currentContext-এর
   findRenderObject() থেকে RenderRepaintBoundary নিয়ে তার toImage() method ব্যবহার করো।

================================================================================
🇧🇩 4.1 TRANSFORM – MAIN CONSTRUCTOR
================================================================================

Transform({
  Key? key,
  required Matrix4 transform,
  Offset? origin,
  AlignmentGeometry? alignment,
  bool transformHitTests = true,
  FilterQuality? filterQuality,
  Widget? child,
})

1. transform → Matrix4
   - Required।
   - Child-এর paint transform matrix।

2. origin → Offset?
   - Default null।
   - Local coordinate system-এর pivot origin নির্ধারণ করে।

3. alignment → AlignmentGeometry?
   - Default null।
   - Child bounds-এর relative pivot alignment।
   - origin ও alignment দুটোই null হলে transform child-এর top-left origin থেকে apply হয়।

4. transformHitTests → bool
   - Default true।
   - Hit testing transformed coordinate অনুযায়ী হবে কি না।

5. filterQuality → FilterQuality?
   - Default null।
   - Non-null হলে transformed child intermediate image-এ rasterize করে filtering apply হয়;
     null হলে এই extra filtering layer ব্যবহার হয় না।

6. child → Widget?
   - Transform হওয়া child subtree।

================================================================================
🇧🇩 4.2 TRANSFORM – NAMED CONSTRUCTORS
================================================================================

1. Transform.translate({
     Key? key,
     required Offset offset,
     bool transformHitTests = true,
     FilterQuality? filterQuality,
     Widget? child,
   })
   - Child translate করে।

2. Transform.rotate({
     Key? key,
     required double angle,
     Offset? origin,
     AlignmentGeometry alignment = Alignment.center,
     bool transformHitTests = true,
     FilterQuality? filterQuality,
     Widget? child,
   })
   - Radian angle দিয়ে rotate করে।

3. Transform.scale({
     Key? key,
     double? scale,
     double? scaleX,
     double? scaleY,
     Offset? origin,
     AlignmentGeometry alignment = Alignment.center,
     bool transformHitTests = true,
     FilterQuality? filterQuality,
     Widget? child,
   })
   - Child scale করে।

4. Transform.flip({
     Key? key,
     bool flipX = false,
     bool flipY = false,
     Offset? origin,
     bool transformHitTests = true,
     FilterQuality? filterQuality,
     Widget? child,
   })
   - X/Y axis-এ child flip করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Matrix4
   - 4×4 transformation matrix।

2. RenderTransform
   - Transform widget-এর RenderObject implementation।

3. RepaintBoundary
   - Repaint boundary তৈরি করে।

4. RenderRepaintBoundary
   - RepaintBoundary-এর RenderObject; toImage() দেয়।

5. Layer
   - Compositing tree-এর node।

6. OffsetLayer
   - Offset-aware compositing layer।

7. TransformLayer
   - Transform compositing layer।

8. PaintingContext
   - RenderObject painting/layer operations পরিচালনা করে।

9. SceneBuilder
   - Engine scene build করে।

10. CustomPaint
    - CustomPainter দিয়ে paint operations তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Translate

Transform.translate(
  offset: const Offset(30, 20),
  child: const FlutterLogo(size: 80),
);

📌 B. Rotate

Transform.rotate(
  angle: 0.5,
  child: const FlutterLogo(size: 80),
);

📌 C. Scale

Transform.scale(
  scaleX: 1.3,
  scaleY: 0.8,
  child: const FlutterLogo(size: 80),
);

📌 D. Flip

Transform.flip(
  flipX: true,
  child: const FlutterLogo(size: 80),
);

📌 E. Hit testing
   - transformHitTests true/false compare করো।
   - Rotated widget-এর visual area ও interactive area observe করো।

📌 F. Repaint isolation
   - Static complex child-কে RepaintBoundary-এর মধ্যে রাখো।
   - DevTools দিয়ে repaint ও layer behavior inspect করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- RepaintBoundary
- RenderRepaintBoundary
- Transform
- RenderTransform
- Matrix4
- AlignmentGeometry
- Offset
- Layer
- OffsetLayer
- TransformLayer
- PaintingContext
- SceneBuilder
- CustomPaint

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and rotate the child.
2. Change the angle from 0.2 to 1.0.
3. Compare Transform.rotate and Transform.translate.
4. Use Transform.scale with scaleX/scaleY.
5. Flip the child horizontally and vertically.
6. Change alignment and origin.
7. Compare transformHitTests true and false.
8. Add filterQuality and observe output.
9. Add/remove RepaintBoundary and profile repaint behavior.
10. Explain why Transform usually changes paint position without changing layout size.

================================================================================
*/
