import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const CanvasPracticeApp());

class CanvasPracticeApp extends StatelessWidget {
  const CanvasPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Canvas Practice')),
        body: Center(
          child: CustomPaint(
            size: const Size(280, 200),
            painter: _CanvasPainter(),
          ),
        ),
      ),
    );
  }
}

class _CanvasPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final background = Paint()..color = Colors.teal.shade50;
    canvas.drawRect(Offset.zero & size, background);

    final fill = Paint()
      ..color = Colors.teal
      ..style = PaintingStyle.fill;
    canvas.drawCircle(
      Offset(size.width * 0.25, size.height * 0.5),
      35,
      fill,
    );

    final stroke = Paint()
      ..color = Colors.teal
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.5, 45, 100, 100),
        const Radius.circular(16),
      ),
      stroke,
    );

    canvas.save();
    canvas.translate(12, 12);
    canvas.drawLine(
      const Offset(0, 0),
      const Offset(50, 0),
      Paint()
        ..color = Colors.teal
        ..strokeWidth = 4,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _CanvasPainter oldDelegate) => false;
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. CustomPainter.paint() Canvas object পায়।
2. drawRect() দিয়ে background rectangle আঁকা হয়েছে।
3. drawCircle() filled circle আঁকে।
4. drawRRect() rounded rectangle outline আঁকে।
5. save() current Canvas state stack-এ রাখে।
6. translate() পরবর্তী drawing coordinate shift করে।
7. restore() আগের Canvas transform/state ফিরিয়ে আনে।
8. Canvas নিজে Widget নয়; এটি dart:ui-এর drawing API।

================================================================================
🇧🇩 3. LEARNING TOPIC – CANVAS
================================================================================

📌 Canvas কী?
   - dart:ui-এর drawing surface API।
   - Path, Paint, Rect, Offset, Image, Paragraph ইত্যাদি ব্যবহার করে graphics draw করে।
   - সাধারণত CustomPainter.paint() বা lower-level PictureRecorder workflow-এ পাওয়া যায়।

📌 Canvas-এর প্রধান কাজ:
   1. Shapes ও paths draw করা।
   2. Images, pictures ও text paragraphs draw করা।
   3. Coordinate system transform করা।
   4. Drawing area clip করা।
   5. Save/restore দিয়ে drawing state manage করা।
   6. Layer compositing-এর জন্য saveLayer() ব্যবহার করা।

📌 Coordinate system:
   - Origin সাধারণত drawing area's top-left (0,0)।
   - x positive হলে ডানে, y positive হলে নিচে।
   - Canvas transform পরবর্তী drawing operations-এ প্রভাব ফেলে।
   - save()/restore() দিয়ে transform state isolate করো।

📌 শেখার লক্ষ্য:
   - Basic drawing methods ব্যবহার করা।
   - Transform ও clipping বোঝা।
   - Save/restore state management বোঝা।
   - Paint ও Path-এর সঙ্গে Canvas ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CANVAS
================================================================================

📌 Constructor:

Canvas(PictureRecorder recorder, [Rect? cullRect])

1. recorder → PictureRecorder
   - Required।
   - Canvas drawing commands একটি Picture-এ record করে।

2. cullRect → Rect?
   - Optional।
   - Drawing-এর culling bounds নির্ধারণ করে।

📌 CustomPainter-এ Canvas manually তৈরি করতে হয় না; framework paint() method-এ Canvas দেয়।

================================================================================
🇧🇩 4.1 CANVAS – BASIC DRAWING METHODS
================================================================================

1. drawColor(Color color, BlendMode blendMode) → void
   - Canvas area-তে color blend করে।

2. drawPaint(Paint paint) → void
   - Paint দিয়ে current clip area fill করে।

3. drawLine(Offset p1, Offset p2, Paint paint) → void
   - দুই point-এর মধ্যে line আঁকে।

4. drawRect(Rect rect, Paint paint) → void
   - Rectangle আঁকে।

5. drawRRect(RRect rrect, Paint paint) → void
   - Rounded rectangle আঁকে।

6. drawDRRect(RRect outer, RRect inner, Paint paint) → void
   - Difference rounded rectangle আঁকে।

7. drawOval(Rect rect, Paint paint) → void
   - Oval আঁকে।

8. drawCircle(Offset c, double radius, Paint paint) → void
   - Circle আঁকে।

9. drawArc(
     Rect rect,
     double startAngle,
     double sweepAngle,
     bool useCenter,
     Paint paint,
   ) → void
   - Arc বা pie segment আঁকে।

10. drawPath(Path path, Paint paint) → void
    - Custom Path আঁকে।

11. drawPoints(PointMode pointMode, List<Offset> points, Paint paint) → void
    - Points/lines/polygon segments আঁকে।

12. drawVertices(Vertices vertices, BlendMode blendMode, Paint paint) → void
    - Vertex-based geometry আঁকে।

================================================================================
🇧🇩 4.2 CANVAS – IMAGE, PICTURE AND TEXT METHODS
================================================================================

1. drawImage(Image image, Offset p, Paint paint) → void
   - Image নির্দিষ্ট point-এ আঁকে।

2. drawImageRect(Image image, Rect src, Rect dst, Paint paint) → void
   - Source Rect থেকে destination Rect-এ image আঁকে।

3. drawImageNine(Image image, Rect center, Rect dst, Paint paint) → void
   - Nine-patch image scaling করে আঁকে।

4. drawAtlas(
     Image atlas,
     List<RSTransform> transforms,
     List<Rect> rects,
     List<Color>? colors,
     BlendMode blendMode,
     Rect? cullRect,
     Paint paint,
   ) → void
   - একটি atlas image থেকে একাধিক transformed sprites আঁকে।

5. drawPicture(Picture picture) → void
   - Recorded Picture আঁকে।

6. drawParagraph(Paragraph paragraph, Offset offset) → void
   - Text layout engine-এর Paragraph আঁকে।

7. drawShadow(
     Path path,
     Color color,
     double elevation,
     bool transparentOccluder,
   ) → void
   - Path-এর নিচে shadow আঁকে।

================================================================================
🇧🇩 4.3 CANVAS – TRANSFORM METHODS
================================================================================

1. save() → int
   - Current Canvas state save করে এবং save count ফেরত দেয়।

2. saveLayer(Rect? bounds, Paint paint) → int
   - নতুন compositing layer-এ drawing শুরু করে।
   - Restore করলে layer আগের Canvas-এ composite হয়।

3. restore() → void
   - সর্বশেষ save state restore করে।

4. restoreToCount(int count) → void
   - নির্দিষ্ট save count পর্যন্ত restore করে।

5. getSaveCount() → int
   - Current save stack count।

6. translate(double dx, double dy) → void
   - Coordinate system translate করে।

7. scale(double sx, [double? sy]) → void
   - Coordinate system scale করে।
   - sy null হলে sx-এর সমান।

8. rotate(double radians) → void
   - Coordinate system rotate করে।

9. skew(double sx, double sy) → void
   - Coordinate system skew করে।

10. transform(Float64List matrix4) → void
    - Matrix4 values দিয়ে transform apply করে।
    - Float64List-এর জন্য dart:typed_data import করতে হয়।

11. getTransform() → Float64List
    - Current Canvas transform matrix ফেরত দেয়।

================================================================================
🇧🇩 4.4 CANVAS – CLIPPING AND QUERY METHODS
================================================================================

1. clipRect(
     Rect rect, {
       ClipOp clipOp = ClipOp.intersect,
       bool doAntiAlias = true,
     }
   ) → void
   - Rect-এর মধ্যে drawing clip করে।

2. clipRRect(
     RRect rrect, {
       ClipOp clipOp = ClipOp.intersect,
       bool doAntiAlias = true,
     }
   ) → void
   - Rounded rectangle-এর মধ্যে drawing clip করে।

3. clipPath(
     Path path, {
       ClipOp clipOp = ClipOp.intersect,
       bool doAntiAlias = true,
     }
   ) → void
   - Path-এর মধ্যে drawing clip করে।

4. quickReject(Rect rect) → bool
   - Rect current clip-এর বাইরে সম্পূর্ণভাবে পড়ে কি না পরীক্ষা করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Paint
   - Drawing color, fill/stroke, blend, shader ও effects configure করে।

2. Path
   - Custom geometry তৈরি করে।

3. Offset
   - Point/vector coordinate।

4. Rect
   - Rectangle bounds।

5. RRect
   - Rounded rectangle geometry।

6. Size
   - Width/height।

7. PictureRecorder
   - Canvas drawing commands Picture-এ record করে।

8. Picture
   - Recorded drawing commands ধারণ করে।

9. Paragraph
   - Text layout/painting object।

10. CustomPainter
    - CustomPaint-এর Canvas drawing delegate।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Transform with save/restore

canvas.save();
canvas.translate(20, 20);
canvas.rotate(0.5);
canvas.drawRect(
  const Rect.fromLTWH(0, 0, 80, 40),
  Paint()..color = Colors.teal,
);
canvas.restore();

📌 B. Clip to circle

canvas.save();
canvas.clipPath(
  Path()..addOval(
    Rect.fromCircle(center: const Offset(100, 100), radius: 60),
  ),
);
// Draw content; only the circular area remains visible.
canvas.restore();

📌 C. Save layer
   - BlendMode.dstOut বা opacity compositing দরকার হলে saveLayer() ব্যবহার করো।
   - saveLayer() relatively expensive; প্রয়োজন ছাড়া ব্যবহার করো না।

📌 D. Draw text
   - TextPainter দিয়ে text layout করো।
   - TextPainter.paint(canvas, offset) দিয়ে Canvas-এ draw করো।

📌 E. Coordinate conversion
   - Canvas transform apply করার আগে/পরে point ও Rect position compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Canvas
- Paint
- Path
- Offset
- Rect
- RRect
- Size
- PictureRecorder
- Picture
- Image
- Paragraph
- RSTransform
- BlendMode
- ClipOp
- CustomPainter
- CustomPaint
- TextPainter

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Draw a line, rectangle, circle and oval.
2. Draw a rounded rectangle and an arc.
3. Create a custom Path and draw it.
4. Use Paint fill and stroke styles.
5. Translate and rotate the Canvas.
6. Compare save()/restore() with no save/restore.
7. Clip drawing using clipRect(), clipRRect() and clipPath().
8. Draw text using TextPainter.
9. Record a Picture using PictureRecorder.
10. Build a simple chart or custom illustration using Canvas.

================================================================================
*/
