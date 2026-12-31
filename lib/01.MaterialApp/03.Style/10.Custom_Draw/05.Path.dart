import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const PathPracticeApp());

class PathPracticeApp extends StatelessWidget {
  const PathPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Path Practice')),
        body: Center(
          child: CustomPaint(
            size: const Size(280, 200),
            painter: _PathPainter(),
          ),
        ),
      ),
    );
  }
}

class _PathPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final triangle = Path()
      ..moveTo(size.width * 0.1, size.height * 0.85)
      ..lineTo(size.width * 0.5, size.height * 0.1)
      ..lineTo(size.width * 0.9, size.height * 0.85)
      ..close();

    final trianglePaint = Paint()
      ..color = Colors.teal
      ..style = PaintingStyle.fill;

    canvas.drawPath(triangle, trianglePaint);

    final curve = Path()
      ..moveTo(20, size.height * 0.55)
      ..cubicTo(
        size.width * 0.25,
        0,
        size.width * 0.75,
        size.height,
        size.width - 20,
        size.height * 0.55,
      );

    final curvePaint = Paint()
      ..color = Colors.teal
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;

    canvas.drawPath(curve, curvePaint);
  }

  @override
  bool shouldRepaint(covariant _PathPainter oldDelegate) => false;
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. Path() একটি empty path তৈরি করে।
2. moveTo() current point সরায়, কিন্তু line আঁকে না।
3. lineTo() current point থেকে নতুন point পর্যন্ত straight segment যোগ করে।
4. close() current subpath-এর start point-এর সঙ্গে শেষ point যুক্ত করে।
5. cubicTo() cubic Bézier curve তৈরি করে।
6. Paint.style fill হলে path-এর interior fill হয়; stroke হলে outline আঁকা হয়।
7. Canvas.drawPath() path-কে screen-এ paint করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – PATH
================================================================================

📌 Path কী?
   - Custom 2D geometry-এর sequence of contours/segments।
   - Line, curve, arc, rectangle, circle ও combined shapes describe করে।
   - Canvas.drawPath(), ClipPath, ShapeBorder ও geometry APIs-এ ব্যবহার হয়।

📌 Path structure:
   - Contour: একটি continuous subpath।
   - moveTo(): নতুন contour শুরু/position নির্ধারণ।
   - lineTo()/curve methods: segment যোগ করে।
   - close(): contour বন্ধ করে।
   - একটি Path-এ একাধিক contour থাকতে পারে।

📌 Fill behavior:
   - PathFillType.nonZero: winding direction দিয়ে inside/outside নির্ধারণ করে।
   - PathFillType.evenOdd: ray crossing count-এর parity দিয়ে inside/outside নির্ধারণ করে।

📌 শেখার লক্ষ্য:
   - Path তৈরি ও segment যোগ করা।
   - Bézier curve ও arc তৈরি করা।
   - Multiple contours ও fill rules বোঝা।
   - Path combine/transform/measure করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – PATH
================================================================================

📌 Constructors:

1. Path()
   - Empty Path তৈরি করে।

2. Path.from(Path source)
   - Existing Path-এর copy তৈরি করে।

📌 Properties:

1. fillType → PathFillType
   - Path interior fill rule।
   - Default PathFillType.nonZero।

2. isEmpty → bool
   - Path-এ drawing geometry আছে কি না।

📌 Geometry:

3. getBounds() → Rect
   - Path-এর bounding rectangle।

4. contains(Offset point) → bool
   - Point path-এর filled area-এর মধ্যে আছে কি না পরীক্ষা করে।

================================================================================
🇧🇩 4.1 PATH – BASIC SEGMENT METHODS
================================================================================

1. moveTo(double x, double y) → void
   - Current point সরায়; line আঁকে না।

2. relativeMoveTo(double dx, double dy) → void
   - Current point-এর relative position-এ move করে।

3. lineTo(double x, double y) → void
   - Straight line segment যোগ করে।

4. relativeLineTo(double dx, double dy) → void
   - Current point-এর relative position-এ line যোগ করে।

5. close() → void
   - Current contour-এর শেষ point-কে start point-এর সঙ্গে যুক্ত করে।

6. reset() → void
   - Path-এর সব geometry remove করে।

================================================================================
🇧🇩 4.2 PATH – CURVE METHODS
================================================================================

1. quadraticBezierTo(
     double x1,
     double y1,
     double x2,
     double y2,
   ) → void
   - একটি control point-সহ quadratic Bézier curve যোগ করে।

2. relativeQuadraticBezierTo(
     double x1,
     double y1,
     double x2,
     double y2,
   ) → void
   - Relative coordinate-এ quadratic Bézier curve।

3. cubicTo(
     double x1,
     double y1,
     double x2,
     double y2,
     double x3,
     double y3,
   ) → void
   - দুই control point-সহ cubic Bézier curve।

4. relativeCubicTo(
     double x1,
     double y1,
     double x2,
     double y2,
     double x3,
     double y3,
   ) → void
   - Relative coordinate-এ cubic Bézier curve।

5. conicTo(
     double x1,
     double y1,
     double x2,
     double y2,
     double w,
   ) → void
   - Rational quadratic conic curve যোগ করে।

6. relativeConicTo(...) → void
   - Relative coordinate-এ conic curve যোগ করে।

================================================================================
🇧🇩 4.3 PATH – ARC AND SHAPE METHODS
================================================================================

1. arcTo(
     Rect rect,
     double startAngle,
     double sweepAngle,
     bool forceMoveTo,
   ) → void
   - Ellipse/oval-এর অংশ current contour-এ যোগ করে।

2. addArc(Rect oval, double startAngle, double sweepAngle) → void
   - নতুন contour হিসেবে arc যোগ করে।

3. arcToPoint(
     Offset arcEnd, {
       Radius radius = Radius.zero,
       double rotation = 0.0,
       bool largeArc = false,
       bool clockwise = true,
     }
   ) → void
   - Current point থেকে endpoint পর্যন্ত elliptical arc যোগ করে।

4. relativeArcToPoint(...) → void
   - Relative endpoint ব্যবহার করে elliptical arc যোগ করে।

5. addRect(Rect rect) → void
   - Rectangle contour যোগ করে।

6. addRRect(RRect rrect) → void
   - Rounded rectangle contour যোগ করে।

7. addOval(Rect oval) → void
   - Oval/circle contour যোগ করে।

8. addPolygon(List<Offset> points, bool close) → void
   - Polygon contour যোগ করে।

================================================================================
🇧🇩 4.4 PATH – COMBINE, TRANSFORM AND METRICS
================================================================================

1. addPath(
     Path path,
     Offset offset, {
       Float64List? matrix4,
     }
   ) → void
   - অন্য Path current Path-এ append করে।

2. extendWithPath(
     Path path,
     Offset offset, {
       Float64List? matrix4,
     }
   ) → void
   - Existing contour extend করে অন্য Path যোগ করে।

3. shift(Offset offset) → Path
   - Offset দিয়ে translated Path copy ফেরত দেয়।

4. transform(Float64List matrix4) → Path
   - Matrix transformation প্রয়োগ করে নতুন Path ফেরত দেয়।

5. Path.combine(
     PathOperation operation,
     Path path1,
     Path path2,
   ) → Path
   - দুইটি Path-এর boolean operation result তৈরি করে।

6. computeMetrics({bool forceClosed = false}) → PathMetrics
   - Path-এর contour length/tangent/segment metrics দেয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. PathMetric
   - Path contour-এর length ও tangent information।

2. PathMetrics
   - PathMetric iterable collection।

3. PathOperation
   - union, intersect, difference, reverseDifference, xor।

4. PathFillType
   - nonZero ও evenOdd fill rule।

5. Canvas
   - Path draw/clip করে।

6. Paint
   - Path fill/stroke style configure করে।

7. Offset
   - Path point coordinate।

8. Rect
   - Path bounds ও arc geometry।

9. RRect
   - Rounded rectangle geometry।

10. CustomClipper<Path>
    - Widget clipping-এর জন্য Path তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Rectangle path

final path = Path()
  ..addRect(const Rect.fromLTWH(10, 10, 100, 60));

📌 B. Circle path

final path = Path()
  ..addOval(
    Rect.fromCircle(
      center: const Offset(80, 80),
      radius: 40,
    ),
  );

📌 C. Quadratic curve

final path = Path()
  ..moveTo(20, 100)
  ..quadraticBezierTo(100, 0, 180, 100);

📌 D. Cubic curve

final path = Path()
  ..moveTo(20, 100)
  ..cubicTo(40, 0, 160, 0, 180, 100);

📌 E. Even-odd fill

final path = Path()
  ..fillType = PathFillType.evenOdd
  ..addOval(const Rect.fromLTWH(0, 0, 160, 160))
  ..addOval(const Rect.fromLTWH(40, 40, 80, 80));

📌 F. Combine paths

final combined = Path.combine(
  PathOperation.difference,
  Path()..addOval(const Rect.fromLTWH(0, 0, 100, 100)),
  Path()..addRect(const Rect.fromLTWH(40, 0, 60, 100)),
);

📌 G. Check point containment

final inside = path.contains(const Offset(50, 50));

📌 H. Measure path
   - computeMetrics() দিয়ে contour length ও tangent inspect করো।
   - PathMetric lesson-এ extractPath() ব্যবহার করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Path
- PathMetric
- PathMetrics
- PathOperation
- PathFillType
- Canvas
- Paint
- Offset
- Rect
- RRect
- CustomPainter
- CustomPaint
- CustomClipper
- ClipPath

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Draw a triangle using moveTo(), lineTo() and close().
2. Draw a rectangle, circle and oval.
3. Create quadratic and cubic Bézier curves.
4. Create an arc using arcTo() and arcToPoint().
5. Add multiple contours to one Path.
6. Compare nonZero and evenOdd fill types.
7. Test Path.contains() with different points.
8. Combine two paths using union and difference.
9. Translate/transform a Path.
10. Measure a Path using computeMetrics().

================================================================================
*/
