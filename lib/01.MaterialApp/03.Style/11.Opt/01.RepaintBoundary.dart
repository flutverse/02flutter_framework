import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const RepaintBoundaryPracticeApp());

class RepaintBoundaryPracticeApp extends StatelessWidget {
  const RepaintBoundaryPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('RepaintBoundary Practice')),
        body: Center(
          child: RepaintBoundary(
            child: CustomPaint(
              size: const Size(240, 160),
              painter: _StaticChartPainter(),
            ),
          ),
        ),
      ),
    );
  }
}

class _StaticChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.teal
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(12, size.height * 0.75)
      ..lineTo(size.width * 0.3, size.height * 0.45)
      ..lineTo(size.width * 0.55, size.height * 0.6)
      ..lineTo(size.width * 0.85, size.height * 0.2);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _StaticChartPainter oldDelegate) => false;
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. RepaintBoundary একটি SingleChildRenderObjectWidget।
2. এটি child subtree-এর চারপাশে একটি repaint boundary তৈরি করে।
3. CustomPaint chart-এর drawing পরিচালনা করে।
4. RepaintBoundary child-এর layer আলাদা করে রাখে, যাতে parent-এর unrelated repaint-এ
   child subtree অকারণে repaint না হয়।
5. Child নিজে dirty হলে boundary-এর ভেতরের content repaint হতে পারে।
6. RepaintBoundary নিজে State management বা widget rebuild বন্ধ করে না।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – REPAINTBOUNDARY
================================================================================

📌 RepaintBoundary কী?
   - একটি widget, যা child subtree-এর জন্য আলাদা compositing/repaint boundary তৈরি করে।
   - এটি repaint propagation isolate করতে সাহায্য করে।
   - Underlying RenderObject হলো RenderRepaintBoundary।

📌 Repaint isolation:
   - Parent repaint হলে boundary-এর cached layer পুনরায় composite হতে পারে; child-এর paint
     আবার চালানো প্রয়োজন নাও হতে পারে।
   - Boundary-এর ভেতরের child markNeedsPaint() হলে subtree repaint হয়।
   - এটি build বা layout boundary নয়; child rebuild/layout এখনও হতে পারে।

📌 Raster cache:
   - RepaintBoundary নিজে সবসময় raster cache guarantee করে না।
   - Engine complex/static layer cache করার সিদ্ধান্ত নিতে পারে।
   - CheckerboardRasterCacheImages দিয়ে cached images visualize করা যায়।

📌 কখন ব্যবহার করবে?
   1. Expensive custom painting subtree বারবার parent repaint-এর কারণে repaint হলে।
   2. Animated ও static content আলাদা repaint region-এ রাখতে হলে।
   3. RenderRepaintBoundary.toImage() দিয়ে subtree capture করতে হলে।

📌 কখন এড়িয়ে চলবে?
   - প্রতিটি ছোট widget-এর চারপাশে অকারণে boundary দিলে layer/memory/compositing overhead বাড়তে পারে।
   - Profiling ছাড়া শুধু performance বাড়বে ভেবে ব্যবহার করো না।

📌 শেখার লক্ষ্য:
   - Repaint ও rebuild-এর পার্থক্য বোঝা।
   - RepaintBoundary-এর repaint isolation বোঝা।
   - Layer/raster cache-এর সম্পর্ক বোঝা।
   - RenderRepaintBoundary দিয়ে image capture করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – REPAINTBOUNDARY
================================================================================

📌 Constructor:

const RepaintBoundary({
  Key? key,
  required Widget child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।
   - Key widget/Element matching-এ সাহায্য করে; এটি RepaintBoundary-এর বিশেষ state-preservation
     API নয়।

2. child → Widget
   - Required।
   - যে subtree-এর চারপাশে repaint boundary তৈরি হবে।

📌 RepaintBoundary-এর নিজস্ব public properties/methods নেই; এটি RenderRepaintBoundary তৈরি করে।

================================================================================
🇧🇩 4.1 RENDERREPAINTBOUNDARY – IMPORTANT API
================================================================================

📌 RenderRepaintBoundary:
   - RenderProxyBox-এর subclass।
   - isRepaintBoundary true।
   - Child RenderBox-এর repaint boundary তৈরি করে।

📌 Important properties:

1. isRepaintBoundary → bool
   - Always true।

2. layer → OffsetLayer?
   - Boundary-এর compositing layer।

3. debugNeedsPaint → bool
   - Debug mode-এ repaint প্রয়োজন কি না।

4. debugSymmetricPaintCount → int
   - Debug mode-এ symmetric paint count।

5. debugAsymmetricPaintCount → int
   - Debug mode-এ asymmetric paint count।

📌 Image capture methods:

6. toImage({
     double pixelRatio = 1.0,
   }) → Future<Image>
   - Boundary-এর current painted output raster image হিসেবে capture করে।
   - pixelRatio output resolution নির্ধারণ করে।

7. toImageSync({
     double pixelRatio = 1.0,
   }) → Image
   - Synchronous image capture।
   - UI thread-এ expensive হতে পারে।

📌 toImage() call করার আগে boundary-এর paint সম্পন্ন হয়েছে নিশ্চিত করতে হবে।

================================================================================
🇧🇩 4.2 REPAINTBOUNDARY – DEBUGGING AND CAPTURE
================================================================================

📌 Debug flags:
   - debugRepaintRainbowEnabled
   - debugPaintLayerBordersEnabled
   - checkerboardRasterCacheImages
   - checkerboardOffscreenLayers

📌 Example capture flow:

final boundary = context.findRenderObject()
    as RenderRepaintBoundary;

final image = await boundary.toImage(pixelRatio: 2.0);

try {
  // Use image bytes or display the image.
} finally {
  image.dispose();
}

📌 এই context-এ findRenderObject() যেন RepaintBoundary-এর RenderObject ফেরত দেয়, সে জন্য
   GlobalKey RepaintBoundary widget-এ attach করে key.currentContext ব্যবহার করো।
   Arbitrary descendant context ব্যবহার করলে তার নিকটতম child RenderObject পাওয়া যেতে পারে।
📌 Capture-এর আগে boundary-এর painting complete হয়েছে তা নিশ্চিত করো।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. RenderRepaintBoundary
   - RepaintBoundary-এর RenderObject implementation।

2. RenderProxyBox
   - Single-child RenderBox proxy base class।

3. Layer
   - Compositing tree-এর base layer class।

4. OffsetLayer
   - Offset-aware compositing layer।

5. CustomPaint
   - CustomPainter দিয়ে drawing করে।

6. CustomPainter
   - Canvas painting ও repaint behavior define করে।

7. PictureLayer
   - Recorded drawing picture ধারণ করে।

8. PerformanceOverlay
   - Frame rendering performance visualize করে।

9. RepaintBoundary.toImage()
   - Boundary subtree raster image হিসেবে capture করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Separate static and animated content
   - Static chart RepaintBoundary-এর ভিতরে রাখো।
   - Animated counter/controls boundary-এর বাইরে রাখো।

📌 B. Compare repaint
   - RepaintBoundary ছাড়া এবং boundary-সহ একই screen profile করো।
   - DevTools repaint tracking দিয়ে actual difference দেখো।

📌 C. Capture as image
   - GlobalKey দিয়ে RepaintBoundary identify করো।
   - RenderRepaintBoundary.toImage() call করো।
   - ImageByteFormat.png দিয়ে PNG bytes তৈরি করতে পারো।

📌 D. Performance hints
   - RepaintBoundary build/layout বন্ধ করে না।
   - Layer count ও memory usage বাড়তে পারে।
   - Raster cache automatic guarantee নয়।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- RepaintBoundary
- RenderRepaintBoundary
- RenderProxyBox
- OffsetLayer
- Layer
- PictureLayer
- CustomPaint
- CustomPainter
- PerformanceOverlay
- GlobalKey
- ui.Image
- ImageByteFormat

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the static chart example.
2. Add a changing counter outside the boundary.
3. Compare repaint behavior with and without RepaintBoundary.
4. Add a RepaintBoundary around a complex CustomPaint.
5. Inspect layer borders in debug mode.
6. Enable checkerboardRasterCacheImages.
7. Capture a boundary using toImage().
8. Convert captured image to PNG bytes.
9. Dispose the captured ui.Image.
10. Profile before and after adding a boundary.

================================================================================
*/
