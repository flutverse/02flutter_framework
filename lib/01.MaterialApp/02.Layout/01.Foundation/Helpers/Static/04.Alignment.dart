import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const AlignmentPracticeApp());

class AlignmentPracticeApp extends StatelessWidget {
  const AlignmentPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Alignment Practice')),
        body: Center(
          child: Container(
            width: 240,
            height: 160,
            color: Colors.teal.shade100,
            child: const Align(
              alignment: Alignment.bottomRight,
              child: Icon(Icons.place, size: 40),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CLASS OVERVIEW – ALIGNMENT
================================================================================

📌 Alignment কী?
   - Alignment হলো rectangle-এর মধ্যে একটি point নির্ধারণ করার immutable value class।
   - Align, FittedBox, Container এবং অন্যান্য painting/layout API-তে child বা
     content position নির্ধারণে ব্যবহৃত হয়।
   - এটি Widget নয়।

📌 Inheritance:
   Object → AlignmentGeometry → Alignment

📌 Coordinate system:
   - Alignment(0, 0) = center।
   - x: -1 left, 0 center, +1 right।
   - y: -1 top, 0 center, +1 bottom।
   - x/y -1 থেকে +1-এর বাইরেও হতে পারে; তখন point rectangle-এর বাইরে অবস্থান করে।
   - Alignment physical visual coordinates ব্যবহার করে; TextDirection অনুযায়ী
     x direction পরিবর্তিত হয় না।

📌 শেখার লক্ষ্য:
   - x/y coordinate দিয়ে alignment বোঝা।
   - Preset constants ব্যবহার করা।
   - Alignment ও AlignmentDirectional-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 3. CONSTRUCTOR AND CONSTANTS
================================================================================

📌 Constructor:

const Alignment(double x, double y)
   - Custom alignment point তৈরি করে।

📌 Common constants:

1. Alignment.topLeft       → (-1, -1)
2. Alignment.topCenter     → ( 0, -1)
3. Alignment.topRight      → ( 1, -1)
4. Alignment.centerLeft    → (-1,  0)
5. Alignment.center        → ( 0,  0)
6. Alignment.centerRight   → ( 1,  0)
7. Alignment.bottomLeft    → (-1,  1)
8. Alignment.bottomCenter  → ( 0,  1)
9. Alignment.bottomRight   → ( 1,  1)

================================================================================
🇧🇩 4. PROPERTIES
================================================================================

1. x → double
   - Horizontal alignment fraction।
   - -1.0 left, 0.0 center, +1.0 right।

2. y → double
   - Vertical alignment fraction।
   - -1.0 top, 0.0 center, +1.0 bottom।

3. hashCode → int
   - Alignment value-এর hash code দেয়।

================================================================================
🇧🇩 5. METHODS
================================================================================

1. alongSize(Size other) → Offset
   - Size-এর মধ্যে alignment point-এর Offset নির্ধারণ করে।

2. alongOffset(Offset other) → Offset
   - দেওয়া Offset-এর বরাবর alignment fraction-এর Offset নির্ধারণ করে।

3. withinRect(Rect rect) → Offset
   - নির্দিষ্ট Rect-এর মধ্যে alignment point ফেরত দেয়।

4. inscribe(Size size, Rect rect) → Rect
   - নির্দিষ্ট Rect-এর মধ্যে given Size-কে alignment অনুযায়ী position করে।

5. resolve(TextDirection? direction) → Alignment
   - Alignment physical coordinates ব্যবহার করে; নিজেকে ফেরত দেয়।

6. add(AlignmentGeometry other) → AlignmentGeometry
   - অন্য AlignmentGeometry-এর সঙ্গে যোগ করে; mixed Alignment ও
     AlignmentDirectional থাকলে result resolve() করে concrete Alignment নিতে হয়।

7. toString() → String
   - Alignment-এর string representation দেয়।

================================================================================
🇧🇩 6. OPERATORS AND STATIC METHOD
================================================================================

📌 Operators:
   - a + b: দুই Alignment যোগ করে।
   - a - b: দুই Alignment বিয়োগ করে।
   - -a: x ও y coordinate-এর sign উল্টে দেয়।
   - a * factor: x ও y-কে factor দিয়ে গুণ করে।
   - a / factor: x ও y-কে factor দিয়ে ভাগ করে।
   - a ~/ factor: Integer division করে।
   - a % factor: x/y-এর remainder হিসাব করে।
   - a == b: Value equality পরীক্ষা করে।

📌 Static method:

Alignment.lerp(Alignment? a, Alignment? b, double t)
   - দুই Alignment-এর মধ্যে linear interpolation করে।
   - a বা b null হলে Alignment.center থেকে অন্য alignment-এ interpolation করে।

================================================================================
🇧🇩 7. RELATED CLASSES AND WIDGETS
================================================================================

- AlignmentGeometry
- AlignmentDirectional
- FractionalOffset
- Align
- Center
- FittedBox
- FractionallySizedBox
- Container
- Offset
- Size
- Rect
- TextDirection

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Alignment.topLeft থেকে Alignment.bottomRight পর্যন্ত preset constants পরীক্ষা করো।
2. Alignment(0.5, -0.5) ব্যবহার করো।
3. x ও y-এর value -1 থেকে +1-এর বাইরে দিয়ে ফলাফল দেখো।
4. alongSize() দিয়ে একটি Size-এর মধ্যে alignment point বের করো।
5. withinRect() দিয়ে Rect-এর মধ্যে point বের করো।
6. inscribe() দিয়ে Rect-এর মধ্যে ছোট Size position করো।
7. Alignment.lerp() দিয়ে দুই alignment-এর মাঝের value তৈরি করো।
8. Alignment ও AlignmentDirectional-এর LTR/RTL behavior তুলনা করো।

================================================================================
*/
