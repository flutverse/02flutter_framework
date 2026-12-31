import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const AlignmentDirectionalPracticeApp());

class AlignmentDirectionalPracticeApp extends StatelessWidget {
  const AlignmentDirectionalPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('AlignmentDirectional Practice')),
        body: Center(
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Container(
              width: 240,
              height: 160,
              color: Colors.teal.shade100,
              child: const Align(
                alignment: AlignmentDirectional.centerStart,
                child: Icon(Icons.place, size: 40),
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
🇧🇩 2. CLASS OVERVIEW – ALIGNMENTDIRECTIONAL
================================================================================

📌 AlignmentDirectional কী?
   - AlignmentDirectional হলো rectangle-এর মধ্যে একটি point নির্ধারণের immutable
     value class।
   - এর horizontal coordinate start/end ব্যবহার করে এবং TextDirection অনুযায়ী
     physical left/right-এ resolve হয়।
   - এটি Widget নয়; Align, FittedBox ও অন্যান্য AlignmentGeometry parameter-এ
     value হিসেবে ব্যবহার হয়।

📌 Inheritance:
   Object → AlignmentGeometry → AlignmentDirectional

📌 Coordinate system:
   - AlignmentDirectional(0, 0) = center।
   - start = reading direction-এর শুরু।
   - end = reading direction-এর শেষ।
   - y: -1 top, 0 center, +1 bottom।
   - LTR-এ start left এবং end right।
   - RTL-এ start right এবং end left।

================================================================================
🇧🇩 3. CONSTRUCTOR AND CONSTANTS
================================================================================

📌 Constructor:

const AlignmentDirectional(double start, double y)
   - Custom directional alignment point তৈরি করে।

📌 Common constants:

1. AlignmentDirectional.topStart
2. AlignmentDirectional.topCenter
3. AlignmentDirectional.topEnd
4. AlignmentDirectional.centerStart
5. AlignmentDirectional.center
6. AlignmentDirectional.centerEnd
7. AlignmentDirectional.bottomStart
8. AlignmentDirectional.bottomCenter
9. AlignmentDirectional.bottomEnd

================================================================================
🇧🇩 4. PROPERTIES
================================================================================

1. start → double
   - Horizontal logical alignment fraction।
   - Negative value start side-এর দিকে; positive value end side-এর দিকে।

2. y → double
   - Vertical alignment fraction।
   - -1.0 top, 0.0 center, +1.0 bottom।

================================================================================
🇧🇩 5. METHODS
================================================================================

1. resolve(TextDirection? direction) → Alignment
   - Direction অনুযায়ী start/end-কে physical x coordinate-এ convert করে।

2. alongSize(Size other) → Offset
   - Size-এর মধ্যে alignment point-এর Offset নির্ধারণ করে।

3. alongOffset(Offset other) → Offset
   - দেওয়া Offset-এর বরাবর alignment fraction-এর Offset নির্ধারণ করে।

4. withinRect(Rect rect) → Offset
   - নির্দিষ্ট Rect-এর মধ্যে alignment point ফেরত দেয়।

5. inscribe(Size size, Rect rect) → Rect
   - নির্দিষ্ট Rect-এর মধ্যে given Size-কে alignment অনুযায়ী position করে।

6. add(AlignmentGeometry other) → AlignmentGeometry
   - অন্য AlignmentGeometry-এর সঙ্গে যোগ করে।

================================================================================
🇧🇩 6. OPERATORS AND STATIC METHOD
================================================================================

📌 Operators:
   - a + b: দুই AlignmentDirectional যোগ করে।
   - a - b: দুই AlignmentDirectional বিয়োগ করে।
   - -a: start ও y coordinate-এর sign উল্টে দেয়।
   - a * factor: coordinate-কে factor দিয়ে গুণ করে।
   - a / factor: coordinate-কে factor দিয়ে ভাগ করে।
   - a ~/ factor: Integer division করে।
   - a % factor: coordinate-এর remainder হিসাব করে।
   - a == b: Value equality পরীক্ষা করে।

📌 Static method:

AlignmentDirectional.lerp(
  AlignmentDirectional? a,
  AlignmentDirectional? b,
  double t,
)
   - দুই AlignmentDirectional-এর মধ্যে linear interpolation করে।

================================================================================
🇧🇩 7. RELATED CLASSES AND WIDGETS
================================================================================

- AlignmentGeometry
- Alignment
- FractionalOffset
- Directionality
- TextDirection
- Align
- Center
- FittedBox
- FractionallySizedBox
- Container

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. AlignmentDirectional.centerStart ব্যবহার করো।
2. LTR direction-এ start/end alignment পরীক্ষা করো।
3. RTL direction-এ একই alignment পরীক্ষা করো।
4. start ও y coordinate দিয়ে custom alignment তৈরি করো।
5. resolve() দিয়ে AlignmentDirectional-কে Alignment-এ convert করো।
6. withinRect() ও inscribe() ব্যবহার করো।
7. lerp() দিয়ে দুই directional alignment-এর মাঝের value তৈরি করো।
8. Alignment ও AlignmentDirectional-এর পার্থক্য ব্যাখ্যা করো।

================================================================================
*/
