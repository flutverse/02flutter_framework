import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const GradientPracticeApp());

class GradientPracticeApp extends StatelessWidget {
  const GradientPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Gradient Practice')),
        body: Center(
          child: Container(
            width: 280,
            height: 180,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Colors.teal.shade200,
                  Colors.teal,
                  Colors.teal.shade900,
                ],
                stops: [0.0, 0.55, 1.0],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Center(
              child: Text(
                'Gradient',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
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

1. Gradient হলো LinearGradient, RadialGradient ও SweepGradient-এর common abstract API।
2. BoxDecoration.gradient একটি Gradient object গ্রহণ করে।
3. colors list gradient-এর color stops নির্ধারণ করে।
4. stops list প্রতিটি color কোথায় থাকবে তা 0.0–1.0 range-এ নির্ধারণ করে।
5. begin ও end LinearGradient-এর direction নির্ধারণ করে।
6. Gradient নিজে Widget নয়; এটি Shader তৈরির painting configuration।

================================================================================
🇧🇩 3. LEARNING TOPIC – GRADIENT
================================================================================

📌 Gradient কী?
   - একাধিক color-এর মধ্যে continuous transition তৈরি করে।
   - এটি abstract painting class; LinearGradient, RadialGradient ও SweepGradient implement করে।
   - BoxDecoration, ShapeDecoration, ShaderMask ও custom painting-এ ব্যবহার হয়।

📌 Gradient types:
   1. LinearGradient: একটি straight direction বরাবর color transition।
   2. RadialGradient: একটি center/focal point থেকে outward transition।
   3. SweepGradient: একটি center-এর চারপাশে angular transition।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. colors-এ কমপক্ষে দুইটি Color থাকতে হবে।
   2. stops null হলে colors সমান interval-এ distribute হয়।
   3. stops দিলে colors-এর সংখ্যার সঙ্গে stops-এর সংখ্যা match করতে হবে।
   4. stops 0.0 থেকে 1.0 range-এ এবং ascending order-এ থাকবে।
   5. transform পুরো Canvas নয়, শুধু gradient shader transform করে।
   6. createShader(Rect) নির্দিষ্ট area-এর জন্য Shader তৈরি করে।
   7. tileMode subclass constructor-এ configure হয়; Gradient base class-এ নয়।
   8. TextDirection-dependent AlignmentDirectional ব্যবহার করলে createShader-এ
      TextDirection দিতে হবে।

📌 শেখার লক্ষ্য:
   - Gradient base class-এর common API বোঝা।
   - colors ও stops configure করা।
   - Linear/Radial/Sweep gradient-এর পার্থক্য বোঝা।
   - Shader ও GradientTransform-এর ভূমিকা বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – GRADIENT
================================================================================

📌 Abstract constructor:

const Gradient({
  required List<Color> colors,
  List<double>? stops,
  GradientTransform? transform,
})

1. colors → List<Color>
   - Required।
   - কমপক্ষে দুইটি color থাকতে হবে।
   - Gradient transition-এর color sequence।

2. stops → List<double>?
   - Default null।
   - প্রতিটি color-এর normalized position।
   - values 0.0–1.0 range-এ ascending order-এ থাকবে।
   - List length colors-এর সমান হতে হবে।

3. transform → GradientTransform?
   - Default null।
   - Gradient shader-এ transformation apply করে।
   - Canvas বা পুরো widget geometry transform করে না।

================================================================================
🇧🇩 4.1 GRADIENT – PROPERTIES
================================================================================

1. colors → List<Color>
   - Gradient-এর color sequence।

2. stops → List<double>?
   - Color stop position list।

3. transform → GradientTransform?
   - Shader transformation configuration।

================================================================================
🇧🇩 4.2 GRADIENT – METHODS
================================================================================

1. createShader(
     Rect rect, {
       TextDirection? textDirection,
     }
   ) → Shader
   - নির্দিষ্ট Rect fill করার জন্য Shader তৈরি করে।
   - Direction-dependent gradient হলে TextDirection দিতে হবে।

2. scale(double factor) → Gradient
   - Gradient properties scale করে।
   - factor 0.0 হলে gradient invisible/transparent variant হয়।

3. withOpacity(double opacity) → Gradient
   - Gradient-এর সব color-এর opacity নির্দিষ্ট value-তে পরিবর্তন করে।

4. fromColor(Color color) → Gradient
   - Gradient-এর সব color replace করে uniform-color gradient তৈরি করে।

5. lerpFrom(Gradient? a, double t) → Gradient?
   - অন্য Gradient থেকে current Gradient-এ interpolate করে।

6. lerpTo(Gradient? b, double t) → Gradient?
   - Current Gradient থেকে অন্য Gradient-এ interpolate করে।

7. Gradient.lerp(Gradient? a, Gradient? b, double t) → Gradient?
   - দুইটি Gradient-এর মধ্যে linear interpolation করে।

================================================================================
🇧🇩 4.3 GRADIENTTRANSFORM – RELATED API
================================================================================

📌 GradientTransform abstract class:

abstract class GradientTransform {
  const GradientTransform();

  Matrix4? transform(
    Rect bounds, {
    TextDirection? textDirection,
  });
}

1. transform()
   - Gradient shader-এর জন্য Matrix4 transformation ফেরত দেয়।
   - bounds ও optional TextDirection-এর উপর নির্ভর করতে পারে।

📌 GradientRotation(double radians)
   - নির্দিষ্ট radians angle-এ gradient rotate করে।
   - এটি GradientTransform-এর concrete implementation।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. LinearGradient
   - Straight line বরাবর gradient তৈরি করে।

2. RadialGradient
   - Center থেকে outward gradient তৈরি করে।

3. SweepGradient
   - Center-এর চারপাশে angular gradient তৈরি করে।

4. GradientTransform
   - Gradient shader transform করার base class।

5. GradientRotation
   - Gradient rotate করে।

6. Shader
   - Canvas painting-এর color source।

7. TileMode
   - Gradient bounds-এর বাইরে shader কীভাবে repeat করবে তা নির্ধারণ করে।

8. BoxDecoration
   - gradient property-তে Gradient গ্রহণ করে।

9. ShapeDecoration
   - Shape-এর মধ্যে gradient paint করে।

10. ShaderMask
    - Child-এর উপর shader mask apply করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Color stops

const LinearGradient(
  colors: [Colors.teal, Colors.yellow, Colors.teal],
  stops: [0.0, 0.4, 1.0],
);

📌 B. Gradient rotation

const LinearGradient(
  colors: [Colors.teal, Colors.teal],
  transform: GradientRotation(0.785398),
);

📌 C. Radial gradient

const RadialGradient(
  colors: [Colors.teal, Colors.teal],
  center: Alignment.center,
  radius: 0.8,
);

📌 D. Sweep gradient

const SweepGradient(
  colors: [Colors.teal, Colors.yellow, Colors.teal, Colors.teal],
  startAngle: 0,
  endAngle: 6.283185,
);

📌 E. Change opacity

final faded = const LinearGradient(
  colors: [Colors.teal, Colors.teal],
).withOpacity(0.4);

📌 F. Replace all colors

final uniform = const LinearGradient(
  colors: [Colors.teal, Colors.teal],
).fromColor(Colors.teal);

📌 G. Interpolate gradients

final middle = Gradient.lerp(
  const LinearGradient(colors: [Colors.teal, Colors.teal]),
  const RadialGradient(colors: [Colors.teal, Colors.teal]),
  0.5,
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Gradient
- LinearGradient
- RadialGradient
- SweepGradient
- GradientTransform
- GradientRotation
- Shader
- TileMode
- BoxDecoration
- ShapeDecoration
- ShaderMask
- Color
- Rect
- Matrix4

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a LinearGradient with two colors.
2. Add a third color and custom stops.
3. Compare top-to-bottom and diagonal gradients.
4. Create a RadialGradient with a custom center and radius.
5. Create a SweepGradient with custom startAngle and endAngle.
6. Rotate a gradient using GradientRotation.
7. Change gradient opacity using withOpacity().
8. Replace gradient colors using fromColor().
9. Interpolate two gradients using Gradient.lerp().
10. Use a gradient in BoxDecoration, ShapeDecoration and ShaderMask.

================================================================================
*/
