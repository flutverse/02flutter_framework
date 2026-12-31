import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const CustomPainterPracticeApp());

class CustomPainterPracticeApp extends StatelessWidget {
  const CustomPainterPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('CustomPainter Practice')),
        body: Center(
          child: CustomPaint(
            size: const Size(280, 180),
            painter: _ShapePainter(color: Colors.deepPurple),
          ),
        ),
      ),
    );
  }
}

class _ShapePainter extends CustomPainter {
  const _ShapePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final strokePaint = Paint()
      ..color = Colors.teal
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;

    canvas.drawCircle(
      Offset(size.width * 0.3, size.height * 0.5),
      42,
      fillPaint,
    );

    final path = Path()
      ..moveTo(size.width * 0.55, size.height * 0.75)
      ..lineTo(size.width * 0.75, size.height * 0.2)
      ..lineTo(size.width * 0.95, size.height * 0.75)
      ..close();

    canvas.drawPath(path, strokePaint);
  }

  @override
  bool shouldRepaint(covariant _ShapePainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. _ShapePainter হলো CustomPainter-এর subclass।
2. paint(Canvas canvas, Size size) drawing area ও Canvas গ্রহণ করে।
3. fillPaint দিয়ে filled circle আঁকা হয়েছে।
4. strokePaint দিয়ে outlined Path আঁকা হয়েছে।
5. size.width/height ব্যবহার করায় drawing area অনুযায়ী geometry responsive।
6. shouldRepaint() oldDelegate-এর সঙ্গে নতুন color compare করে।
7. Color অপরিবর্তিত থাকলে unnecessary repaint এড়ানো হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – CUSTOMPAINTER
================================================================================

📌 CustomPainter কী?
   - Canvas-এ custom drawing করার abstract class।
   - CustomPaint widget-এর painter/foregroundPainter হিসেবে ব্যবহার হয়।
   - এটি Widget নয়; painting ও repaint/semantics behavior define করে।

📌 CustomPainter-এর কাজ:
   1. Canvas-এ shapes, lines, text, images ও paths draw করা।
   2. নতুন painter এলে repaint দরকার কি না জানানো।
   3. Pointer hit testing customize করা।
   4. Custom drawing-এর জন্য semantics nodes সরবরাহ করা।
   5. Listenable repaint source-এর মাধ্যমে build ছাড়াই repaint trigger করা।

📌 Important:
   - paint() method-এ layout পরিবর্তন করা যায় না।
   - Canvas drawing-এর coordinate system local painter size অনুযায়ী।
   - shouldRepaint() false হলেও parent/ancestor repaint বা size change-এর কারণে paint call হতে পারে।
   - Painter-এর constructor configuration immutable রাখা সুবিধাজনক।
   - Animation হলে CustomPainter(repaint: listenable) ব্যবহার করা যায়।

📌 শেখার লক্ষ্য:
   - paint() ও Canvas ব্যবহার করা।
   - shouldRepaint() সঠিকভাবে implement করা।
   - hitTest ও semanticsBuilder-এর ভূমিকা বোঝা।
   - Listenable repaint lifecycle বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CUSTOMPAINTER
================================================================================

📌 Abstract constructor:

CustomPainter({
  Listenable? repaint,
})

1. repaint → Listenable?
   - Optional repaint source।
   - Listenable notify করলে CustomPainter repaint schedule করে।
   - AnimationController বা ValueNotifier ব্যবহার করা যায়।

📌 Abstract methods:

2. paint(Canvas canvas, Size size) → void
   - Required override।
   - Canvas-এ custom drawing commands execute করে।

3. shouldRepaint(covariant CustomPainter oldDelegate) → bool
   - New painter-এর configuration old painter থেকে আলাদা হলে repaint দরকার কি না জানায়।

📌 Optional methods:

4. hitTest(Offset position) → bool?
   - Pointer position painter-এর drawing area-তে hit করেছে কি না নির্ধারণ করে।
   - null হলে default behavior ব্যবহৃত হয়।

5. semanticsBuilder(Size size) → SemanticsBuilderCallback?
   - Custom drawing-এর জন্য semantics nodes তৈরি করে।

6. shouldRebuildSemantics(covariant CustomPainter oldDelegate) → bool
   - Semantics configuration পরিবর্তিত হলে true ফেরত দেয়।

================================================================================
🇧🇩 4.1 CUSTOMPAINTER – LISTENABLE METHODS
================================================================================

CustomPainter repaint Listenable support করে।

1. addListener(VoidCallback listener) → void
   - Repaint notifications-এর listener add করে।

2. removeListener(VoidCallback listener) → void
   - Listener remove করে।

3. dispose() → void
   - Painter-এর Listenable subscription/resources release করে।
   - CustomPainter নিজে dispose override করলে super.dispose() call করতে হবে।

📌 repaint Listenable dispose করা CustomPainter-এর দায়িত্ব নয়, যদি সেটি external owner-এর
   resource হয়।

================================================================================
🇧🇩 4.2 CUSTOMPAINTER – REPAINT DECISION
================================================================================

📌 shouldRepaint():

@override
bool shouldRepaint(covariant MyPainter oldDelegate) {
  return oldDelegate.color != color ||
      oldDelegate.strokeWidth != strokeWidth;
}

📌 Rules:
   1. New painter configuration compare করো।
   2. সব relevant drawing properties compare করো।
   3. Immutable fields হলে comparison সহজ হয়।
   4. Repaint source Listenable হলে animation value change-এ listener repaint trigger করে।
   5. shouldRepaint() false মানে সব পরিস্থিতিতে paint() আর call হবে না—এমন নয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CustomPaint
   - CustomPainter-কে RenderCustomPaint-এর মাধ্যমে render করে।

2. Canvas
   - Drawing operations-এর surface।

3. Paint
   - Fill/stroke/color/blend configuration।

4. Path
   - Arbitrary geometry তৈরি করে।

5. Offset
   - Drawing coordinate/position।

6. Size
   - Painter-এর drawing area।

7. Listenable
   - Repaint notification source।

8. AnimationController
   - Animation value ও frame updates সরবরাহ করে।

9. SemanticsBuilderCallback
   - Custom painting-এর accessibility semantics তৈরি করে।

10. HitTestResult
    - Pointer hit-test information ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Repaint on property change
   - Painter-এর color, radius বা strokeWidth field compare করে shouldRepaint() return করো।

📌 B. Animation-driven painter

class AnimatedCirclePainter extends CustomPainter {
  AnimatedCirclePainter(this.animation) : super(repaint: animation);

  final Animation<double> animation;

  @override
  void paint(Canvas canvas, Size size) {
    final radius = 20 + animation.value * 40;
    canvas.drawCircle(
      size.center(Offset.zero),
      radius,
      Paint()..color = Colors.teal,
    );
  }

  @override
  bool shouldRepaint(covariant AnimatedCirclePainter oldDelegate) {
    return animation != oldDelegate.animation;
  }
}

📌 C. Hit testing
   - hitTest(position) override করে নির্দিষ্ট drawing shape-এর ভিতরে pointer hit হয়েছে কি না
     পরীক্ষা করো।

📌 D. Semantics
   - semanticsBuilder() দিয়ে custom chart/diagram-এর meaningful accessibility labels তৈরি করো।

📌 E. Performance
   - paint() method-এ expensive object creation কমাও।
   - Repaint source থাকলে শুধু প্রয়োজনীয় animation value update-এ repaint করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CustomPainter
- CustomPaint
- RenderCustomPaint
- Canvas
- Paint
- Path
- Offset
- Size
- Listenable
- Animation
- AnimationController
- SemanticsBuilderCallback
- HitTestResult

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Draw a circle using Canvas.drawCircle().
2. Draw a line and rectangle.
3. Create a triangle using Path.
4. Use PaintingStyle.fill and stroke.
5. Add configurable color and strokeWidth.
6. Implement shouldRepaint() by comparing painter fields.
7. Use AnimationController as repaint Listenable.
8. Implement hitTest() for a circle.
9. Add semanticsBuilder() for a chart marker.
10. Build a simple graph/diagram using CustomPainter.

================================================================================
*/
