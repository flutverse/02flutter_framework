import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const CircleBorderPracticeApp());

class CircleBorderPracticeApp extends StatelessWidget {
  const CircleBorderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('CircleBorder Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DecoratedBox(
                decoration: ShapeDecoration(
                  color: Colors.teal.shade100,
                  shape: const CircleBorder(
                    side: BorderSide(color: Colors.teal, width: 3),
                  ),
                ),
                child: const SizedBox(
                  width: 180,
                  height: 100,
                  child: Center(child: Text('Circle')),
                ),
              ),
              const SizedBox(height: 24),
              DecoratedBox(
                decoration: ShapeDecoration(
                  color: Colors.teal.shade100,
                  shape: const CircleBorder(
                    eccentricity: 1,
                    side: BorderSide(color: Colors.teal, width: 3),
                  ),
                ),
                child: const SizedBox(
                  width: 180,
                  height: 100,
                  child: Center(child: Text('Oval')),
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(
                style: FilledButton.styleFrom(
                  shape: const CircleBorder(
                    side: BorderSide(color: Colors.teal, width: 2),
                  ),
                  padding: const EdgeInsets.all(28),
                ),
                onPressed: () {},
                child: const Icon(Icons.add),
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

1. CircleBorder একটি ShapeBorder, যা available Rect-এর মধ্যে circle/oval outline তৈরি করে।
2. side border-এর color ও width নির্ধারণ করে।
3. eccentricity: 0.0 হলে circle অন্তত দুই পাশে touch করে; rectangle-এর center-এ থাকে।
4. eccentricity: 1.0 হলে oval rectangle-এর চার edge touch করে।
5. ShapeDecoration shape parameter-এ CircleBorder ব্যবহার করে।
6. FilledButton.styleFrom(shape: ...) button-এর outline/shape configure করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – CIRCLEBORDER
================================================================================

📌 CircleBorder কী?
   - Available space-এর মধ্যে circle outline তৈরি করে।
   - এটি ShapeBorder-এর concrete implementation।
   - সাধারণত ShapeDecoration, Material, FilledButton, OutlinedButton ও অন্যান্য
     shape-aware widget-এর shape parameter-এ ব্যবহার হয়।

📌 Eccentricity:
   - Range: 0.0 থেকে 1.0।
   - 0.0: Circle; rectangular space-এ center-এ থাকে এবং অন্তত দুইটি side touch করে।
   - 1.0: Oval; rectangular space-এর চারটি edge touch করে।
   - মাঝের value: Circle থেকে oval-এর দিকে gradual deformation।

📌 Important distinction:
   - CircleBorder(eccentricity: 0.0): rectangle-এর মধ্যে centered circle।
   - CircleBorder(eccentricity: 1.0): full oval, OvalBorder-এর সমতুল্য।
   - BoxShape.circle: BoxDecoration-এর circular box shape।
   - ClipOval: Child widget-কে oval shape-এ clip করে।

📌 শেখার লক্ষ্য:
   - CircleBorder-এর shape ও eccentricity বোঝা।
   - side configure করা।
   - copyWith(), scale() ও ShapeBorder interpolation ব্যবহার করা।
   - CircleBorder ও OvalBorder-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CIRCLEBORDER
================================================================================

📌 Constructor:

const CircleBorder({
  BorderSide side = BorderSide.none,
  double eccentricity = 0.0,
})

1. side → BorderSide
   - Default BorderSide.none।
   - Outline-এর color, width, style ও strokeAlign নির্ধারণ করে।

2. eccentricity → double
   - Default 0.0।
   - Valid range: 0.0–1.0।
   - Circle থেকে oval-এ deformation নিয়ন্ত্রণ করে।

================================================================================
🇧🇩 4.1 CIRCLEBORDER – PROPERTIES
================================================================================

1. side → BorderSide
   - Border outline configuration; inherited from OutlinedBorder।

2. eccentricity → double
   - Circle/oval deformation ratio।

3. dimensions → EdgeInsetsGeometry
   - OutlinedBorder থেকে inherited; side.strokeInset অনুযায়ী border inset ফেরত দেয়।
   - এটি circle-এর actual width/height নয়।

================================================================================
🇧🇩 4.2 CIRCLEBORDER – METHODS
================================================================================

1. copyWith({
     BorderSide? side,
     double? eccentricity,
   }) → CircleBorder
   - Selected properties replace করে নতুন CircleBorder তৈরি করে।

2. scale(double t) → ShapeBorder
   - BorderSide scale করে; eccentricity অপরিবর্তিত রাখে।

3. getInnerPath(Rect rect, {TextDirection? textDirection}) → Path
   - Circle/oval-এর inner path তৈরি করে।

4. getOuterPath(Rect rect, {TextDirection? textDirection}) → Path
   - Circle/oval-এর outer path তৈরি করে।

5. paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) → void
   - Canvas-এ shape border paint করে।

6. paintInterior(
     Canvas canvas,
     Rect rect,
     Paint paint, {
       TextDirection? textDirection,
     }
   ) → void
   - Shape-এর interior paint করে।

7. lerpFrom(ShapeBorder? a, double t) → ShapeBorder?
   - অন্য ShapeBorder থেকে CircleBorder-এ interpolate করে।

8. lerpTo(ShapeBorder? b, double t) → ShapeBorder?
   - CircleBorder থেকে অন্য ShapeBorder-এ interpolate করে।

9. add(ShapeBorder other, {bool reversed = false}) → ShapeBorder?
   - অন্য ShapeBorder-এর সঙ্গে combine করার চেষ্টা করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ShapeBorder
   - Shape outline-এর abstract base class।

2. OutlinedBorder
   - BorderSide-ভিত্তিক outlined shape-এর base class।

3. OvalBorder
   - Available rectangular space-এর সব edge touch করা oval outline।

4. BorderSide
   - Shape outline-এর color/width/style configure করে।

5. ShapeDecoration
   - CircleBorder-কে decoration হিসেবে paint করে।

6. BoxShape.circle
   - BoxDecoration-এর circular shape option।

7. ClipOval
   - Child widget-কে oval shape-এ clip করে।

8. CircleAvatar
   - Circular avatar widget।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Perfect circle

const CircleBorder(
  eccentricity: 0,
);

📌 B. Full oval

const CircleBorder(
  eccentricity: 1,
);

📌 C. Custom side

const CircleBorder(
  side: BorderSide(
    color: Colors.teal,
    width: 3,
  ),
);

📌 D. Copy with

final oval = const CircleBorder().copyWith(
  eccentricity: 1,
  side: const BorderSide(color: Colors.teal, width: 2),
);

📌 E. Scale

final scaled = const CircleBorder(
  side: BorderSide(width: 4),
).scale(0.5);

📌 F. ShapeDecoration

ShapeDecoration(
  color: Colors.teal.shade100,
  shape: const CircleBorder(),
);

📌 G. Button shape

FilledButton(
  style: FilledButton.styleFrom(
    shape: const CircleBorder(),
  ),
  onPressed: () {},
  child: const Icon(Icons.person),
);

📌 H. Compare with OvalBorder
   - একই rectangular Rect-এ CircleBorder(eccentricity: 0) ও OvalBorder() compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CircleBorder
- ShapeBorder
- OutlinedBorder
- OvalBorder
- BorderSide
- ShapeDecoration
- DecoratedBox
- FilledButton
- OutlinedButton
- BoxShape
- ClipOval
- CircleAvatar

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create CircleBorder with default eccentricity.
2. Compare eccentricity 0.0, 0.5 and 1.0.
3. Change the border side color and width.
4. Use CircleBorder in ShapeDecoration.
5. Use CircleBorder in FilledButton.styleFrom().
6. Compare CircleBorder and OvalBorder in a non-square Rect.
7. Update side and eccentricity with copyWith().
8. Scale the border using scale().
9. Compare BoxShape.circle and CircleBorder.
10. Use ClipOval to clip an image or avatar.

================================================================================
*/
