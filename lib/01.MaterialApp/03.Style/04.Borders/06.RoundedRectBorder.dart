import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const RoundedRectangleBorderPracticeApp());

class RoundedRectangleBorderPracticeApp extends StatelessWidget {
  const RoundedRectangleBorderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('RoundedRectangleBorder Practice')),
        body: Center(
          child: DecoratedBox(
            decoration: ShapeDecoration(
              color: Colors.teal.shade50,
              shape: RoundedRectangleBorder(
                side: const BorderSide(
                  color: Colors.teal,
                  width: 3,
                ),
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32, vertical: 24),
              child: Text('RoundedRectangleBorder'),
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

1. RoundedRectangleBorder একটি ShapeBorder, যা rounded rectangle outline তৈরি করে।
2. side BorderSide দিয়ে outline-এর color, width, style ও strokeAlign নির্ধারণ করে।
3. borderRadius চারটি corner-এর radius নির্ধারণ করে।
4. ShapeDecoration shape parameter-এ RoundedRectangleBorder গ্রহণ করে।
5. DecoratedBox ShapeDecoration paint করে।
6. Padding child content-কে border থেকে দূরে রাখে।

================================================================================
🇧🇩 3. LEARNING TOPIC – ROUNDEDRECTANGLEBORDER
================================================================================

📌 RoundedRectangleBorder কী?
   - Rounded corners-সহ rectangular outline describe করে।
   - এটি ShapeBorder-এর concrete implementation।
   - সাধারণত ShapeDecoration, Material buttons, cards ও অন্যান্য shape-aware API-তে ব্যবহৃত হয়।

📌 BoxDecoration.borderRadius-এর সঙ্গে পার্থক্য:
   - BoxDecoration.borderRadius box-এর background/image corner geometry configure করে।
   - RoundedRectangleBorder একটি complete shape border; এতে side ও borderRadius দুটোই থাকে।
   - ShapeDecoration.shape অথবা ButtonStyle.shape-এ ব্যবহার করা যায়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. side default BorderSide.none।
   2. borderRadius default BorderRadius.zero।
   3. BorderRadiusGeometry হওয়ায় BorderRadiusDirectional-ও ব্যবহার করা যায়।
   4. side-এর stroke alignment border-এর ভিতরে/কেন্দ্রে/বাইরে অবস্থান নিয়ন্ত্রণ করে।
   5. এটি CircleBorder-এর সঙ্গে interpolate করতে পারে।
   6. ShapeBorder painting-এর জন্য TextDirection দরকার হতে পারে, বিশেষত directional radius-এ।

📌 শেখার লক্ষ্য:
   - RoundedRectangleBorder constructor বোঝা।
   - BorderSide ও BorderRadius একত্রে configure করা।
   - ShapeDecoration ও ButtonStyle-এ shape ব্যবহার করা।
   - copyWith(), scale() ও interpolation ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – ROUNDEDRECTANGLEBORDER
================================================================================

📌 Constructor:

const RoundedRectangleBorder({
  BorderSide side = BorderSide.none,
  BorderRadiusGeometry borderRadius = BorderRadius.zero,
})

1. side → BorderSide
   - Default BorderSide.none।
   - Border outline-এর color, width, style ও strokeAlign নির্ধারণ করে।

2. borderRadius → BorderRadiusGeometry
   - Default BorderRadius.zero।
   - চার corner-এর radius নির্ধারণ করে।
   - BorderRadius অথবা BorderRadiusDirectional ব্যবহার করা যায়।

================================================================================
🇧🇩 4.1 ROUNDEDRECTANGLEBORDER – PROPERTIES
================================================================================

1. side → BorderSide
   - Border outline-এর configuration।

2. borderRadius → BorderRadiusGeometry
   - Corner radii।

3. dimensions → EdgeInsetsGeometry
   - BorderSide.strokeInset অনুযায়ী inset।

4. preferPaintInterior → bool
   - ShapeBorder-এর interior painting implementation preference।

================================================================================
🇧🇩 4.2 ROUNDEDRECTANGLEBORDER – METHODS
================================================================================

1. copyWith({
     BorderSide? side,
     BorderRadiusGeometry? borderRadius,
   }) → RoundedRectangleBorder
   - Selected properties replace করে নতুন border তৈরি করে।

2. scale(double t) → ShapeBorder
   - BorderSide ও borderRadius scale করে।

3. getInnerPath(Rect rect, {TextDirection? textDirection}) → Path
   - Rounded rectangle-এর inner path তৈরি করে।

4. getOuterPath(Rect rect, {TextDirection? textDirection}) → Path
   - Rounded rectangle-এর outer path তৈরি করে।

5. paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) → void
   - Canvas-এ rounded rectangle border paint করে।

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
   - অন্য ShapeBorder থেকে current shape-এ interpolate করে।

9. lerpTo(ShapeBorder? b, double t) → ShapeBorder?
   - Current shape থেকে অন্য ShapeBorder-এ interpolate করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ShapeBorder
   - Shape outline-এর abstract base class।

2. BorderSide
   - Outline-এর color, width, style ও stroke alignment নির্ধারণ করে।

3. BorderRadius
   - Physical corner radius configure করে।

4. BorderRadiusDirectional
   - Direction-aware corner radius configure করে।

5. ShapeDecoration
   - RoundedRectangleBorder-কে decoration হিসেবে paint করে।

6. OutlinedButton
   - ButtonStyle.shape-এর মাধ্যমে rounded rectangle shape ব্যবহার করতে পারে।

7. RoundedSuperellipseBorder
   - Rounded rectangle-এর তুলনায় smoother corner shape তৈরি করে।

8. CircleBorder
   - Circular shape border তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Rounded rectangle shape

const RoundedRectangleBorder(
  borderRadius: BorderRadius.all(Radius.circular(20)),
);

📌 B. Custom side

const RoundedRectangleBorder(
  side: BorderSide(
    color: Colors.teal,
    width: 3,
  ),
  borderRadius: BorderRadius.all(Radius.circular(16)),
);

📌 C. Directional radius

const RoundedRectangleBorder(
  borderRadius: BorderRadiusDirectional.only(
    topStart: Radius.circular(24),
    bottomEnd: Radius.circular(24),
  ),
);

📌 D. Copy with

final updated = const RoundedRectangleBorder().copyWith(
  side: const BorderSide(color: Colors.teal, width: 2),
  borderRadius: BorderRadius.circular(20),
);

📌 E. Scale shape

final scaled = const RoundedRectangleBorder(
  side: BorderSide(width: 2),
  borderRadius: BorderRadius.all(Radius.circular(20)),
).scale(0.5);

📌 F. Use in ShapeDecoration

ShapeDecoration(
  color: Colors.teal.shade100,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(20)),
  ),
);

📌 G. Use in OutlinedButton

OutlinedButton(
  style: OutlinedButton.styleFrom(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
  ),
  onPressed: () {},
  child: const Text('Rounded button'),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- RoundedRectangleBorder
- ShapeBorder
- BorderSide
- BorderRadius
- BorderRadiusDirectional
- ShapeDecoration
- DecoratedBox
- OutlinedButton
- ButtonStyle
- RoundedSuperellipseBorder
- CircleBorder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a RoundedRectangleBorder with no visible side.
2. Add a BorderSide with custom color and width.
3. Change all corner radii.
4. Use different corner radii with BorderRadius.only().
5. Use BorderRadiusDirectional for RTL support.
6. Change strokeAlign.
7. Update the shape using copyWith().
8. Scale the shape using scale().
9. Use the shape in ShapeDecoration and OutlinedButton.
10. Compare RoundedRectangleBorder and RoundedSuperellipseBorder.

================================================================================
*/
