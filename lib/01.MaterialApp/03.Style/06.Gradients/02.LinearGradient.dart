import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const LinearGradientPracticeApp());

class LinearGradientPracticeApp extends StatelessWidget {
  const LinearGradientPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('LinearGradient Practice')),
        body: Center(
          child: Container(
            width: 280,
            height: 180,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF80CBC4),
                  Colors.teal,
                  Color(0xFF004D40),
                ],
                stops: [0.0, 0.55, 1.0],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Center(
              child: Text(
                'LinearGradient',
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

1. LinearGradient একটি Gradient-এর concrete implementation।
2. begin gradient-এর stop 0.0-এর anchor point।
3. end gradient-এর stop 1.0-এর anchor point।
4. colors list gradient-এর color sequence নির্ধারণ করে।
5. stops list প্রতিটি color-এর normalized position নির্ধারণ করে।
6. BoxDecoration.gradient gradient-টি box-এর মধ্যে paint করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – LINEARGRADIENT
================================================================================

📌 LinearGradient কী?
   - একটি straight direction বরাবর smooth color transition তৈরি করে।
   - begin ও end দুইটি anchor point-এর মাধ্যমে gradient vector নির্ধারণ করে।
   - BoxDecoration, ShapeDecoration, ShaderMask ও custom painting-এ ব্যবহার হয়।

📌 Important concepts:
   1. begin stop 0.0-এর position।
   2. end stop 1.0-এর position।
   3. Alignment values paint box-এর relative coordinate।
   4. colors-এ কমপক্ষে দুইটি Color থাকতে হবে।
   5. stops null হলে colors সমান interval-এ distribute হয়।
   6. stops length অবশ্যই colors length-এর সমান।
   7. tileMode gradient vector-এর বাইরের area-এর color নির্ধারণ করে।
   8. transform শুধু gradient shader transform করে।
   9. AlignmentDirectional ব্যবহার করলে TextDirection প্রয়োজন হতে পারে।

📌 TileMode:
   - clamp: edge-এর nearest color ধরে রাখে।
   - repeated: gradient বারবার repeat করে।
   - mirror: gradient alternating direction-এ repeat করে।
   - decal: gradient bounds-এর বাইরে transparent রাখে।

📌 শেখার লক্ষ্য:
   - Gradient direction নির্ধারণ করা।
   - Custom color stops তৈরি করা।
   - TileMode-এর পার্থক্য বোঝা।
   - GradientTransform ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – LINEARGRADIENT
================================================================================

📌 Constructor:

const LinearGradient({
  AlignmentGeometry begin = Alignment.centerLeft,
  AlignmentGeometry end = Alignment.centerRight,
  required List<Color> colors,
  List<double>? stops,
  TileMode tileMode = TileMode.clamp,
  GradientTransform? transform,
})

1. begin → AlignmentGeometry
   - Default Alignment.centerLeft।
   - Stop 0.0-এর anchor position।

2. end → AlignmentGeometry
   - Default Alignment.centerRight।
   - Stop 1.0-এর anchor position।

3. colors → List<Color>
   - Required।
   - কমপক্ষে দুইটি Color থাকতে হবে।

4. stops → List<double>?
   - Default null।
   - Color-এর normalized position; 0.0–1.0 range।

5. tileMode → TileMode
   - Default TileMode.clamp।
   - Gradient bounds-এর বাইরে shader behavior।

6. transform → GradientTransform?
   - Default null।
   - Gradient shader-এ transformation apply করে।

================================================================================
🇧🇩 4.1 LINEARGRADIENT – PROPERTIES
================================================================================

1. begin → AlignmentGeometry
   - Start anchor; stop 0.0।

2. end → AlignmentGeometry
   - End anchor; stop 1.0।

3. colors → List<Color>
   - Color sequence; inherited from Gradient।

4. stops → List<double>?
   - Color stop positions; inherited from Gradient।

5. tileMode → TileMode
   - Gradient bounds-এর বাইরের tile behavior।

6. transform → GradientTransform?
   - Shader transformation; inherited from Gradient।

================================================================================
🇧🇩 4.2 LINEARGRADIENT – METHODS
================================================================================

1. createShader(Rect rect, {TextDirection? textDirection}) → Shader
   - নির্দিষ্ট Rect-এর জন্য gradient Shader তৈরি করে।

2. fromColor(Color color) → LinearGradient
   - সব gradient colors একই color দিয়ে replace করে।

3. scale(double factor) → LinearGradient
   - Gradient colors-এর alpha scale করে।

4. withOpacity(double opacity) → LinearGradient
   - সব color-এর opacity নির্দিষ্ট value-তে পরিবর্তন করে।

5. LinearGradient.lerp(
     LinearGradient? a,
     LinearGradient? b,
     double t,
   ) → LinearGradient?
   - দুইটি LinearGradient-এর মধ্যে interpolation করে।

6. lerpFrom(Gradient? a, double t) → Gradient?
   - Protected override hook; অন্য Gradient থেকে current LinearGradient-এ interpolate করতে ব্যবহৃত হয়।

7. lerpTo(Gradient? b, double t) → Gradient?
   - Protected override hook; current LinearGradient থেকে অন্য Gradient-এ interpolate করতে ব্যবহৃত হয়।

================================================================================
🇧🇩 4.3 ALIGNMENT AND TILEMODE
================================================================================

📌 Common Alignment values:
   - Alignment.topLeft
   - Alignment.topCenter
   - Alignment.topRight
   - Alignment.centerLeft
   - Alignment.center
   - Alignment.centerRight
   - Alignment.bottomLeft
   - Alignment.bottomCenter
   - Alignment.bottomRight

📌 TileMode values:
   1. TileMode.clamp
   2. TileMode.repeated
   3. TileMode.mirror
   4. TileMode.decal

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Gradient
   - LinearGradient-এর abstract base class।

2. RadialGradient
   - Center থেকে outward color transition।

3. SweepGradient
   - Center-এর চারপাশে angular color transition।

4. GradientTransform
   - Shader transformation-এর base class।

5. GradientRotation
   - Gradient rotate করে।

6. TileMode
   - Shader-এর বাইরের area-এর behavior নির্ধারণ করে।

7. BoxDecoration
   - LinearGradient box background-এ paint করে।

8. ShapeDecoration
   - LinearGradient shape-এর ভিতরে paint করে।

9. ShaderMask
   - Child-এর উপর gradient shader mask apply করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Vertical gradient

const LinearGradient(
  colors: [Colors.teal, Colors.yellow, Colors.teal],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
);

📌 B. Horizontal gradient

const LinearGradient(
  colors: [Colors.teal, Colors.teal],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);

📌 C. Custom stops

const LinearGradient(
  colors: [Colors.teal, Colors.yellow, Colors.teal],
  stops: [0.0, 0.25, 1.0],
);

📌 D. Repeated gradient

const LinearGradient(
  colors: [Colors.teal, Colors.teal],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  tileMode: TileMode.repeated,
);

📌 E. Mirror gradient

const LinearGradient(
  colors: [Colors.teal, Colors.teal],
  tileMode: TileMode.mirror,
);

📌 F. Rotated gradient

const LinearGradient(
  colors: [Colors.teal, Colors.teal],
  transform: GradientRotation(0.785398),
);

📌 G. Directional alignment

const LinearGradient(
  colors: [Colors.teal, Colors.teal],
  begin: AlignmentDirectional.centerStart,
  end: AlignmentDirectional.centerEnd,
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- LinearGradient
- Gradient
- GradientTransform
- GradientRotation
- Alignment
- AlignmentDirectional
- AlignmentGeometry
- TileMode
- Shader
- BoxDecoration
- ShapeDecoration
- ShaderMask

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a horizontal and a vertical gradient.
2. Create a diagonal gradient.
3. Add three colors with custom stops.
4. Compare TileMode.clamp and repeated.
5. Compare TileMode.mirror and decal.
6. Rotate the gradient using GradientRotation.
7. Use AlignmentDirectional in an RTL layout.
8. Change gradient opacity using withOpacity().
9. Animate between two LinearGradient objects.
10. Use LinearGradient in BoxDecoration and ShaderMask.

================================================================================
*/
