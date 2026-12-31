import 'dart:math' as math;

import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SweepGradientPracticeApp());

class SweepGradientPracticeApp extends StatelessWidget {
  const SweepGradientPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('SweepGradient Practice')),
        body: Center(
          child: Container(
            width: 240,
            height: 240,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: SweepGradient(
                colors: [
                  Color(0xFF80CBC4),
                  Color(0xFF009688),
                  Color(0xFF00695C),
                  Colors.teal.shade200,
                ],
                stops: [0.0, 0.33, 0.66, 1.0],
                center: Alignment.center,
                startAngle: 0,
                endAngle: math.pi * 2,
              ),
            ),
            child: const Center(
              child: Text(
                'SweepGradient',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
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

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. SweepGradient একটি Gradient-এর concrete implementation।
2. center gradient-এর center point নির্ধারণ করে।
3. startAngle stop 0.0-এর angle নির্ধারণ করে।
4. endAngle stop 1.0-এর angle নির্ধারণ করে।
5. Angles radians-এ এবং positive direction clockwise।
6. colors ও stops angular direction বরাবর color transition নির্ধারণ করে।
7. endAngle: 2π একটি full-circle sweep তৈরি করে।
8. BoxShape.circle gradient-কে circular box-এর মধ্যে paint করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SWEEPGRADIENT
================================================================================

📌 SweepGradient কী?
   - একটি center point-এর চারপাশে angular direction-এ color transition তৈরি করে।
   - startAngle থেকে endAngle পর্যন্ত sweep sector paint করে।
   - Circular progress ring, color wheel ও angular effects-এ ব্যবহার করা যায়।

📌 Important concepts:
   1. center default Alignment.center।
   2. startAngle default 0.0 radians।
   3. endAngle default math.pi * 2 radians।
   4. Angle positive x-axis থেকে clockwise মাপা হয়।
   5. startAngle stop 0.0-এর position।
   6. endAngle stop 1.0-এর position।
   7. colors-এ কমপক্ষে দুইটি Color থাকতে হবে।
   8. stops length colors length-এর সমান হতে হবে।
   9. tileMode sector-এর বাইরের area নির্ধারণ করে।
   10. transform gradient shader transform করে।
   11. SweepGradient-এ clockwise boolean parameter নেই; angle values sweep direction নির্ধারণ করে।

📌 শেখার লক্ষ্য:
   - Radian angle ব্যবহার করা।
   - Partial ও full sweep তৈরি করা।
   - TileMode দিয়ে sector-এর বাইরের area নিয়ন্ত্রণ করা।
   - Circular progress/ring effect তৈরি করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SWEEPGRADIENT
================================================================================

📌 Constructor:

const SweepGradient({
  AlignmentGeometry center = Alignment.center,
  double startAngle = 0.0,
  double endAngle = math.pi * 2,
  required List<Color> colors,
  List<double>? stops,
  TileMode tileMode = TileMode.clamp,
  GradientTransform? transform,
})

1. center → AlignmentGeometry
   - Default Alignment.center।
   - Sweep gradient-এর center point।

2. startAngle → double
   - Default 0.0 radians।
   - Stop 0.0-এর angle।

3. endAngle → double
   - Default math.pi * 2 radians।
   - Stop 1.0-এর angle।

4. colors → List<Color>
   - Required।
   - কমপক্ষে দুইটি Color থাকতে হবে।

5. stops → List<double>?
   - Default null।
   - Angular color positions; 0.0–1.0 range।

6. tileMode → TileMode
   - Default TileMode.clamp।
   - startAngle/endAngle sector-এর বাইরের area-এর behavior।

7. transform → GradientTransform?
   - Default null।
   - Gradient shader transformation।

================================================================================
🇧🇩 4.1 SWEEPGRADIENT – PROPERTIES
================================================================================

1. center → AlignmentGeometry
   - Gradient center position।

2. startAngle → double
   - Start angle in radians।

3. endAngle → double
   - End angle in radians।

4. colors → List<Color>
   - Color sequence।

5. stops → List<double>?
   - Color stop positions।

6. tileMode → TileMode
   - Sector-এর বাইরের tile behavior।

7. transform → GradientTransform?
   - Shader transformation।

================================================================================
🇧🇩 4.2 SWEEPGRADIENT – METHODS
================================================================================

1. createShader(Rect rect, {TextDirection? textDirection}) → Shader
   - নির্দিষ্ট Rect-এর জন্য sweep Shader তৈরি করে।

2. fromColor(Color color) → Gradient
   - Gradient-এর সব colors একই color দিয়ে replace করে।
   - Base class implementation একটি LinearGradient return করে; return type হলো Gradient।

3. scale(double factor) → SweepGradient
   - Gradient colors-এর alpha scale করে।

4. withOpacity(double opacity) → SweepGradient
   - সব color-এর opacity নির্দিষ্ট value-তে পরিবর্তন করে।

5. SweepGradient.lerp(
     SweepGradient? a,
     SweepGradient? b,
     double t,
   ) → SweepGradient?
   - দুইটি SweepGradient-এর মধ্যে interpolation করে।

6. lerpFrom(Gradient? a, double t) → Gradient?
   - Protected override hook; অন্য Gradient থেকে current SweepGradient-এ interpolate করতে ব্যবহৃত হয়।

7. lerpTo(Gradient? b, double t) → Gradient?
   - Protected override hook; current SweepGradient থেকে অন্য Gradient-এ interpolate করতে ব্যবহৃত হয়।

================================================================================
🇧🇩 4.3 SWEEPGRADIENT – ANGLE AND TILEMODE
================================================================================

📌 Angle reference:
   - 0 radians = right / positive x-axis।
   - π/2 radians = down।
   - π radians = left।
   - 3π/2 radians = up।
   - 2π radians = full revolution।

📌 TileMode:
   1. TileMode.clamp
   2. TileMode.repeated
   3. TileMode.mirror
   4. TileMode.decal

📌 TileMode.decal ব্যবহার করলে angular sector-এর বাইরে transparent থাকে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Gradient
   - SweepGradient-এর abstract base class।

2. LinearGradient
   - Straight direction বরাবর color transition।

3. RadialGradient
   - Center থেকে outward color transition।

4. TileMode
   - Sweep sector-এর বাইরের shader behavior।

5. GradientTransform
   - Shader transformation-এর base class।

6. GradientRotation
   - Gradient rotate করে।

7. BoxDecoration
   - SweepGradient box background-এ paint করে।

8. ShapeDecoration
   - SweepGradient shape-এর ভিতরে paint করে।

9. ShaderMask
   - Child-এর উপর sweep shader mask apply করে।

10. CircularProgressIndicator
    - Progress ring UI; custom SweepGradient দিয়ে custom ring effect তৈরি করা যায়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Full circle

const SweepGradient(
  colors: [Colors.teal, Colors.yellow, Colors.teal, Colors.teal],
  startAngle: 0,
  endAngle: math.pi * 2,
);

📌 B. Half sweep

const SweepGradient(
  colors: [Colors.teal, Colors.teal],
  startAngle: 0,
  endAngle: math.pi,
);

📌 C. Custom center

const SweepGradient(
  colors: [Colors.teal, Colors.teal, Colors.teal],
  center: Alignment.topLeft,
);

📌 D. Custom stops

const SweepGradient(
  colors: [Colors.teal, Colors.yellow, Colors.teal, Colors.teal],
  stops: [0.0, 0.2, 0.6, 1.0],
);

📌 E. Repeated sector

const SweepGradient(
  colors: [Colors.teal, Colors.teal],
  startAngle: 0,
  endAngle: math.pi,
  tileMode: TileMode.repeated,
);

📌 F. Rotated sweep

const SweepGradient(
  colors: [Colors.teal, Colors.teal, Colors.teal],
  transform: GradientRotation(math.pi / 4),
);

📌 G. Progress ring
   - startAngle 0 থেকে শুরু করো।
   - endAngle progress fraction × 2π করো।
   - শেষ color smooth করতে colors list-এর প্রথম color আবার শেষে যোগ করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SweepGradient
- Gradient
- Alignment
- AlignmentGeometry
- TileMode
- GradientTransform
- GradientRotation
- Shader
- BoxDecoration
- ShapeDecoration
- ShaderMask
- CircularProgressIndicator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a full-circle SweepGradient.
2. Change startAngle and endAngle to create a half sweep.
3. Use three or more colors with custom stops.
4. Change center to topLeft and bottomRight.
5. Compare all TileMode values.
6. Rotate the gradient using GradientRotation.
7. Create a circular color wheel.
8. Build a custom progress ring using a dynamic endAngle.
9. Animate between two SweepGradient objects.
10. Compare SweepGradient with RadialGradient.

================================================================================
*/
