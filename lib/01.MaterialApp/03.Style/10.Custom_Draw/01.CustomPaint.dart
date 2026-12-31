import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const CustomPaintPracticeApp());

class CustomPaintPracticeApp extends StatelessWidget {
  const CustomPaintPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('CustomPaint Practice')),
        body: Center(
          child: CustomPaint(
            size: const Size(280, 180),
            painter: _BackgroundPainter(),
            foregroundPainter: _ForegroundPainter(),
            child: const Center(
              child: Text(
                'CustomPaint',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.teal
      ..style = PaintingStyle.fill;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Offset.zero & size,
        const Radius.circular(20),
      ),
      paint,
    );

    final circlePaint = Paint()..color = Colors.teal;
    canvas.drawCircle(
      Offset(size.width - 35, 35),
      18,
      circlePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _BackgroundPainter oldDelegate) => false;
}

class _ForegroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Offset.zero & size,
        const Radius.circular(20),
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _ForegroundPainter oldDelegate) => false;
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. CustomPaint হলো একটি RenderObjectWidget; এটি RenderCustomPaint তৈরি করে।
2. painter child-এর পেছনে paint করে।
3. child হলো normal Widget subtree; এটি CustomPaint-এর size-এ layout হয়।
4. foregroundPainter child-এর পরে paint করে।
5. size হলো preferred size; parent constraints final size নির্ধারণ করতে পারে।
6. isComplex ও willChange raster caching-এর জন্য hints।
7. CustomPainter.paint() Canvas ও Size পায়।
8. shouldRepaint() নতুন painter এলে repaint প্রয়োজন কি না জানায়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – CUSTOMPAINT
================================================================================

📌 CustomPaint কী?
   - CustomPainter-এর মাধ্যমে Canvas drawing করার Widget।
   - এটি RenderCustomPaint তৈরি করে।
   - Painter child-এর পেছনে এবং foregroundPainter child-এর সামনে paint হয়।

📌 Paint order:
   1. painter
   2. child
   3. foregroundPainter

📌 Layout behavior:
   - child থাকলে CustomPaint সাধারণত child-এর size অনুসরণ করে, parent constraints অনুযায়ী।
   - child না থাকলে size preferred size হিসেবে ব্যবহৃত হয়।
   - Parent constraints size override/limit করতে পারে।
   - Unbounded constraints-এ child ছাড়া size explicitly দিতে হবে।

📌 Important hints:
   - isComplex: painting expensive/complex হলে raster cache বিবেচনার hint।
   - willChange: পরবর্তী frame-এ painting বদলাবে বলে cache না করার hint।
   - এগুলো guarantee নয়; engine এগুলো optimization hint হিসেবে ব্যবহার করে।

📌 শেখার লক্ষ্য:
   - CustomPainter ও CustomPaint-এর relationship বোঝা।
   - painter/child/foregroundPainter order বোঝা।
   - Size ও constraints-এর relationship বোঝা।
   - shouldRepaint() সঠিকভাবে implement করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CUSTOMPAINT
================================================================================

📌 Constructor:

CustomPaint({
  Key? key,
  CustomPainter? painter,
  CustomPainter? foregroundPainter,
  Size size = Size.zero,
  bool isComplex = false,
  bool willChange = false,
  Widget? child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. painter → CustomPainter?
   - Child-এর পেছনে painting করে।

3. foregroundPainter → CustomPainter?
   - Child-এর সামনে painting করে।

4. size → Size
   - Default Size.zero।
   - Child না থাকলে preferred size।
   - Parent constraints final size নির্ধারণ করে।

5. isComplex → bool
   - Default false।
   - Complex painting-এর জন্য raster cache বিবেচনা করার hint।

6. willChange → bool
   - Default false।
   - Painting ঘন ঘন বদলাবে বলে raster cache না করার hint।

7. child → Widget?
   - Optional child widget।
   - painter ও foregroundPainter-এর মাঝখানে paint হয়।

================================================================================
🇧🇩 4.1 CUSTOMPAINT – IMPORTANT PROPERTIES
================================================================================

1. painter → CustomPainter?
   - Background painter।

2. foregroundPainter → CustomPainter?
   - Foreground painter।

3. size → Size
   - Preferred size।

4. isComplex → bool
   - Raster cache hint।

5. willChange → bool
   - Raster cache invalidation hint।

6. child → Widget?
   - Child widget subtree।

================================================================================
🇧🇩 4.2 CUSTOMPAINTER – REQUIRED/OPTIONAL METHODS
================================================================================

1. paint(Canvas canvas, Size size) → void
   - Required override।
   - Canvas-এ drawing commands execute করে।

2. shouldRepaint(covariant CustomPainter oldDelegate) → bool
   - New painter instance এলে repaint প্রয়োজন কি না জানায়।
   - Old/new painter configuration compare করতে হবে।

3. hitTest(Offset position) → bool?
   - Optional override।
   - Pointer hit behavior customize করে।
   - null হলে default behavior painter-এর position অনুযায়ী নির্ধারিত হয়।

4. semanticsBuilder → SemanticsBuilderCallback?
   - Optional getter; custom drawing-এর জন্য semantics nodes তৈরির callback দেয়।

5. shouldRebuildSemantics(covariant CustomPainter oldDelegate) → bool
   - Semantics configuration বদলেছে কি না জানায়।

📌 CustomPainter constructor-এ repaint Listenable দেওয়া যায়; Listenable notify করলে
   build ছাড়াই repaint schedule হতে পারে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CustomPainter
   - Canvas drawing ও repaint/semantics behavior define করে।

2. Canvas
   - Shapes, lines, paths ও images draw করে।

3. Paint
   - Color, stroke, fill, blend ও effects configure করে।

4. Path
   - Custom geometry তৈরি করে।

5. Size
   - Painter-এর drawing area width/height দেয়।

6. RenderCustomPaint
   - CustomPaint-এর RenderObject implementation।

7. RepaintBoundary
   - Repaint isolation/layer boundary তৈরি করে।

8. Listenable
   - CustomPainter repaint trigger করতে পারে।

9. SemanticsBuilderCallback
   - Custom drawing-এর accessibility semantics তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Background only

CustomPaint(
  size: const Size(200, 100),
  painter: MyPainter(),
);

📌 B. Foreground painter

CustomPaint(
  painter: BackgroundPainter(),
  foregroundPainter: ForegroundPainter(),
  child: const Text('Content'),
);

📌 C. Repaint based on Listenable

CustomPaint(
  painter: AnimatedPainter(animation),
);

class AnimatedPainter extends CustomPainter {
  AnimatedPainter(this.animation) : super(repaint: animation);

  final Listenable animation;

  @override
  void paint(Canvas canvas, Size size) {
    // Read current animation value and draw.
  }

  @override
  bool shouldRepaint(covariant AnimatedPainter oldDelegate) {
    return animation != oldDelegate.animation;
  }
}

📌 D. Repaint cache hints
   - Static complex drawing-এ isComplex true পরীক্ষা করো।
   - Frequently changing drawing-এ willChange true পরীক্ষা করো।
   - Profile mode-এ performance measure না করে শুধু hints-এর উপর নির্ভর করো না।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CustomPaint
- RenderCustomPaint
- CustomPainter
- Canvas
- Paint
- Path
- Size
- Offset
- Listenable
- SemanticsBuilderCallback
- RepaintBoundary
- Widget

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and observe painter/child/foregroundPainter order.
2. Draw a line, circle, rectangle and path.
3. Change the preferred size.
4. Put CustomPaint inside tight and loose constraints.
5. Implement shouldRepaint() using painter properties.
6. Add a CustomPainter with a repaint Listenable.
7. Implement hitTest() for a custom shape.
8. Add semanticsBuilder() for a drawn control.
9. Compare isComplex and willChange in profile mode.
10. Build a custom chart or simple drawing surface.

================================================================================
*/
