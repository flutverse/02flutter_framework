import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ShapeDecorationPracticeApp());

class ShapeDecorationPracticeApp extends StatelessWidget {
  const ShapeDecorationPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ShapeDecoration Practice')),
        body: Center(
          child: DecoratedBox(
            decoration: ShapeDecoration(
              color: Colors.teal.shade100,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: const BorderSide(
                  color: Colors.teal,
                  width: 2,
                ),
              ),
              shadows: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(2, 4),
                ),
              ],
            ),
            child: const Padding(
              padding: EdgeInsets.all(32),
              child: Text('ShapeDecoration'),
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

1. ShapeDecoration arbitrary ShapeBorder দিয়ে decoration-এর outline নির্ধারণ করে।
2. RoundedRectangleBorder rounded corner ও side border configure করে।
3. color shape-এর ভেতরে background fill করে।
4. shadows shape-এর পেছনে shadow paint করে।
5. DecoratedBox ShapeDecoration render করে।
6. Padding child text-কে shape border থেকে দূরে রাখে।

================================================================================
🇧🇩 3. LEARNING TOPIC – SHAPEDECORATION
================================================================================

📌 ShapeDecoration কী?
   - Arbitrary ShapeBorder-এর উপর color, gradient, image ও shadow paint করে।
   - এটি Decoration-এর concrete implementation।
   - BoxDecoration-এর মতো শুধু rectangular/circular box-এর মধ্যে সীমাবদ্ধ নয়;
     ShapeBorder-এর যেকোনো supported outline ব্যবহার করা যায়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. shape required।
   2. color ও gradient একসঙ্গে non-null হতে পারে না।
   3. image shape-এর outline-এর মধ্যে paint হয়।
   4. shadows হলো List<BoxShadow>।
   5. shape-এর padding decoration content inset নির্ধারণে সাহায্য করে।
   6. ShapeDecoration shape outline paint করে; child widget-কে automatically clip করে না।
   7. Child clipping দরকার হলে ClipPath/ClipRRect বা উপযুক্ত clipping widget ব্যবহার করো।

📌 ShapeBorder examples:
   - RoundedRectangleBorder
   - CircleBorder
   - StadiumBorder
   - BeveledRectangleBorder
   - ContinuousRectangleBorder
   - StarBorder
   - Border

📌 শেখার লক্ষ্য:
   - ShapeBorder-এর মাধ্যমে custom outline তৈরি করা।
   - ShapeDecoration-এর fill/image/shadow configure করা।
   - BoxDecoration ও ShapeDecoration-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SHAPEDECORATION
================================================================================

📌 A. ShapeDecoration constructor

const ShapeDecoration({
  Color? color,
  DecorationImage? image,
  Gradient? gradient,
  List<BoxShadow>? shadows,
  required ShapeBorder shape,
})

1. color → Color?
   - Shape-এর background fill color।
   - gradient non-null হলে color null হতে হবে।

2. image → DecorationImage?
   - Shape-এর ভিতরে background image paint করে।
   - Image shape outline অনুযায়ী clip হয়।

3. gradient → Gradient?
   - Shape-এর ভিতরে gradient paint করে।
   - color non-null হলে gradient null হতে হবে।

4. shadows → List<BoxShadow>?
   - Shape-এর পেছনে shadow list paint করে।

5. shape → ShapeBorder
   - Required।
   - Shape-এর outline, border ও geometry নির্ধারণ করে।

📌 B. ShapeDecoration.fromBoxDecoration()

ShapeDecoration.fromBoxDecoration(BoxDecoration source)

   - Existing BoxDecoration থেকে matching ShapeDecoration তৈরি করে।
   - BoxDecoration-এর shape/border configuration অনুযায়ী ShapeBorder তৈরি হয়।

================================================================================
🇧🇩 4.1 SHAPEDECORATION – PROPERTIES
================================================================================

1. color → Color?
   - Shape fill color।

2. gradient → Gradient?
   - Shape fill gradient।

3. image → DecorationImage?
   - Shape-এর ভিতরে paint হওয়া image।

4. shadows → List<BoxShadow>?
   - Shape shadow list।

5. shape → ShapeBorder
   - Shape outline।

6. isComplex → bool
   - Painting cache benefit হবে কি না; inherited Decoration property।

7. padding → EdgeInsetsGeometry
   - ShapeBorder-এর inset space; inherited Decoration property।

================================================================================
🇧🇩 4.2 SHAPEDECORATION – METHODS
================================================================================

1. copyWith({
     Color? color,
     DecorationImage? image,
     Gradient? gradient,
     List<BoxShadow>? shadows,
     ShapeBorder? shape,
   }) → ShapeDecoration
   - Selected properties replace করে নতুন ShapeDecoration তৈরি করে।

2. ShapeDecoration.lerp(
     ShapeDecoration? a,
     ShapeDecoration? b,
     double t,
   ) → ShapeDecoration?
   - দুইটি ShapeDecoration-এর মধ্যে interpolation করে।

3. createBoxPainter([VoidCallback? onChanged]) → BoxPainter
   - Decoration paint করার BoxPainter তৈরি করে।

4. getClipPath(Rect rect, TextDirection textDirection) → Path
   - Shape-এর outer clipping path ফেরত দেয়।

5. hitTest(Size size, Offset position, {TextDirection? textDirection}) → bool
   - Shape-এর মধ্যে point hit করেছে কি না পরীক্ষা করে।

6. lerpFrom(Decoration? a, double t) → ShapeDecoration?
   - অন্য Decoration থেকে current ShapeDecoration-এ interpolate করে।

7. lerpTo(Decoration? b, double t) → ShapeDecoration?
   - Current ShapeDecoration থেকে অন্য Decoration-এ interpolate করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ShapeBorder
   - Shape outline-এর abstract base class।

2. RoundedRectangleBorder
   - Rounded rectangle shape তৈরি করে।

3. CircleBorder
   - Circular shape তৈরি করে।

4. StadiumBorder
   - Capsule/stadium shape তৈরি করে।

5. BeveledRectangleBorder
   - Beveled corner-সহ rectangle তৈরি করে।

6. ContinuousRectangleBorder
   - Smooth continuous corner-সহ rectangle তৈরি করে।

7. StarBorder
   - Star/polygon shape তৈরি করে।

8. BoxDecoration
   - Standard box decoration।

9. DecoratedBox
   - ShapeDecoration render করে।

10. DecorationImage
    - Shape-এর ভিতরে image paint করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Circle shape

ShapeDecoration(
  color: Colors.teal.shade100,
  shape: const CircleBorder(),
);

📌 B. Stadium shape

ShapeDecoration(
  color: Colors.teal.shade100,
  shape: const StadiumBorder(),
);

📌 C. Beveled rectangle

ShapeDecoration(
  color: Colors.teal.shade100,
  shape: BeveledRectangleBorder(
    borderRadius: BorderRadius.circular(16),
  ),
);

📌 D. Gradient shape

ShapeDecoration(
  gradient: const LinearGradient(
    colors: [Colors.teal, Colors.teal],
  ),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(20),
  ),
);

📌 E. Shape with image

ShapeDecoration(
  image: const DecorationImage(
    image: AssetImage('assets/images/sample.jpg'),
    fit: BoxFit.cover,
  ),
  shape: const CircleBorder(),
);

📌 F. Convert from BoxDecoration

final ShapeDecoration shapeDecoration =
    ShapeDecoration.fromBoxDecoration(
  const BoxDecoration(
    color: Colors.teal,
    shape: BoxShape.circle,
  ),
);

📌 G. Interpolate shape decorations

final decoration = ShapeDecoration.lerp(
  ShapeDecoration(
    color: Colors.teal,
    shape: const CircleBorder(),
  ),
  ShapeDecoration(
    color: Colors.teal,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
    ),
  ),
  0.5,
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ShapeDecoration
- ShapeBorder
- RoundedRectangleBorder
- CircleBorder
- StadiumBorder
- BeveledRectangleBorder
- ContinuousRectangleBorder
- StarBorder
- Border
- BoxShadow
- DecorationImage
- DecoratedBox
- BoxDecoration
- ClipPath

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a ShapeDecoration with RoundedRectangleBorder.
2. Replace the shape with CircleBorder and StadiumBorder.
3. Compare BeveledRectangleBorder and ContinuousRectangleBorder.
4. Add a border side and change its width.
5. Add BoxShadow to the shape.
6. Use gradient instead of color.
7. Add a DecorationImage.
8. Convert BoxDecoration using ShapeDecoration.fromBoxDecoration().
9. Compare BoxDecoration.lerp() and ShapeDecoration.lerp().
10. Clip child content separately using ClipPath.

================================================================================
*/
