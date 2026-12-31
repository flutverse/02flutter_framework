import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const RadialGradientPracticeApp());

class RadialGradientPracticeApp extends StatelessWidget {
  const RadialGradientPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('RadialGradient Practice')),
        body: Center(
          child: Container(
            width: 280,
            height: 180,
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                colors: [
                  Color(0xFF80CBC4),
                  Colors.teal,
                  Color(0xFF004D40),
                ],
                stops: [0.0, 0.55, 1.0],
                center: Alignment.topLeft,
                radius: 0.9,
              ),
            ),
            child: const Center(
              child: Text(
                'RadialGradient',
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

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. RadialGradient একটি Gradient-এর concrete implementation।
2. center gradient-এর central point নির্ধারণ করে।
3. radius paint box-এর shortest side-এর fraction হিসেবে outer ring-এর দূরত্ব নির্ধারণ করে।
4. colors list center থেকে outer radius পর্যন্ত color sequence নির্ধারণ করে।
5. stops list concentric color ring-এর normalized position নির্ধারণ করে।
6. BoxDecoration.gradient radial shader-টি box-এর মধ্যে paint করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – RADIALGRADIENT
================================================================================

📌 RadialGradient কী?
   - একটি center point থেকে চারদিকে outward color transition তৈরি করে।
   - Center ও radius-এর মাধ্যমে circular gradient area নির্ধারণ করে।
   - focal/focalRadius ব্যবহার করলে two-point conical radial gradient তৈরি করা যায়।

📌 Important concepts:
   1. center default Alignment.center।
   2. radius default 0.5।
   3. radius paint box-এর shortest side-এর fraction।
   4. focal optional; center থেকে focal-এর দিকে gradient focus সরায়।
   5. focalRadius default 0.0; focal point-এর radius নির্ধারণ করে।
   6. colors-এ কমপক্ষে দুইটি Color থাকতে হবে।
   7. stops length colors length-এর সমান হতে হবে।
   8. tileMode outer radius-এর বাইরে shader behavior নির্ধারণ করে।
   9. transform শুধু gradient shader transform করে।
   10. AlignmentDirectional ব্যবহার করলে TextDirection প্রয়োজন হতে পারে।
   11. focalRadius > 0 হলে center ও focal দুটোই resolved Offset.zero হওয়া যাবে না।

📌 শেখার লক্ষ্য:
   - Center ও radius configure করা।
   - Focal point দিয়ে two-point radial gradient তৈরি করা।
   - Stops ও TileMode ব্যবহার করা।
   - RadialGradient ও LinearGradient তুলনা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – RADIALGRADIENT
================================================================================

📌 Constructor:

const RadialGradient({
  AlignmentGeometry center = Alignment.center,
  double radius = 0.5,
  required List<Color> colors,
  List<double>? stops,
  TileMode tileMode = TileMode.clamp,
  AlignmentGeometry? focal,
  double focalRadius = 0.0,
  GradientTransform? transform,
})

1. center → AlignmentGeometry
   - Default Alignment.center।
   - Radial gradient-এর central point।

2. radius → double
   - Default 0.5।
   - Paint box-এর shortest side-এর fraction হিসেবে outer ring radius।

3. colors → List<Color>
   - Required।
   - কমপক্ষে দুইটি Color থাকতে হবে।

4. stops → List<double>?
   - Default null।
   - Concentric color ring-এর normalized positions।

5. tileMode → TileMode
   - Default TileMode.clamp।
   - Outer radius-এর বাইরের area-এর shader behavior।

6. focal → AlignmentGeometry?
   - Default null।
   - Two-point conical gradient-এর focal point।

7. focalRadius → double
   - Default 0.0।
   - Focal point-এর radius; shortest side-এর fraction।

8. transform → GradientTransform?
   - Default null।
   - Shader transformation।

================================================================================
🇧🇩 4.1 RADIALGRADIENT – PROPERTIES
================================================================================

1. center → AlignmentGeometry
   - Gradient center position।

2. radius → double
   - Outer radius fraction।

3. focal → AlignmentGeometry?
   - Optional focal point।

4. focalRadius → double
   - Focal circle radius fraction।

5. colors → List<Color>
   - Gradient color sequence।

6. stops → List<double>?
   - Color ring positions।

7. tileMode → TileMode
   - Outside-radius tile behavior।

8. transform → GradientTransform?
   - Shader transformation।

================================================================================
🇧🇩 4.2 RADIALGRADIENT – METHODS
================================================================================

1. createShader(Rect rect, {TextDirection? textDirection}) → Shader
   - নির্দিষ্ট Rect-এর জন্য radial Shader তৈরি করে।

2. fromColor(Color color) → Gradient
   - Gradient-এর সব colors একই color দিয়ে replace করে।
   - Base class implementation একটি LinearGradient return করে; return type হলো Gradient।

3. scale(double factor) → RadialGradient
   - Gradient colors-এর alpha scale করে।

4. withOpacity(double opacity) → RadialGradient
   - সব color-এর opacity নির্দিষ্ট value-তে পরিবর্তন করে।

5. RadialGradient.lerp(
     RadialGradient? a,
     RadialGradient? b,
     double t,
   ) → RadialGradient?
   - দুইটি RadialGradient-এর মধ্যে interpolation করে।

6. lerpFrom(Gradient? a, double t) → Gradient?
   - Protected override hook; অন্য Gradient থেকে current RadialGradient-এ interpolate করতে ব্যবহৃত হয়।

7. lerpTo(Gradient? b, double t) → Gradient?
   - Protected override hook; current RadialGradient থেকে অন্য Gradient-এ interpolate করতে ব্যবহৃত হয়।

================================================================================
🇧🇩 4.3 RADIALGRADIENT – FOCAL POINT
================================================================================

📌 Normal radial gradient:

RadialGradient(
  center: Alignment.center,
  radius: 0.8,
  colors: [Colors.white, Colors.teal],
)

📌 Two-point conical gradient:

RadialGradient(
  center: Alignment.center,
  radius: 0.8,
  focal: Alignment.topLeft,
  focalRadius: 0.15,
  colors: [Colors.yellow, Colors.teal],
)

📌 focal ও focalRadius ব্যবহার করে gradient focus-কে center থেকে সরানো যায়।
📌 focalRadius > 0 হলে center ও focal দুটোই Offset.zero resolve হওয়া যাবে না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Gradient
   - RadialGradient-এর abstract base class।

2. LinearGradient
   - Straight direction বরাবর color transition।

3. SweepGradient
   - Center-এর চারপাশে angular color transition।

4. TileMode
   - Outer radius-এর বাইরে shader behavior নির্ধারণ করে।

5. GradientTransform
   - Shader transformation-এর base class।

6. GradientRotation
   - Gradient rotate করে।

7. BoxDecoration
   - RadialGradient box background-এ paint করে।

8. ShapeDecoration
   - RadialGradient shape-এর ভিতরে paint করে।

9. ShaderMask
   - Child-এর উপর radial shader mask apply করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Centered radial gradient

const RadialGradient(
  colors: [Colors.yellow, Colors.teal],
  center: Alignment.center,
  radius: 0.8,
);

📌 B. Top-left radial gradient

const RadialGradient(
  colors: [Colors.teal, Colors.teal],
  center: Alignment.topLeft,
  radius: 0.8,
);

📌 C. Custom color stops

const RadialGradient(
  colors: [Colors.white, Colors.teal, Colors.black],
  stops: [0.0, 0.3, 1.0],
);

📌 D. Repeated radial gradient

const RadialGradient(
  colors: [Colors.teal, Colors.teal],
  tileMode: TileMode.repeated,
);

📌 E. Focal gradient

const RadialGradient(
  colors: [Colors.yellow, Colors.teal],
  center: Alignment.center,
  focal: Alignment.topLeft,
  focalRadius: 0.15,
);

📌 F. Rotate gradient

const RadialGradient(
  colors: [Colors.teal, Colors.teal],
  transform: GradientRotation(0.785398),
);

📌 G. Animate radial gradients
   - RadialGradient.lerp() দিয়ে center, radius, focal ও colors পরিবর্তন করে transition দেখো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- RadialGradient
- Gradient
- Alignment
- AlignmentDirectional
- AlignmentGeometry
- TileMode
- GradientTransform
- GradientRotation
- Shader
- BoxDecoration
- ShapeDecoration
- ShaderMask

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a centered RadialGradient.
2. Move center to topLeft and bottomRight.
3. Change radius to 0.3, 0.8 and 1.2.
4. Add three colors and custom stops.
5. Compare TileMode.clamp and repeated.
6. Use focal and focalRadius to create a two-point gradient.
7. Rotate the shader using GradientRotation.
8. Use AlignmentDirectional in an RTL layout.
9. Animate two RadialGradient objects.
10. Compare RadialGradient and LinearGradient.

================================================================================
*/
