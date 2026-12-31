import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const StadiumBorderPracticeApp());

class StadiumBorderPracticeApp extends StatelessWidget {
  const StadiumBorderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('StadiumBorder Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DecoratedBox(
                decoration: ShapeDecoration(
                  color: Colors.teal.shade100,
                  shape: const StadiumBorder(
                    side: BorderSide(color: Colors.teal, width: 2),
                  ),
                ),
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  child: Text('Stadium shape'),
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(
                style: FilledButton.styleFrom(
                  shape: const StadiumBorder(
                    side: BorderSide(color: Colors.teal, width: 2),
                  ),
                ),
                onPressed: () {},
                child: const Text('Stadium Button'),
              ),
              const SizedBox(height: 24),
              DecoratedBox(
                decoration: ShapeDecoration(
                  color: Colors.teal.shade100,
                  shape: const StadiumBorder(),
                ),
                child: const SizedBox(
                  width: 220,
                  height: 80,
                  child: Center(child: Text('Wide capsule')),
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

1. StadiumBorder একটি ShapeBorder, যা rectangular area-এর মধ্যে stadium/capsule outline তৈরি করে।
2. side দিয়ে outline-এর color ও width configure করা হয়েছে।
3. ShapeDecoration-এর shape parameter StadiumBorder গ্রহণ করে।
4. FilledButton.styleFrom(shape: ...) button-এর shape configure করে।
5. Shape-এর short axis-এর অর্ধেক radius হিসেবে ব্যবহৃত হয়; আলাদা radius parameter নেই।
6. Rect বেশি চওড়া হলে semicircle ends left/right-এ থাকে; বেশি উঁচু হলে top/bottom-এ থাকে।

================================================================================
🇧🇩 3. LEARNING TOPIC – STADIUMBORDER
================================================================================

📌 StadiumBorder কী?
   - Rectangle-এর মধ্যে capsule/stadium-shaped border তৈরি করে।
   - দুই প্রান্ত semicircle এবং মাঝের অংশ straight edge হয়।
   - এটি ShapeBorder-এর concrete implementation।

📌 Shape behavior:
   - Wide rectangle: semicircular ends বাম ও ডানে থাকে।
   - Tall rectangle: semicircular ends উপরে ও নিচে থাকে।
   - Square: CircleBorder-এর মতো circular shape হয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. side default BorderSide.none।
   2. আলাদা radius parameter নেই।
   3. Shape available Rect-এর short side অনুযায়ী capsule radius নির্ধারণ করে।
   4. ShapeDecoration ও ButtonStyle-এ ব্যবহার করা যায়।
   5. copyWith() দিয়ে side পরিবর্তন করা যায়।
   6. scale() border width scale করে।
   7. ShapeBorder.lerp() দিয়ে অন্য shape-এর সঙ্গে interpolate করা যায়।

📌 শেখার লক্ষ্য:
   - Stadium shape বোঝা।
   - BorderSide configure করা।
   - StadiumBorder ও RoundedRectangleBorder তুলনা করা।
   - Button ও ShapeDecoration-এ ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – STADIUMBORDER
================================================================================

📌 Constructor:

const StadiumBorder({
  BorderSide side = BorderSide.none,
})

1. side → BorderSide
   - Default BorderSide.none।
   - Outline-এর color, width, style ও strokeAlign নির্ধারণ করে।

================================================================================
🇧🇩 4.1 STADIUMBORDER – PROPERTIES
================================================================================

1. side → BorderSide
   - Border outline-এর color ও width; inherited from OutlinedBorder।

2. dimensions → EdgeInsetsGeometry
   - BorderSide.strokeInset অনুযায়ী inset; inherited from OutlinedBorder।

3. preferPaintInterior → bool
   - ShapeBorder interior painting support করে কি না।

================================================================================
🇧🇩 4.2 STADIUMBORDER – METHODS
================================================================================

1. copyWith({BorderSide? side}) → StadiumBorder
   - Existing side replace করে নতুন StadiumBorder তৈরি করে।

2. scale(double t) → ShapeBorder
   - BorderSide width scale করে।

3. getInnerPath(Rect rect, {TextDirection? textDirection}) → Path
   - Stadium shape-এর inner path তৈরি করে।

4. getOuterPath(Rect rect, {TextDirection? textDirection}) → Path
   - Stadium shape-এর outer path তৈরি করে।

5. paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) → void
   - Canvas-এ stadium border paint করে।

6. paintInterior(
     Canvas canvas,
     Rect rect,
     Paint paint, {
       TextDirection? textDirection,
     }
   ) → void
   - Stadium shape-এর interior paint করে।

7. add(ShapeBorder other, {bool reversed = false}) → ShapeBorder?
   - অন্য ShapeBorder-এর সঙ্গে combine করার চেষ্টা করে।

8. lerpFrom(ShapeBorder? a, double t) → ShapeBorder?
   - অন্য ShapeBorder থেকে StadiumBorder-এ interpolate করে।

9. lerpTo(ShapeBorder? b, double t) → ShapeBorder?
   - StadiumBorder থেকে অন্য ShapeBorder-এ interpolate করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ShapeBorder
   - Shape outline-এর abstract base class।

2. OutlinedBorder
   - BorderSide-ভিত্তিক outline-এর base class।

3. BorderSide
   - Outline-এর color, width ও style নির্ধারণ করে।

4. RoundedRectangleBorder
   - Rounded rectangle outline তৈরি করে।

5. CircleBorder
   - Circle/oval outline তৈরি করে।

6. ShapeDecoration
   - StadiumBorder-কে decoration হিসেবে paint করে।

7. FilledButton
   - ButtonStyle.shape দিয়ে StadiumBorder ব্যবহার করতে পারে।

8. Chip
   - Shape configuration support করে; default shape theme/API অনুযায়ী নির্ধারিত হয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Default stadium

const StadiumBorder();

📌 B. Custom side

const StadiumBorder(
  side: BorderSide(
    color: Colors.teal,
    width: 3,
  ),
);

📌 C. ShapeDecoration

ShapeDecoration(
  color: Colors.teal.shade100,
  shape: const StadiumBorder(),
);

📌 D. FilledButton

FilledButton(
  style: FilledButton.styleFrom(
    shape: const StadiumBorder(),
  ),
  onPressed: () {},
  child: const Text('Capsule button'),
);

📌 E. Copy side

final custom = const StadiumBorder().copyWith(
  side: const BorderSide(color: Colors.teal, width: 2),
);

📌 F. Scale border

final scaled = const StadiumBorder(
  side: BorderSide(width: 4),
).scale(0.5);

📌 G. Compare shapes
   - একই width/height-এ StadiumBorder, CircleBorder ও RoundedRectangleBorder compare করো।
   - Rect wide/tall করলে stadium ends কীভাবে rotate হয় observe করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- StadiumBorder
- ShapeBorder
- OutlinedBorder
- BorderSide
- ShapeDecoration
- DecoratedBox
- FilledButton
- ButtonStyle
- RoundedRectangleBorder
- CircleBorder
- Chip

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a StadiumBorder with default side.
2. Add a custom BorderSide.
3. Apply it to ShapeDecoration.
4. Apply it to FilledButton.styleFrom().
5. Compare wide and tall rectangles.
6. Compare StadiumBorder with RoundedRectangleBorder.
7. Compare StadiumBorder with CircleBorder in a square.
8. Change side width and color.
9. Use copyWith() to update side.
10. Use ShapeBorder.lerp() to transition from StadiumBorder to CircleBorder.

================================================================================
*/
