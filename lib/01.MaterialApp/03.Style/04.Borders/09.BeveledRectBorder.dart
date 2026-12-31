import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const BeveledRectangleBorderPracticeApp());

class BeveledRectangleBorderPracticeApp extends StatelessWidget {
  const BeveledRectangleBorderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('BeveledRectangleBorder Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DecoratedBox(
                decoration: ShapeDecoration(
                  color: Colors.teal.shade100,
                  shape: const BeveledRectangleBorder(
                    side: BorderSide(color: Colors.teal, width: 3),
                    borderRadius: BorderRadius.all(Radius.circular(24)),
                  ),
                ),
                child: const SizedBox(
                  width: 240,
                  height: 120,
                  child: Center(child: Text('Beveled rectangle')),
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(
                style: FilledButton.styleFrom(
                  shape: const BeveledRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(16)),
                  ),
                ),
                onPressed: () {},
                child: const Text('Beveled button'),
              ),
            ],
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

1. BeveledRectangleBorder একটি ShapeBorder, যা rectangle-এর corner-এ straight bevel cut তৈরি করে।
2. side border outline-এর color ও width নির্ধারণ করে।
3. borderRadius প্রতিটি corner-এর bevel size/extent নির্ধারণ করে।
4. RoundedRectangleBorder-এর মতো curved arc নয়; beveled corner straight line দিয়ে যুক্ত হয়।
5. ShapeDecoration shape parameter-এ BeveledRectangleBorder ব্যবহার করা হয়েছে।
6. FilledButton.styleFrom(shape: ...) button shape configure করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – BEVELEDRECTANGLEBORDER
================================================================================

📌 BeveledRectangleBorder কী?
   - Flattened/chamfered corner-সহ rectangular outline তৈরি করে।
   - এটি ShapeBorder-এর concrete implementation।
   - RoundedRectangleBorder-এর মতো arc ব্যবহার না করে corner-এর দুই side-কে straight
     diagonal line দিয়ে connect করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. side default BorderSide.none।
   2. borderRadius default BorderRadius.zero।
   3. borderRadius type BorderRadiusGeometry; directional radius-ও ব্যবহার করা যায়।
   4. Corner radius যত বড়, bevel cut তত বড়।
   5. সব radius rectangle-এর half width/height ছাড়িয়ে গেলে shape diamond-এর মতো হতে পারে।
   6. side ও borderRadius দুটোই scale() এবং interpolation-এ প্রভাব ফেলে।

📌 Shape comparison:
   - RoundedRectangleBorder: curved corner arc।
   - BeveledRectangleBorder: straight diagonal corner cut।
   - ContinuousRectangleBorder: straight side থেকে corner-এ smooth continuous curve।

📌 শেখার লক্ষ্য:
   - Beveled corner-এর geometry বোঝা।
   - side ও borderRadius configure করা।
   - copyWith(), scale() ও ShapeBorder interpolation ব্যবহার করা।
   - Rounded/Continuous rectangle-এর সঙ্গে compare করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – BEVELEDRECTANGLEBORDER
================================================================================

📌 Constructor:

const BeveledRectangleBorder({
  BorderSide side = BorderSide.none,
  BorderRadiusGeometry borderRadius = BorderRadius.zero,
})

1. side → BorderSide
   - Default BorderSide.none।
   - Outline-এর color, width, style ও strokeAlign নির্ধারণ করে।

2. borderRadius → BorderRadiusGeometry
   - Default BorderRadius.zero।
   - চার corner-এর bevel extent নির্ধারণ করে।
   - BorderRadius অথবা BorderRadiusDirectional ব্যবহার করা যায়।

================================================================================
🇧🇩 4.1 BEVELEDRECTANGLEBORDER – PROPERTIES
================================================================================

1. side → BorderSide
   - Border outline configuration; inherited from OutlinedBorder।

2. borderRadius → BorderRadiusGeometry
   - Beveled corner radius।

3. dimensions → EdgeInsetsGeometry
   - BorderSide.strokeInset অনুযায়ী inset।

4. preferPaintInterior → bool
   - ShapeBorder interior painting support করে কি না।

================================================================================
🇧🇩 4.2 BEVELEDRECTANGLEBORDER – METHODS
================================================================================

1. copyWith({
     BorderSide? side,
     BorderRadiusGeometry? borderRadius,
   }) → BeveledRectangleBorder
   - Selected properties replace করে নতুন border তৈরি করে।

2. scale(double t) → ShapeBorder
   - BorderSide ও borderRadius scale করে।

3. getInnerPath(Rect rect, {TextDirection? textDirection}) → Path
   - Beveled shape-এর inner path তৈরি করে।

4. getOuterPath(Rect rect, {TextDirection? textDirection}) → Path
   - Beveled shape-এর outer path তৈরি করে।

5. paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) → void
   - Canvas-এ beveled border paint করে।

6. paintInterior(
     Canvas canvas,
     Rect rect,
     Paint paint, {
       TextDirection? textDirection,
     }
   ) → void
   - Shape-এর interior paint করে।

7. add(ShapeBorder other, {bool reversed = false}) → ShapeBorder?
   - অন্য ShapeBorder-এর সঙ্গে combine করার চেষ্টা করে।

8. lerpFrom(ShapeBorder? a, double t) → ShapeBorder?
   - অন্য ShapeBorder থেকে BeveledRectangleBorder-এ interpolate করে।

9. lerpTo(ShapeBorder? b, double t) → ShapeBorder?
   - BeveledRectangleBorder থেকে অন্য ShapeBorder-এ interpolate করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ShapeBorder
   - Shape outline-এর abstract base class।

2. OutlinedBorder
   - BorderSide-ভিত্তিক outline-এর base class।

3. BorderSide
   - Outline-এর color, width ও style configure করে।

4. BorderRadius
   - Physical corner radii configure করে।

5. BorderRadiusDirectional
   - Direction-aware corner radii configure করে।

6. RoundedRectangleBorder
   - Curved corner-সহ rectangle outline তৈরি করে।

7. ContinuousRectangleBorder
   - Smooth continuous corner তৈরি করে।

8. ShapeDecoration
   - BeveledRectangleBorder-কে decoration হিসেবে paint করে।

9. FilledButton
   - ButtonStyle.shape দিয়ে beveled shape ব্যবহার করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Small bevel

const BeveledRectangleBorder(
  borderRadius: BorderRadius.all(Radius.circular(8)),
);

📌 B. Large bevel

const BeveledRectangleBorder(
  borderRadius: BorderRadius.all(Radius.circular(32)),
);

📌 C. Directional bevel

const BeveledRectangleBorder(
  borderRadius: BorderRadiusDirectional.only(
    topStart: Radius.circular(24),
    bottomEnd: Radius.circular(24),
  ),
);

📌 D. Custom side

const BeveledRectangleBorder(
  side: BorderSide(color: Colors.teal, width: 3),
  borderRadius: BorderRadius.all(Radius.circular(20)),
);

📌 E. Copy with

final updated = const BeveledRectangleBorder().copyWith(
  side: const BorderSide(color: Colors.teal, width: 2),
  borderRadius: BorderRadius.circular(24),
);

📌 F. Scale

final scaled = const BeveledRectangleBorder(
  side: BorderSide(width: 4),
  borderRadius: BorderRadius.all(Radius.circular(20)),
).scale(0.5);

📌 G. Compare corner styles
   - একই rectangle-এ RoundedRectangleBorder, BeveledRectangleBorder ও
     ContinuousRectangleBorder compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- BeveledRectangleBorder
- ShapeBorder
- OutlinedBorder
- BorderSide
- BorderRadius
- BorderRadiusDirectional
- ShapeDecoration
- DecoratedBox
- FilledButton
- RoundedRectangleBorder
- ContinuousRectangleBorder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a BeveledRectangleBorder with zero radius.
2. Change borderRadius to 8, 20 and 40.
3. Add a custom BorderSide.
4. Use a directional border radius.
5. Apply the shape to ShapeDecoration.
6. Apply the shape to FilledButton.styleFrom().
7. Use copyWith() to change borderRadius.
8. Use scale() to reduce the shape and border.
9. Compare with RoundedRectangleBorder and ContinuousRectangleBorder.
10. Test very large radii in a narrow and wide rectangle.

================================================================================
*/
