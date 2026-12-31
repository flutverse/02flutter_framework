import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const OutlinedBorderPracticeApp());

class OutlinedBorderPracticeApp extends StatelessWidget {
  const OutlinedBorderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final OutlinedBorder baseBorder = RoundedRectangleBorder(
      side: const BorderSide(color: Colors.teal, width: 2),
      borderRadius: BorderRadius.circular(20),
    );

    final OutlinedBorder updatedBorder = baseBorder.copyWith(
      side: const BorderSide(color: Colors.teal, width: 4),
    );

    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('OutlinedBorder Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DecoratedBox(
                decoration: ShapeDecoration(
                  color: Colors.teal.shade50,
                  shape: baseBorder,
                ),
                child: const SizedBox(
                  width: 240,
                  height: 100,
                  child: Center(child: Text('Original outline')),
                ),
              ),
              const SizedBox(height: 24),
              DecoratedBox(
                decoration: ShapeDecoration(
                  color: Colors.teal.shade50,
                  shape: updatedBorder,
                ),
                child: const SizedBox(
                  width: 240,
                  height: 100,
                  child: Center(child: Text('Updated outline')),
                ),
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

1. OutlinedBorder একটি abstract class; এটি ShapeBorder extend করে।
2. এটি side property দিয়ে border outline-এর color ও width configure করে।
3. RoundedRectangleBorder হলো OutlinedBorder-এর concrete implementation।
4. copyWith(side: ...) existing shape-এর outline পরিবর্তন করে নতুন shape তৈরি করে।
5. ShapeDecoration.shape OutlinedBorder-কে ShapeBorder হিসেবে গ্রহণ করে।
6. OutlinedBorder নিজে Widget নয়; painting/layout widget-এর মাধ্যমে render হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – OUTLINEDBORDER
================================================================================

📌 OutlinedBorder কী?
   - ShapeBorder-এর abstract subclass, যা side property দিয়ে outline-এর color ও width নির্ধারণ করে।
   - বিভিন্ন shape class-এর জন্য common outline API সরবরাহ করে।
   - এটি Widget নয় এবং সরাসরি instantiate করা যায় না।

📌 Common implementations:
   - BeveledRectangleBorder
   - CircleBorder
   - ContinuousRectangleBorder
   - LinearBorder
   - RoundedRectangleBorder
   - RoundedSuperellipseBorder
   - StadiumBorder
   - StarBorder
   - WidgetStateOutlinedBorder

📌 OutlinedBorder বনাম ShapeBorder:
   - ShapeBorder general shape outline describe করে।
   - OutlinedBorder ShapeBorder-এর এমন subclass, যার outline BorderSide দ্বারা নির্ধারিত।
   - ShapeBorder-এর সব subclass OutlinedBorder নয়; যেমন Border।

📌 শেখার লক্ষ্য:
   - Abstract OutlinedBorder API বোঝা।
   - side property ও copyWith() ব্যবহার করা।
   - Concrete subclasses শনাক্ত করা।
   - ShapeBorder.lerp() ও OutlinedBorder.lerp() তুলনা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – OUTLINEDBORDER
================================================================================

📌 Abstract constructor:

const OutlinedBorder({
  BorderSide side = BorderSide.none,
})

1. side → BorderSide
   - Default BorderSide.none।
   - Outline-এর color ও width নির্ধারণ করে।
   - BorderSide.none হলে outline paint হয় না।

📌 OutlinedBorder abstract class; constructor শুধু subclass-এর জন্য।

================================================================================
🇧🇩 4.1 OUTLINEDBORDER – PROPERTIES
================================================================================

1. side → BorderSide
   - Border outline-এর color, width, style ও strokeAlign।

2. dimensions → EdgeInsetsGeometry
   - Border-এর width অনুযায়ী inset; inherited from ShapeBorder।

3. preferPaintInterior → bool
   - Shape নিজস্ব interior paint implementation সরবরাহ করে কি না।

================================================================================
🇧🇩 4.2 OUTLINEDBORDER – METHODS
================================================================================

1. copyWith({BorderSide? side}) → OutlinedBorder
   - একই shape রেখে outline side replace করে।
   - Concrete subclass অতিরিক্ত shape-specific parameters-সহ override করতে পারে।

2. scale(double t) → ShapeBorder
   - BorderSide ও subclass-specific dimensions scale করে।

3. getInnerPath(Rect rect, {TextDirection? textDirection}) → Path
   - Shape-এর inner boundary path তৈরি করে।

4. getOuterPath(Rect rect, {TextDirection? textDirection}) → Path
   - Shape-এর outer boundary path তৈরি করে।

5. paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) → void
   - Canvas-এ outline paint করে।

6. paintInterior(
     Canvas canvas,
     Rect rect,
     Paint paint, {
       TextDirection? textDirection,
     }
   ) → void
   - ShapeBorder থেকে inherited concrete base implementation; default implementation debug mode-এ assertion করে।
   - preferPaintInterior true হলে subclass-কে এটি override করতে হয়।

7. hitTest(Rect rect, Offset position, {TextDirection? textDirection}) → bool
   - Outer path-এর মধ্যে position আছে কি না পরীক্ষা করে; inherited from ShapeBorder।

8. add(ShapeBorder other, {bool reversed = false}) → ShapeBorder? (protected)
   - অন্য ShapeBorder-এর সঙ্গে combine করার চেষ্টা করে।

9. lerpFrom(ShapeBorder? a, double t) → ShapeBorder? (protected)
   - অন্য ShapeBorder থেকে current outline shape-এ interpolate করার override hook।

10. lerpTo(ShapeBorder? b, double t) → ShapeBorder? (protected)
    - Current outline shape থেকে অন্য ShapeBorder-এ interpolate করার override hook।

11. OutlinedBorder.lerp(
      OutlinedBorder? a,
      OutlinedBorder? b,
      double t,
    ) → OutlinedBorder?
    - দুইটি OutlinedBorder-এর মধ্যে interpolation করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ShapeBorder
   - General shape outline-এর abstract base class।

2. BorderSide
   - Outline-এর color, width, style ও strokeAlign configure করে।

3. RoundedRectangleBorder
   - Rounded rectangle outline।

4. BeveledRectangleBorder
   - Beveled rectangle outline।

5. CircleBorder
   - Circle/oval outline।

6. StadiumBorder
   - Capsule outline।

7. ContinuousRectangleBorder
   - Smooth continuous corner outline।

8. RoundedSuperellipseBorder
   - Rounded superellipse outline।

9. WidgetStateOutlinedBorder
   - WidgetState অনুযায়ী outlined shape resolve করে।

10. ShapeDecoration
    - OutlinedBorder-কে Decoration হিসেবে render করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Store different outlined shapes in one variable

OutlinedBorder shape = const CircleBorder();

📌 B. Change only the side

final updated = const StadiumBorder().copyWith(
  side: const BorderSide(color: Colors.teal, width: 3),
);

📌 C. Use in ShapeDecoration

ShapeDecoration(
  color: Colors.teal.shade100,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(20)),
  ),
);

📌 D. Use in ButtonStyle

OutlinedButton(
  style: OutlinedButton.styleFrom(
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(16)),
    ),
  ),
  onPressed: () {},
  child: const Text('Outlined button'),
);

📌 E. Interpolate outlines

final OutlinedBorder? middle = OutlinedBorder.lerp(
  const RoundedRectangleBorder(),
  const StadiumBorder(),
  0.5,
);

📌 F. Widget state-dependent outline
   - WidgetStateOutlinedBorder.resolveWith() দিয়ে hovered/pressed/selected state অনুযায়ী
     আলাদা OutlinedBorder return করা যায়।
   - এটি কেবল সেই API parameter-এ ব্যবহার করো, যা WidgetStateOutlinedBorder গ্রহণ করে।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- OutlinedBorder
- ShapeBorder
- BorderSide
- Border
- BorderDirectional
- RoundedRectangleBorder
- BeveledRectangleBorder
- ContinuousRectangleBorder
- CircleBorder
- StadiumBorder
- RoundedSuperellipseBorder
- StarBorder
- WidgetStateOutlinedBorder
- ShapeDecoration
- OutlinedButton

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create an OutlinedBorder variable with RoundedRectangleBorder.
2. Replace it with CircleBorder and StadiumBorder.
3. Change side using copyWith().
4. Read side and dimensions.
5. Use OutlinedBorder in ShapeDecoration.
6. Use a concrete OutlinedBorder in OutlinedButton.styleFrom().
7. Compare OutlinedBorder.lerp() and ShapeBorder.lerp().
8. Explore WidgetStateOutlinedBorder.
9. Compare OutlinedBorder and ShapeBorder.
10. Build a card whose outline changes on interaction.

================================================================================
*/
