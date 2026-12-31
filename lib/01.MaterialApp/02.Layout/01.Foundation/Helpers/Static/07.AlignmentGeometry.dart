import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const AlignmentGeometryPracticeApp());

class AlignmentGeometryPracticeApp extends StatelessWidget {
  const AlignmentGeometryPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    const AlignmentGeometry alignment = AlignmentDirectional.centerStart;

    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('AlignmentGeometry Practice')),
        body: Center(
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Container(
              width: 240,
              height: 160,
              color: Colors.teal.shade100,
              child: Align(
                alignment: alignment,
                child: const Icon(Icons.place, size: 40),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CLASS OVERVIEW – ALIGNMENTGEOMETRY
================================================================================

📌 AlignmentGeometry কী?
   - AlignmentGeometry হলো alignment value-এর abstract base class।
   - Alignment ও AlignmentDirectional—দুই ধরনের alignment value এই type-এ
     গ্রহণ করা যায়।
   - Align, FittedBox, FractionallySizedBox এবং আরও কিছু API-তে ব্যবহৃত হয়।

📌 Inheritance:
   Object → AlignmentGeometry
                   ├── Alignment
                   │      └── FractionalOffset
                   └── AlignmentDirectional

📌 মূল উদ্দেশ্য:
   - API-কে physical alignment অথবা direction-aware alignment—দুই ধরনের value
     গ্রহণ করার সুযোগ দেওয়া।
   - resolve(TextDirection) দিয়ে generic value-কে concrete Alignment-এ convert করা।

================================================================================
🇧🇩 3. CONSTRUCTORS AND FACTORY CONSTRUCTORS
================================================================================

1. const AlignmentGeometry()
   - Abstract const constructor।

2. AlignmentGeometry.xy(double x, double y)
   - Factory constructor; Alignment তৈরি করে।

3. AlignmentGeometry.directional(double start, double y)
   - Factory constructor; AlignmentDirectional তৈরি করে।

================================================================================
🇧🇩 4. CONSTANTS
================================================================================

AlignmentGeometry-এর static constants:

1. topLeft
2. topCenter
3. topRight
4. centerLeft
5. center
6. centerRight
7. bottomLeft
8. bottomCenter
9. bottomRight
10. topStart
11. topEnd
12. centerStart
13. centerEnd
14. bottomStart
15. bottomEnd

📌 topCenter, center ও bottomCenter physical ও directional—দুই coordinate
   family-তেই একই visual position নির্দেশ করে।

================================================================================
🇧🇩 5. PROPERTIES
================================================================================

1. hashCode → int
   - AlignmentGeometry value-এর hash code দেয়।

================================================================================
🇧🇩 6. METHODS
================================================================================

1. add(AlignmentGeometry other) → AlignmentGeometry
   - দুই AlignmentGeometry value যোগ করে।
   - Mixed Alignment ও AlignmentDirectional যোগ হলে intermediate mixed
     geometry তৈরি হতে পারে।

2. resolve(TextDirection? direction) → Alignment
   - Directional component-কে physical x coordinate-এ convert করে।
   - Mixed geometry-ও resolve করে concrete Alignment ফেরত দেয়।

3. toString() → String
   - AlignmentGeometry-এর string representation দেয়।

================================================================================
🇧🇩 7. OPERATORS AND STATIC METHOD
================================================================================

📌 Operators:
   - a * factor: alignment coordinate scale করে।
   - a / factor: coordinate ভাগ করে।
   - a ~/ factor: integer division করে।
   - a % factor: coordinate remainder হিসাব করে।
   - -a: alignment coordinate negate করে।
   - a == b: value equality পরীক্ষা করে।

📌 Static method:

AlignmentGeometry.lerp(
  AlignmentGeometry? a,
  AlignmentGeometry? b,
  double t,
)

   - দুই AlignmentGeometry-এর মধ্যে linear interpolation করে।
   - a null হলে AlignmentDirectional/Alignment-এর zero coordinate থেকে b পর্যন্ত interpolate করে; b null হলে a থেকে zero coordinate-এ interpolate করে।
   - Mixed subtype হলে result resolve() করে concrete Alignment-এ convert করা যায়।

================================================================================
🇧🇩 8. RELATED CLASSES AND WIDGETS
================================================================================

- Alignment
- AlignmentDirectional
- FractionalOffset
- Directionality
- TextDirection
- Align
- Center
- FittedBox
- FractionallySizedBox

================================================================================
🇧🇩 9. PRACTICE TASKS
================================================================================

1. AlignmentGeometry type variable-এ Alignment assign করো।
2. একই variable-এ AlignmentDirectional assign করো।
3. AlignmentGeometry.xy() ব্যবহার করো।
4. AlignmentGeometry.directional() ব্যবহার করো।
5. LTR ও RTL Directionality-তে resolve() পরীক্ষা করো।
6. AlignmentGeometry.lerp() দিয়ে দুই alignment-এর মাঝের value তৈরি করো।
7. Alignment ও AlignmentDirectional-এর add() method ব্যবহার করে mixed geometry তৈরি করো।
8. Align widget-এ AlignmentGeometry variable ব্যবহার করো।

================================================================================
*/
