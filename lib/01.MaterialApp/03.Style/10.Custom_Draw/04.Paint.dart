import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const PaintPracticeApp());

class PaintPracticeApp extends StatelessWidget {
  const PaintPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Paint Practice')),
        body: Center(
          child: CustomPaint(
            size: const Size(280, 200),
            painter: _PaintPainter(),
          ),
        ),
      ),
    );
  }
}

class _PaintPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final fillPaint = Paint()
      ..color = Colors.teal
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    canvas.drawCircle(
      Offset(size.width * 0.25, size.height * 0.5),
      42,
      fillPaint,
    );

    final strokePaint = Paint()
      ..color = Colors.teal
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    canvas.drawLine(
      Offset(size.width * 0.5, size.height * 0.35),
      Offset(size.width * 0.9, size.height * 0.65),
      strokePaint,
    );

    final gradientPaint = Paint()
      ..shader = LinearGradient(
        colors: [Colors.teal.shade200, Colors.teal.shade900],
      ).createShader(
        Rect.fromLTWH(size.width * 0.5, 20, 100, 50),
      );

    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.5, 20, 100, 50),
      gradientPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _PaintPainter oldDelegate) => false;
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. Paint একটি dart:ui configuration object, যা Canvas drawing-এর appearance নির্ধারণ করে।
2. color ও style দিয়ে filled circle আঁকা হয়েছে।
3. strokeWidth, strokeCap ও strokeJoin দিয়ে line appearance configure করা হয়েছে।
4. isAntiAlias edges smooth করতে সাহায্য করে।
5. shader property-তে LinearGradient Shader দেওয়া হয়েছে।
6. Canvas.drawCircle/drawLine/drawRect Paint object ব্যবহার করে drawing করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – PAINT
================================================================================

📌 Paint কী?
   - Canvas drawing operations-এর visual configuration object।
   - Color, fill/stroke, line width, shader, blend mode, filters ও anti-aliasing নির্ধারণ করে।
   - এটি Widget নয়; Canvas drawing methods-এ parameter হিসেবে ব্যবহৃত হয়।

📌 PaintingStyle:
   - fill: Shape-এর interior fill করে।
   - stroke: Shape-এর outline আঁকে।

📌 Important:
   1. Paint() default black color ও fill style ব্যবহার করে।
   2. strokeWidth শুধু stroke drawing-এ প্রাসঙ্গিক।
   3. strokeCap line-এর endpoint shape নির্ধারণ করে।
   4. strokeJoin connected line segment-এর corner shape নির্ধারণ করে।
   5. shader থাকলে shader drawing color source হিসেবে ব্যবহৃত হয়।
   6. colorFilter shader/color output-এ color effect apply করে।
   7. blendMode source ও destination pixels কীভাবে combine হবে তা নির্ধারণ করে।
   8. isAntiAlias smooth edge rendering-এর hint।
   9. imageFilter ও maskFilter drawing output-এ filter effect apply করে।

📌 শেখার লক্ষ্য:
   - Fill ও stroke configure করা।
   - Line cap/join বোঝা।
   - Shader ও ColorFilter ব্যবহার করা।
   - BlendMode ও filter properties-এর ভূমিকা বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – PAINT
================================================================================

📌 Constructor:

Paint()

   - Default Paint object তৈরি করে।
   - Constructor-এ named parameters নেই; properties পরে set করা হয়।

📌 Properties:

1. color → Color
   - Default opaque black।
   - Solid drawing color।

2. blendMode → BlendMode
   - Source/destination pixel blending behavior।
   - Default BlendMode.srcOver।

3. style → PaintingStyle
   - Default PaintingStyle.fill।
   - fill অথবা stroke।

4. strokeWidth → double
   - Default 0.0।
   - Stroke-এর width; 0.0 hairline।

5. strokeCap → StrokeCap
   - Default StrokeCap.butt।
   - Line endpoint shape।

6. strokeJoin → StrokeJoin
   - Default StrokeJoin.miter।
   - Connected stroke segments-এর join shape।

7. strokeMiterLimit → double
   - Default 4.0।
   - Miter join-এর maximum miter ratio।

8. shader → Shader?
   - Drawing-এর color source হিসেবে shader।

9. colorFilter → ColorFilter?
   - Color transformation।

10. imageFilter → ImageFilter?
    - Image/filter effect।

11. maskFilter → MaskFilter?
    - Blur/mask effect।

12. filterQuality → FilterQuality
    - Image/shader filtering quality; default FilterQuality.none।

13. isAntiAlias → bool
    - Default true।
    - Edge anti-aliasing enable করে।

14. invertColors → bool
    - Default false।
    - Color inversion hint।

================================================================================
🇧🇩 4.1 PAINTINGSTYLE – ENUM VALUES
================================================================================

1. PaintingStyle.fill
   - Shape interior fill করে।

2. PaintingStyle.stroke
   - Shape outline আঁকে।

================================================================================
🇧🇩 4.2 STROKECAP – ENUM VALUES
================================================================================

1. StrokeCap.butt
   - Line endpoint ঠিক endpoint-এ শেষ হয়।

2. StrokeCap.round
   - Line endpoint rounded হয়।

3. StrokeCap.square
   - Line endpoint square extension পায়।

================================================================================
🇧🇩 4.3 STROKEJOIN – ENUM VALUES
================================================================================

1. StrokeJoin.miter
   - Connected line segments sharp corner তৈরি করে।

2. StrokeJoin.round
   - Corner rounded হয়।

3. StrokeJoin.bevel
   - Corner clipped/flattened হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Canvas
   - Paint object দিয়ে drawing operations execute করে।

2. PaintingStyle
   - Fill/stroke mode।

3. StrokeCap
   - Line endpoint style।

4. StrokeJoin
   - Connected stroke corner style।

5. BlendMode
   - Pixel compositing behavior।

6. Shader
   - Gradient/image-based color source।

7. ColorFilter
   - Color transformation।

8. ImageFilter
   - Image processing filter।

9. MaskFilter
   - Blur/mask effect।

10. FilterQuality
    - Sampling quality।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Fill paint

final paint = Paint()
  ..color = Colors.teal
  ..style = PaintingStyle.fill;

📌 B. Stroke paint

final paint = Paint()
  ..color = Colors.teal
  ..style = PaintingStyle.stroke
  ..strokeWidth = 4;

📌 C. Rounded line

final paint = Paint()
  ..color = Colors.teal
  ..strokeWidth = 8
  ..strokeCap = StrokeCap.round;

📌 D. Gradient shader

final paint = Paint()
  ..shader = const LinearGradient(
    colors: [Colors.teal, Colors.teal],
  ).createShader(const Rect.fromLTWH(0, 0, 200, 100));

📌 E. Color filter

final paint = Paint()
  ..colorFilter = const ColorFilter.mode(
    Colors.teal,
    BlendMode.srcATop,
  );

📌 F. Blend mode
   - BlendMode.srcOver, multiply, screen, dstOut ইত্যাদি compare করো।
   - saveLayer() ছাড়া কিছু blend mode পূর্ববর্তী drawing-এর উপর প্রভাব ফেলতে পারে।

📌 G. Anti-aliasing
   - isAntiAlias true/false করে diagonal line ও circle edge compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Paint
- Canvas
- PaintingStyle
- StrokeCap
- StrokeJoin
- BlendMode
- Shader
- ColorFilter
- ImageFilter
- MaskFilter
- FilterQuality
- LinearGradient
- RadialGradient
- SweepGradient
- CustomPainter
- CustomPaint

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Draw the same shape using fill and stroke.
2. Change strokeWidth from 1 to 12.
3. Compare all StrokeCap values.
4. Compare all StrokeJoin values.
5. Use strokeMiterLimit with sharp corners.
6. Apply a LinearGradient shader.
7. Test ColorFilter with different BlendMode values.
8. Compare anti-aliasing on circles and diagonal lines.
9. Use imageFilter and maskFilter.
10. Create a small icon using different Paint configurations.

================================================================================
*/
