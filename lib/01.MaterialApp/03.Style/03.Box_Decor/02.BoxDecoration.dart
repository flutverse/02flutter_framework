import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const BoxDecorationPracticeApp());

class BoxDecorationPracticeApp extends StatelessWidget {
  const BoxDecorationPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('BoxDecoration Practice')),
        body: Center(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.teal.shade100,
              border: Border.all(
                color: Colors.teal,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(2, 4),
                ),
              ],
            ),
            child: const Padding(
              padding: EdgeInsets.all(32),
              child: Text('BoxDecoration'),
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

1. BoxDecoration একটি concrete Decoration class।
2. color box-এর background fill করে।
3. Border.all() চারপাশে uniform border তৈরি করে।
4. borderRadius rounded rectangle তৈরি করে।
5. boxShadow box-এর পেছনে shadow paint করে।
6. DecoratedBox decoration-টি render করে।
7. Padding child text-কে border edge থেকে দূরে রাখে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – BOXDECORATION
================================================================================

📌 BoxDecoration কী?
   - Rectangular অথবা circular box-এর visual appearance describe করে।
   - Decoration class extend করে।
   - Color, gradient, image, border, rounded corner ও shadow configure করতে ব্যবহৃত হয়।

📌 কোথায় ব্যবহার হয়?
   - DecoratedBox(decoration: ...)
   - Container(decoration: ...)
   - Decoration গ্রহণ করে এমন অন্যান্য API।

📌 Painting order:
   1. boxShadow box-এর পেছনে paint হয়।
   2. color background fill করে।
   3. gradient color-এর উপরে paint হয়।
   4. image gradient-এর উপরে paint হয়।
   5. border body-এর উপরে paint হয়।

📌 গুরুত্বপূর্ণ নিয়ম:
   1. shape default BoxShape.rectangle।
   2. shape BoxShape.circle হলে borderRadius কার্যকর হয় না।
   3. borderRadius rectangular shape-এর corner round করে।
   4. color ও gradient একসঙ্গে থাকলে gradient color-এর উপরে paint হয়।
   5. backgroundBlendMode color/gradient background-এর blend behavior নির্ধারণ করে।
   6. BoxDecoration-এর shape/borderRadius child-কে automatically clip করে না।
   7. Child clip করতে ClipRRect/ClipPath বা উপযুক্ত clipping widget ব্যবহার করো।
   8. isComplex true হলে painting cache benefit হতে পারে।

📌 শেখার লক্ষ্য:
   - BoxDecoration constructor ও properties বোঝা।
   - Color, gradient, image, border ও shadow combine করা।
   - Shape এবং clipping-এর পার্থক্য বোঝা।
   - BoxDecoration ও ShapeDecoration তুলনা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – BOXDECORATION
================================================================================

const BoxDecoration({
  Color? color,
  DecorationImage? image,
  BoxBorder? border,
  BorderRadiusGeometry? borderRadius,
  List<BoxShadow>? boxShadow,
  Gradient? gradient,
  BlendMode? backgroundBlendMode,
  BoxShape shape = BoxShape.rectangle,
})

📌 Constructor Parameters:

1. color → Color?
   - Box-এর background color।

2. image → DecorationImage?
   - Box-এর মধ্যে image paint করে।

3. border → BoxBorder?
   - Box-এর edge-এ border আঁকে।
   - Border বা BorderDirectional ব্যবহার করা যায়।

4. borderRadius → BorderRadiusGeometry?
   - Rectangular box-এর corner round করে।
   - shape circle হলে এটি উপেক্ষিত হয়।

5. boxShadow → List<BoxShadow>?
   - Box-এর পেছনে এক বা একাধিক shadow paint করে।

6. gradient → Gradient?
   - Background-এ gradient paint করে।
   - LinearGradient, RadialGradient বা SweepGradient ব্যবহার করা যায়।

7. backgroundBlendMode → BlendMode?
   - Background color/gradient-এর blending mode নির্ধারণ করে।

8. shape → BoxShape
   - Default BoxShape.rectangle।
   - BoxShape.rectangle অথবা BoxShape.circle।

================================================================================
🇧🇩 4.1 BOXDECORATION – PROPERTIES
================================================================================

1. backgroundBlendMode → BlendMode?
   - Color/gradient background blending mode।

2. border → BoxBorder?
   - Border configuration।

3. borderRadius → BorderRadiusGeometry?
   - Rounded rectangle corner configuration।

4. boxShadow → List<BoxShadow>?
   - Shadow list।

5. color → Color?
   - Background color।

6. gradient → Gradient?
   - Background gradient।

7. image → DecorationImage?
   - Background image।

8. shape → BoxShape
   - Rectangle/circle shape।

9. isComplex → bool
   - Painting cache benefit হবে কি না; inherited Decoration property।

10. padding → EdgeInsetsGeometry
    - Border-এর জন্য child content-এর প্রয়োজনীয় inset; inherited Decoration property।

================================================================================
🇧🇩 4.2 BOXDECORATION – METHODS
================================================================================

1. copyWith({
     Color? color,
     DecorationImage? image,
     BoxBorder? border,
     BorderRadiusGeometry? borderRadius,
     List<BoxShadow>? boxShadow,
     Gradient? gradient,
     BlendMode? backgroundBlendMode,
     BoxShape? shape,
   }) → BoxDecoration
   - Existing decoration-এর selected properties replace করে নতুন instance তৈরি করে।

2. createBoxPainter([VoidCallback? onChanged]) → BoxPainter
   - Decoration paint করার BoxPainter তৈরি করে।

3. getClipPath(Rect rect, TextDirection textDirection) → Path
   - Box-এর outer shape-এর clipping path ফেরত দেয়।

4. hitTest(Size size, Offset position, {TextDirection? textDirection}) → bool
   - Decoration-এর shape অনুযায়ী point hit করেছে কি না পরীক্ষা করে।

5. scale(double factor) → BoxDecoration
   - Decoration-এর visual dimensions scale করে।

6. lerpFrom(Decoration? a, double t) → BoxDecoration?
   - অন্য Decoration থেকে current BoxDecoration-এ interpolate করে।

7. lerpTo(Decoration? b, double t) → BoxDecoration?
   - Current BoxDecoration থেকে অন্য Decoration-এ interpolate করে।

8. BoxDecoration.lerp(BoxDecoration? a, BoxDecoration? b, double t) → BoxDecoration?
   - দুইটি BoxDecoration-এর মধ্যে interpolation করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Decoration
   - সব decoration-এর abstract base class।

2. DecoratedBox
   - BoxDecoration render করে।

3. Container
   - Decoration-এর পাশাপাশি padding, alignment ও constraints combine করে।

4. DecorationImage
   - Decoration-এর background image configure করে।

5. BoxBorder
   - Box-এর border interface।

6. Border
   - Uniform বা side-specific border তৈরি করে।

7. BorderRadius
   - Rounded rectangle corner radius configure করে।

8. BoxShadow
   - Box-এর shadow configure করে।

9. Gradient
   - Linear/Radial/Sweep gradient-এর base class।

10. ClipRRect
    - Child-কে rounded rectangle shape-এ clip করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Gradient background

BoxDecoration(
  gradient: const LinearGradient(
    colors: [Colors.teal, Colors.teal],
  ),
);

📌 B. Circular box

BoxDecoration(
  color: Colors.teal,
  shape: BoxShape.circle,
);

📌 C. Background image

BoxDecoration(
  image: const DecorationImage(
    image: AssetImage('assets/images/sample.jpg'),
    fit: BoxFit.cover,
  ),
);

📌 D. Multiple shadows

BoxDecoration(
  color: Colors.white,
  boxShadow: const [
    BoxShadow(color: Colors.black12, blurRadius: 4),
    BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, 4)),
  ],
);

📌 E. Clip child to rounded corners

ClipRRect(
  borderRadius: BorderRadius.circular(20),
  child: DecoratedBox(
    decoration: const BoxDecoration(color: Colors.teal),
    child: const SizedBox(
      width: 160,
      height: 100,
      child: Center(child: Text('Clipped content')),
    ),
  ),
);

📌 F. Copy and modify

final updated = const BoxDecoration(
  color: Colors.teal,
).copyWith(
  borderRadius: BorderRadius.circular(16),
);

📌 G. Animate decoration

final decoration = BoxDecoration.lerp(
  const BoxDecoration(color: Colors.teal),
  const BoxDecoration(color: Colors.teal),
  0.5,
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- BoxDecoration
- Decoration
- DecoratedBox
- BoxShape
- BoxBorder
- Border
- BorderRadius
- BorderRadiusGeometry
- BoxShadow
- DecorationImage
- Gradient
- LinearGradient
- RadialGradient
- SweepGradient
- ClipRRect
- Container

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a box with color, border and rounded corners.
2. Add one and then multiple BoxShadow objects.
3. Compare rectangle and circle shapes.
4. Add LinearGradient, RadialGradient and SweepGradient.
5. Add a DecorationImage with BoxFit.cover.
6. Compare borderRadius with shape: BoxShape.circle.
7. Clip child content using ClipRRect.
8. Use copyWith() to update one property.
9. Use BoxDecoration.lerp() to interpolate two decorations.
10. Compare DecoratedBox(decoration: ...) with Container(decoration: ...).

================================================================================
*/
