import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const BoxShapePracticeApp());

class BoxShapePracticeApp extends StatelessWidget {
  const BoxShapePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('BoxShape Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 220,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.teal.shade100,
                  border: Border.all(color: Colors.teal, width: 2),
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: const Text('Rectangle'),
              ),
              const SizedBox(height: 24),
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  color: Colors.teal.shade100,
                  border: Border.all(color: Colors.teal, width: 2),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Text('Circle'),
              ),
              const SizedBox(height: 24),
              Container(
                width: 220,
                height: 100,
                decoration: const BoxDecoration(
                  color: Colors.teal,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Text('Circle in wide box'),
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

1. BoxShape একটি enum; এটি BoxDecoration-এর shape property-তে ব্যবহৃত হয়।
2. BoxShape.rectangle rectangular box তৈরি করে।
3. BoxShape.circle available Rect-এর মধ্যে centered circle তৈরি করে।
4. Rectangle shape-এ borderRadius কাজ করে।
5. Circle shape ব্যবহার করলে borderRadius অবশ্যই null রাখতে হবে; একসঙ্গে দিলে assertion হয়।
6. Wide rectangular box-এ BoxShape.circle দিলে shortest side অনুযায়ী circle তৈরি হয়।
7. BoxShape child clipping control করে না; clipping আলাদাভাবে configure করতে হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – BOXSHAPE
================================================================================

📌 BoxShape কী?
   - BoxDecoration-এর box geometry নির্বাচন করার enum।
   - এটি Widget বা class নয়; enum values rectangle ও circle।

📌 Enum values:
   1. BoxShape.rectangle
      - Rectangular box।
      - borderRadius প্রয়োগ করা যায়।
      - Default value।

   2. BoxShape.circle
      - Available Rect-এর মধ্যে circle।
      - Circle-এর diameter shortest side-এর সমান।
      - borderRadius non-null দেওয়া যাবে না; BoxDecoration constructor assertion হবে।

📌 Important distinction:
   - BoxShape.circle: BoxDecoration-এর painted box shape।
   - CircleBorder: ShapeBorder class; Material/ShapeDecoration/Button shape-এ ব্যবহার হয়।
   - ClipOval: Child widget-কে oval/circle shape-এ clip করে।
   - CircleAvatar: Circular avatar widget।

📌 শেখার লক্ষ্য:
   - BoxShape-এর enum values বোঝা।
   - Rectangle ও circle box তৈরি করা।
   - BoxShape ও ShapeBorder-এর পার্থক্য বোঝা।
   - Child clipping-এর জন্য সঠিক widget বেছে নেওয়া।

================================================================================
🇧🇩 4. MAIN API REFERENCE – BOXSHAPE
================================================================================

📌 Enum:

enum BoxShape {
  rectangle,
  circle,
}

1. BoxShape.rectangle
   - Rectangular box।
   - BoxDecoration-এর default shape।

2. BoxShape.circle
   - Available Rect-এর মধ্যে centered circle।
   - Circle-এর diameter shortest side-এর সমান।

📌 BoxShape-এর নিজস্ব constructor, properties বা methods নেই; এটি enum।

================================================================================
🇧🇩 4.1 BOXDECORATION.SHAPE – RELATED PROPERTY
================================================================================

BoxDecoration({
  BoxShape shape = BoxShape.rectangle,
  BorderRadiusGeometry? borderRadius,
  // অন্যান্য decoration properties
})

1. shape → BoxShape
   - Rectangle অথবা circle নির্বাচন করে।

2. borderRadius → BorderRadiusGeometry?
   - Rectangle shape-এর corner radius।
   - Circle shape-এর সঙ্গে borderRadius non-null হলে assertion হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. BoxDecoration
   - shape property-তে BoxShape ব্যবহার করে।

2. BorderRadius
   - Rectangle corner radius configure করে।

3. CircleBorder
   - ShapeBorder-based circular outline।

4. ShapeBorder
   - Shape outline-এর abstract base class।

5. ClipOval
   - Child widget-কে oval/circle shape-এ clip করে।

6. CircleAvatar
   - Profile/avatar-এর circular container।

7. DecoratedBox
   - Decoration render করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Rectangle

const BoxDecoration(
  color: Colors.teal,
  shape: BoxShape.rectangle,
);

📌 B. Rounded rectangle

BoxDecoration(
  color: Colors.teal,
  shape: BoxShape.rectangle,
  borderRadius: BorderRadius.circular(20),
);

📌 C. Circle

const BoxDecoration(
  color: Colors.teal,
  shape: BoxShape.circle,
);

📌 D. Circle image clipping

ClipOval(
  child: Image.network(
    'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
    width: 120,
    height: 120,
    fit: BoxFit.cover,
  ),
);

📌 E. Compare with CircleBorder

Material(
  shape: const CircleBorder(),
  clipBehavior: Clip.antiAlias,
  child: const SizedBox(
    width: 120,
    height: 120,
    child: Center(child: Text('CircleBorder')),
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- BoxShape
- BoxDecoration
- BorderRadius
- CircleBorder
- ShapeBorder
- ClipOval
- CircleAvatar
- DecoratedBox
- Container
- Material

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a rectangle using BoxShape.rectangle.
2. Create a circle using BoxShape.circle.
3. Change the box width and height and observe circle size.
4. Apply BorderRadius to a rectangle.
5. Set borderRadius with BoxShape.circle and observe the constructor assertion; keep it null.
6. Compare BoxShape.circle and CircleBorder.
7. Clip a network image using ClipOval.
8. Create a circular profile avatar using CircleAvatar.
9. Compare DecoratedBox and Container.
10. Build a responsive avatar row with circular images.

================================================================================
*/
