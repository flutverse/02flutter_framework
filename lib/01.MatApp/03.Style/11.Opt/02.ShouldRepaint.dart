import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const ShouldRepaintPracticeApp());
}

class ShouldRepaintPracticeApp extends StatelessWidget {
  const ShouldRepaintPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('CustomPainter.shouldRepaint Practice'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: CustomPaint(
            size: const Size(240, 160),
            painter: _StylePainter(),
          ),
        ),
      ),
    );
  }
}

class _StylePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.deepPurple;
    canvas.drawCircle(size.center(Offset.zero), 40, paint);
  }

  @override
  bool shouldRepaint(covariant _StylePainter oldDelegate) => false;
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: CustomPainter.shouldRepaint)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 CustomPaint ] ➔ CustomPainter (shouldRepaint)

📌 CustomPainter.shouldRepaint-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - CustomPaint canvas repaint কি কখন চ изпълন হবে তা নিয়ন্ত্রণ করা।
   -'ancienne delegate কে নতুন delegate-এ compare করা।
   - Unnecessary re-paint এড়িয়ে painting performance উন্নত করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - CustomPaint widget:
     - size: Size - CustomPaint এর আকার (width/height)।
     - painter: CustomPainter - সেই painter যাকে paint করতে হবে।
     - willChange: bool - pintor state muutt হবে কি না।
     - isComplex: bool - painter জটিল কি না।
     - foregroundPainter: CustomPainter? - Foreground layer paint করবে।
   - CustomPainter.shouldRepaint(covariant CustomPainter oldDelegate):
     - oldDelegate: CustomPainter - আগের delegate (purane painter)।
     - Return: bool - true কoler সময় repaint হবে, false হলে হবে না।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Repaint Decision
   - Delegate Comparison
   - Performance Optimization
   - Canvas Paint Control
   - CustomPainter Lifecycle

4. Child Relationship:
   - CustomPaint একটি Single Child Widget।
   - CustomPainter নিজস্ব child রাখে না, এট이는 paint logic holder।
   - CustomPaint child হিসেবেCustomPainter accept করে।

5. State Management:
   - CustomPainter은 stateless, state manipulate করে না।
   - shouldRepaint হলো lifecycle method,repaint decisiones জন্য override করা হয়।
   - Return true: নতুন frame এ repaint হবে।
   - Return false: আগের paint reuse করা হবে (repaint বাদ পড়বে)।

6. গুরুত্বপূর্ণ বিষয় (Important Notes):
   - default shouldRepaint returns false (repaint বাদ পড়ে)।
   - Dynamic content (animation) এর জন্য return true দিয়ে দিতে হবে।
   - Static content এর জন্য return false দিয়ে performance পাওয়া যায়।
   - shouldRepaint কেবল delegate change হলে invoked হয়, frames এ 자동 नहीं।
   - Optimize করার জন্য delegate comparison logic ব্যবহার করা যেতে পারে।

📌 শেখার লক্ষ্য (Learning Objectives):
   - shouldRepaint কেন override করা হয়।
   - When to return true vs false।
   - CustomPaint painter lifecycle বোঝা।
   - Repaint decision এর performance প্রভাব বিশ্লেষণ করা।

================================================================================
🇧🇩 3. CUSTOMPAINTER – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

CustomPainter({
  // 1. shouldRepaint (method, override)
  // Signature: bool shouldRepaint(covariant CustomPainter oldDelegate)
  // Default: false (if not overridden)
  // Return true: repaint on next frame.
  // Return false: reuse previous paint.
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate),

  // 2. paint (method, required override)
  // Signature: void paint(Canvas canvas, Size size)
  @override
  void paint(Canvas canvas, Size size),

  // 3. shouldRebuildSemantics (method, optional override)
  // Signature: bool shouldRebuildSemantics(covariant CustomPainter oldDelegate)
  // Default: false
  @override
  bool shouldRebuildSemantics(covariant CustomPainter oldDelegate),
})

*/
/*
================================================================================
🇧🇩 4. CUSTOMPAINT – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

CustomPaint({
  // 1. painter
  // Type: CustomPainter
  // Required: Yes
  // The painter responsible for drawing on the canvas.
  required CustomPainter painter,

  // 2. size
  // Type: Size?
  // Default: Size.zero (from constraints)
  // CustomPaint এর ব 어린 boyler size।
  Size? size,

  // 3. willChange
  // Type: bool?
  // Default: null
  // Whether the painter state will change next frame.
  bool? willChange,

  // 4. isComplex
  // Type: bool?
  // Default: null
  // Whether painting is expensive.
  bool? isComplex,

  // 5. foregroundPainter
  // Type: CustomPainter?
  // Default: null
  // An optional painter for foreground layer.
  CustomPainter? foregroundPainter,
})

*/
/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic CustomPainter with shouldRepaint (static - no repaint)

class StaticPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawCircle(size.center(Offset.zero), 40, Paint()..color = Colors.blue);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

CustomPaint(
  size: const Size(200, 200),
  painter: StaticPainter(),
)

📌 B. CustomPainter with dynamic repaint (animation)

class AnimatedPainter extends CustomPainter {
  final double progress;
  AnimatedPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawCircle(Offset(size.width * progress, 50), 20, Paint()..color = Colors.red);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return (oldDelegate as AnimatedPainter).progress != progress;
  }
}

📌 C. CustomPaint with foregroundPainter

CustomPaint(
  size: const Size(200, 200),
  painter: BackgroundPainter(),
  foregroundPainter: ForegroundPainter(),
)

📌 D. CustomPaint with willChange and isComplex hints

CustomPaint(
  size: const Size(300, 200),
  painter: ComplexChartPainter(),
  willChange: false,
  isComplex: true,
)

📌 E. Important Related Classes:
   - CustomPaint
   - CustomPainter
   - Canvas
   - Paint
   - Path
   - RepaintBoundary (wrap expensive painters)
   - AnimationController (drive dynamic repaint)

📌 F. Practice Tasks:
   1. Create a static CustomPainter with shouldRepaint returning false.
   2. Create an animated CustomPainter where shouldRepaint compares delegate values.
   3. Wrap an expensive CustomPaint inside RepaintBoundary to avoid repaint.
   4. Use foregroundPainter to layer drawings.
   5. Use PerformanceOverlay to see repaint regions during animation.

================================================================================
*/