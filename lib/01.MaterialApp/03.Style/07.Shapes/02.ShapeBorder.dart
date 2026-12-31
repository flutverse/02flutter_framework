import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ShapeBorderPracticeApp());

class ShapeBorderPracticeApp extends StatelessWidget {
  const ShapeBorderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ShapeBorder roundedShape = RoundedRectangleBorder(
      side: const BorderSide(color: Colors.teal, width: 3),
      borderRadius: BorderRadius.circular(24),
    );

    final ShapeBorder circleShape = const CircleBorder(
      side: BorderSide(color: Colors.teal, width: 3),
    );

    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ShapeBorder Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DecoratedBox(
                decoration: ShapeDecoration(
                  color: Colors.teal.shade50,
                  shape: roundedShape,
                ),
                child: const SizedBox(
                  width: 240,
                  height: 120,
                  child: Center(child: Text('Rounded shape')),
                ),
              ),
              const SizedBox(height: 24),
              DecoratedBox(
                decoration: ShapeDecoration(
                  color: Colors.teal.shade50,
                  shape: circleShape,
                ),
                child: const SizedBox(
                  width: 140,
                  height: 140,
                  child: Center(child: Text('Circle')),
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

1. ShapeBorder একটি abstract base class; সরাসরি instantiate করা যায় না।
2. RoundedRectangleBorder ও CircleBorder হলো concrete ShapeBorder implementations।
3. ShapeBorder variable-এ যেকোনো compatible shape রাখা যায়।
4. ShapeDecoration.shape একটি ShapeBorder গ্রহণ করে।
5. ShapeBorder shape-এর outer/inner path, painting ও interpolation behavior নির্ধারণ করে।
6. ShapeBorder নিজে Widget নয়; DecoratedBox/ShapeDecoration/Material-এর মাধ্যমে render হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – SHAPEBORDER
================================================================================

📌 ShapeBorder কী?
   - Flutter painting library-এর abstract class, যা shape outline describe ও paint করে।
   - এটি shape geometry, border thickness, clipping paths ও interpolation-এর common API দেয়।
   - Concrete subclasses নিজেদের geometry implement করে।

📌 Common implementations:
   - RoundedRectangleBorder
   - BeveledRectangleBorder
   - ContinuousRectangleBorder
   - CircleBorder
   - StadiumBorder
   - OvalBorder
   - RoundedSuperellipseBorder

📌 ShapeBorder বনাম BoxBorder:
   - ShapeBorder general shape outline-এর base class।
   - BoxBorder box edge-এর চার side নিয়ে কাজ করে; Border/BorderDirectional implement করে।
   - Border হলো ShapeBorder-এর subclass এবং BoxBorder implement করে।

📌 কোথায় ব্যবহার হয়?
   - ShapeDecoration.shape
   - Material.shape
   - ButtonStyle.shape
   - Dialog/other Material surfaces-এর shape configuration।

📌 শেখার লক্ষ্য:
   - Abstract ShapeBorder API বোঝা।
   - Concrete shape classes শনাক্ত করা।
   - Outer/inner path ও paint methods-এর কাজ বোঝা।
   - ShapeBorder.lerp() দিয়ে shape transition করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SHAPEBORDER
================================================================================

📌 Abstract constructor:

const ShapeBorder()

   - Abstract const constructor।
   - Subclass-কে const constructor support করতে সক্ষম করে।

📌 Properties:

1. dimensions → EdgeInsetsGeometry
   - Border width-এর জন্য প্রয়োজনীয় inset।
   - Border paint-এর গুরুত্বপূর্ণ অংশ ঢেকে না ফেলতে content inset নির্ধারণে ব্যবহার হয়।

2. preferPaintInterior → bool
   - ShapeBorder নিজস্ব paintInterior implementation সরবরাহ করে কি না জানায়।

================================================================================
🇧🇩 4.1 SHAPEBORDER – ABSTRACT METHODS
================================================================================

1. getInnerPath(
     Rect rect, {
       TextDirection? textDirection,
     }
   ) → Path
   - Shape-এর inner edge describe করা Path তৈরি করে।

2. getOuterPath(
     Rect rect, {
       TextDirection? textDirection,
     }
   ) → Path
   - Shape-এর outer edge describe করা Path তৈরি করে।

3. paint(
     Canvas canvas,
     Rect rect, {
       TextDirection? textDirection,
     }
   ) → void
   - Canvas-এ border outline paint করে।

4. paintInterior(
     Canvas canvas,
     Rect rect,
     Paint paint, {
       TextDirection? textDirection,
     }
   ) → void
   - Concrete base implementation; default implementation debug mode-এ assertion করে।
   - preferPaintInterior true হলে subclass-কে এটি override করে interior paint করতে হয়।

5. hitTest(Rect rect, Offset position, {TextDirection? textDirection}) → bool
   - নির্দিষ্ট Rect-এর outer path-এর মধ্যে position আছে কি না পরীক্ষা করে।

📌 textDirection:
   - BorderRadiusDirectional-এর মতো logical direction-dependent geometry resolve করতে লাগে।
   - Shape direction-independent হলে null থাকতে পারে।

================================================================================
🇧🇩 4.2 SHAPEBORDER – METHODS
================================================================================

1. add(ShapeBorder other, {bool reversed = false}) → ShapeBorder? (protected)
   - দুইটি border amalgamate করে নতুন ShapeBorder তৈরি করার চেষ্টা করে।
   - Support না করলে null ফেরত দিতে পারে।

2. scale(double t) → ShapeBorder
   - Border-এর dimensions/visual values scale করে।

3. lerpFrom(ShapeBorder? a, double t) → ShapeBorder? (protected)
   - অন্য ShapeBorder থেকে current shape-এ interpolate করার override hook।

4. lerpTo(ShapeBorder? b, double t) → ShapeBorder? (protected)
   - Current shape থেকে অন্য ShapeBorder-এ interpolate করার override hook।

5. ShapeBorder.lerp(ShapeBorder? a, ShapeBorder? b, double t) → ShapeBorder?
   - দুইটি ShapeBorder-এর মধ্যে interpolation করে।
   - Subclass-এর lerpFrom/lerpTo implementation ব্যবহার করে।

6. operator +(ShapeBorder other) → ShapeBorder
   - দুইটি shape border combine করার চেষ্টা করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. OutlinedBorder
   - BorderSide-based outlined shape-এর abstract subclass।

2. BoxBorder
   - Rectangular box border-এর abstract class।

3. Border
   - Four-sided box border; ShapeBorder ও BoxBorder API implement করে।

4. RoundedRectangleBorder
   - Rounded corner-সহ rectangle outline।

5. CircleBorder
   - Circle/oval outline।

6. StadiumBorder
   - Capsule outline।

7. ShapeDecoration
   - ShapeBorder-কে Decoration হিসেবে render করে।

8. Material
   - Material surface-এর shape configure করে।

9. NotchedShape
   - Notch-সহ custom shape outline describe করে; এটি ShapeBorder-এর subclass নয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Use a ShapeBorder variable

ShapeBorder shape = const StadiumBorder();

📌 B. Use in ShapeDecoration

ShapeDecoration(
  color: Colors.teal.shade100,
  shape: const CircleBorder(),
);

📌 C. Use in Material

Material(
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(20)),
  ),
  child: const Padding(
    padding: EdgeInsets.all(20),
    child: Text('Material shape'),
  ),
);

📌 D. Read dimensions

final EdgeInsetsGeometry insets =
    const RoundedRectangleBorder(
      side: BorderSide(width: 3),
    ).dimensions;

📌 E. Interpolate shapes

final ShapeBorder? middle = ShapeBorder.lerp(
  const CircleBorder(),
  const RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(24)),
  ),
  0.5,
);

📌 F. Inspect paths
   - getOuterPath() ও getInnerPath() দিয়ে custom clip/border geometry বুঝে নাও।
   - Path নিজে paint করতে CustomPainter ব্যবহার করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ShapeBorder
- OutlinedBorder
- BoxBorder
- Border
- BorderDirectional
- BorderSide
- RoundedRectangleBorder
- BeveledRectangleBorder
- ContinuousRectangleBorder
- CircleBorder
- StadiumBorder
- OvalBorder
- RoundedSuperellipseBorder
- ShapeDecoration
- Material
- NotchedShape

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a ShapeBorder variable holding RoundedRectangleBorder.
2. Replace it with CircleBorder and StadiumBorder.
3. Use the shape in ShapeDecoration.
4. Use the shape in Material.shape.
5. Read dimensions from a bordered shape.
6. Compare getInnerPath() and getOuterPath().
7. Use ShapeBorder.lerp() to animate between two shapes.
8. Compare ShapeBorder and BoxBorder.
9. Inspect OutlinedBorder and its subclasses.
10. Build a card whose shape transitions between rounded rectangle and circle.

================================================================================
*/
