import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ContinuousRectangleBorderPracticeApp());

class ContinuousRectangleBorderPracticeApp extends StatelessWidget {
  const ContinuousRectangleBorderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ContinuousRectangleBorder Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DecoratedBox(
                decoration: ShapeDecoration(
                  color: Colors.teal.shade100,
                  shape: const ContinuousRectangleBorder(
                    side: BorderSide(color: Colors.teal, width: 3),
                    borderRadius: BorderRadius.all(Radius.circular(28)),
                  ),
                ),
                child: const SizedBox(
                  width: 240,
                  height: 120,
                  child: Center(child: Text('Continuous rectangle')),
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(
                style: FilledButton.styleFrom(
                  shape: const ContinuousRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                  ),
                ),
                onPressed: () {},
                child: const Text('Continuous button'),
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

1. ContinuousRectangleBorder একটি ShapeBorder, যা straight side ও rounded corner-এর
   মধ্যে smooth continuous transition তৈরি করে।
2. side outline-এর color ও width নির্ধারণ করে।
3. borderRadius corner transition-এর radius নির্ধারণ করে।
4. ShapeDecoration shape parameter-এ ContinuousRectangleBorder ব্যবহার করে।
5. FilledButton.styleFrom(shape: ...) button shape configure করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CONTINUOUSRECTANGLEBORDER
================================================================================

📌 ContinuousRectangleBorder কী?
   - এমন rectangular border, যেখানে straight sides থেকে rounded corners-এ transition
     ধীরে ও continuousভাবে হয়।
   - এটি ShapeBorder-এর concrete implementation।

📌 RoundedRectangleBorder-এর সঙ্গে পার্থক্য:
   - RoundedRectangleBorder-এর straight side circular arc-এর সঙ্গে step-like transition করে।
   - ContinuousRectangleBorder straight side থেকে rounded corner-এ gradual smooth transition দেয়।
   - একই radius value-তে curve profile আলাদা হতে পারে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. side default BorderSide.none।
   2. borderRadius default BorderRadius.zero।
   3. borderRadius type BorderRadiusGeometry।
   4. BorderRadiusDirectional ব্যবহার করলে RTL/LTR অনুযায়ী corner resolve হয়।
   5. dimensions border side width-এর সমান চারদিকে inset দেয়।
   6. copyWith() side ও borderRadius replace করে।
   7. scale() side width ও borderRadius scale করে।

📌 শেখার লক্ষ্য:
   - Continuous corner geometry বোঝা।
   - RoundedRectangleBorder-এর সঙ্গে compare করা।
   - side ও borderRadius configure করা।
   - copyWith(), scale() ও interpolation ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CONTINUOUSRECTANGLEBORDER
================================================================================

📌 Constructor:

const ContinuousRectangleBorder({
  BorderSide side = BorderSide.none,
  BorderRadiusGeometry borderRadius = BorderRadius.zero,
})

1. side → BorderSide
   - Default BorderSide.none।
   - Outline-এর color, width, style ও strokeAlign নির্ধারণ করে।

2. borderRadius → BorderRadiusGeometry
   - Default BorderRadius.zero।
   - চার corner-এর radius নির্ধারণ করে।
   - BorderRadius অথবা BorderRadiusDirectional ব্যবহার করা যায়।

================================================================================
🇧🇩 4.1 CONTINUOUSRECTANGLEBORDER – PROPERTIES
================================================================================

1. side → BorderSide
   - Border outline configuration; inherited from OutlinedBorder।

2. borderRadius → BorderRadiusGeometry
   - Corner radii।

3. dimensions → EdgeInsetsGeometry
   - BorderSide.strokeInset অনুযায়ী চারদিকে inset।

4. preferPaintInterior → bool
   - ShapeBorder interior painting support করে কি না।

================================================================================
🇧🇩 4.2 CONTINUOUSRECTANGLEBORDER – METHODS
================================================================================

1. copyWith({
     BorderSide? side,
     BorderRadiusGeometry? borderRadius,
   }) → ContinuousRectangleBorder
   - Selected properties replace করে নতুন border তৈরি করে।

2. scale(double t) → ShapeBorder
   - BorderSide ও borderRadius scale করে।

3. getInnerPath(Rect rect, {TextDirection? textDirection}) → Path
   - Shape-এর inner path তৈরি করে।

4. getOuterPath(Rect rect, {TextDirection? textDirection}) → Path
   - Shape-এর outer path তৈরি করে।

5. hitTest(Rect rect, Offset position, {TextDirection? textDirection}) → bool
   - Border boundary-তে point hit করেছে কি না পরীক্ষা করে।

6. paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) → void
   - Canvas-এ continuous rectangle border paint করে।

7. paintInterior(
     Canvas canvas,
     Rect rect,
     Paint paint, {
       TextDirection? textDirection,
     }
   ) → void
   - Shape-এর interior paint করে।

8. add(ShapeBorder other, {bool reversed = false}) → ShapeBorder?
   - অন্য ShapeBorder-এর সঙ্গে combine করার চেষ্টা করে।

9. lerpFrom(ShapeBorder? a, double t) → ShapeBorder?
   - অন্য ShapeBorder থেকে ContinuousRectangleBorder-এ interpolate করে।

10. lerpTo(ShapeBorder? b, double t) → ShapeBorder?
    - ContinuousRectangleBorder থেকে অন্য ShapeBorder-এ interpolate করে।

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
   - Circular arc corner-সহ rectangle outline তৈরি করে।

7. BeveledRectangleBorder
   - Straight diagonal corner cut তৈরি করে।

8. RoundedSuperellipseBorder
   - Rounded superellipse corner shape তৈরি করে।

9. ShapeDecoration
   - ContinuousRectangleBorder-কে decoration হিসেবে paint করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic continuous border

const ContinuousRectangleBorder(
  borderRadius: BorderRadius.all(Radius.circular(24)),
);

📌 B. Custom border side

const ContinuousRectangleBorder(
  side: BorderSide(color: Colors.teal, width: 3),
  borderRadius: BorderRadius.all(Radius.circular(24)),
);

📌 C. Directional corner radius

const ContinuousRectangleBorder(
  borderRadius: BorderRadiusDirectional.only(
    topStart: Radius.circular(24),
    bottomEnd: Radius.circular(24),
  ),
);

📌 D. Copy with

final updated = const ContinuousRectangleBorder().copyWith(
  side: const BorderSide(color: Colors.teal, width: 2),
  borderRadius: BorderRadius.circular(28),
);

📌 E. Scale

final scaled = const ContinuousRectangleBorder(
  side: BorderSide(width: 4),
  borderRadius: BorderRadius.all(Radius.circular(24)),
).scale(0.5);

📌 F. Compare with RoundedRectangleBorder
   - একই Rect, side ও borderRadius ব্যবহার করে দুইটি shape পাশাপাশি দেখো।
   - Straight side থেকে corner-এ transition observe করো।

📌 G. Use in Material

Material(
  shape: const ContinuousRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(28)),
  ),
  child: const Padding(
    padding: EdgeInsets.all(24),
    child: Text('Continuous material shape'),
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ContinuousRectangleBorder
- ShapeBorder
- OutlinedBorder
- BorderSide
- BorderRadius
- BorderRadiusDirectional
- ShapeDecoration
- DecoratedBox
- Material
- FilledButton
- RoundedRectangleBorder
- BeveledRectangleBorder
- RoundedSuperellipseBorder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a ContinuousRectangleBorder with zero radius.
2. Change borderRadius to 12, 28 and 48.
3. Add a custom BorderSide.
4. Use BorderRadiusDirectional for logical corners.
5. Apply the shape to ShapeDecoration.
6. Apply the shape to FilledButton.styleFrom().
7. Compare with RoundedRectangleBorder.
8. Update shape properties using copyWith().
9. Scale the shape using scale().
10. Animate between RoundedRectangleBorder and ContinuousRectangleBorder with ShapeBorder.lerp().

================================================================================
*/
