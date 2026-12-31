import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const FractionalOffsetPracticeApp());

class FractionalOffsetPracticeApp extends StatelessWidget {
  const FractionalOffsetPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('FractionalOffset Practice')),
        body: Center(
          child: Container(
            width: 240,
            height: 160,
            color: Colors.teal.shade100,
            child: const Align(
              alignment: FractionalOffset(1.0, 1.0),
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
🇧🇩 2. CLASS OVERVIEW – FRACTIONALOFFSET
================================================================================

📌 FractionalOffset কী?
   - FractionalOffset হলো rectangle-এর মধ্যে একটি point নির্ধারণের immutable
     alignment value class।
   - এটি horizontal ও vertical position-কে top-left origin থেকে fraction হিসেবে
     প্রকাশ করে।
   - এটি Widget নয়; Align ও অন্যান্য AlignmentGeometry API-তে value হিসেবে ব্যবহৃত হয়।

📌 Inheritance:
   Object → AlignmentGeometry → Alignment → FractionalOffset

📌 Coordinate system:
   - FractionalOffset(0, 0) = top-left।
   - FractionalOffset(0.5, 0.5) = center।
   - FractionalOffset(1, 1) = bottom-right।
   - dx ও dy সাধারণত 0.0 থেকে 1.0-এর মধ্যে ব্যবহার হয়; বাইরের value-ও
     rectangle-এর বাইরে point নির্দেশ করতে পারে।
   - এটি top-left origin ব্যবহার করে; Alignment center origin ব্যবহার করে।

📌 গুরুত্বপূর্ণ:
   - FractionalOffset হলো Alignment-এর subclass; এটি এখনও supported।
   - নতুন code-এ center-origin coordinate model সহজ হলে Alignment ব্যবহার করা যায়;
     top-left-origin fraction দরকার হলে FractionalOffset ব্যবহার করা যায়।

================================================================================
🇧🇩 3. CONSTRUCTORS AND FACTORY CONSTRUCTORS
================================================================================

1. const FractionalOffset(double dx, double dy)
   - Top-left origin থেকে fractional coordinate দিয়ে offset তৈরি করে।

2. FractionalOffset.fromOffsetAndRect(Offset offset, Rect rect)
   - নির্দিষ্ট Rect-এর মধ্যে Offset-এর fractional position থেকে instance তৈরি করে।

3. FractionalOffset.fromOffsetAndSize(Offset offset, Size size)
   - নির্দিষ্ট Size-এর মধ্যে Offset-এর fractional position থেকে instance তৈরি করে।

📌 Common constants:
   - FractionalOffset.topLeft
   - FractionalOffset.topCenter
   - FractionalOffset.topRight
   - FractionalOffset.centerLeft
   - FractionalOffset.center
   - FractionalOffset.centerRight
   - FractionalOffset.bottomLeft
   - FractionalOffset.bottomCenter
   - FractionalOffset.bottomRight

================================================================================
🇧🇩 4. PROPERTIES
================================================================================

1. dx → double
   - Horizontal fraction from the left edge।

2. dy → double
   - Vertical fraction from the top edge।

3. hashCode → int
   - FractionalOffset value-এর hash code দেয়।

4. x → double
   - Inherited Alignment coordinate; center-origin representation।

5. y → double
   - Inherited Alignment coordinate; center-origin representation।

================================================================================
🇧🇩 5. METHODS
================================================================================

1. alongSize(Size other) → Offset
   - Size-এর মধ্যে fractional point-এর Offset নির্ধারণ করে।

2. alongOffset(Offset other) → Offset
   - দেওয়া Offset-এর বরাবর fractional offset নির্ধারণ করে।

3. withinRect(Rect rect) → Offset
   - Rect-এর মধ্যে fractional point ফেরত দেয়।

4. inscribe(Size size, Rect rect) → Rect
   - Rect-এর মধ্যে given Size-কে fractional position-এ বসায়।

5. resolve(TextDirection? direction) → Alignment
   - Physical coordinate-এ Alignment ফেরত দেয়; TextDirection-এর উপর নির্ভর করে না।

6. add(AlignmentGeometry other) → AlignmentGeometry
   - অন্য AlignmentGeometry-এর সঙ্গে যোগ করে।

7. toString() → String
   - FractionalOffset-এর string representation দেয়।

================================================================================
🇧🇩 6. OPERATORS AND STATIC METHOD
================================================================================

📌 Operators:
   - a + b: Alignment operator ব্যবহার করে; ফলাফল Alignment।
   - a - b: Alignment operator ব্যবহার করে; ফলাফল Alignment।
   - -a: coordinate-এর sign উল্টে দেয়।
   - a * factor / a / factor: coordinate scale বা divide করে।
   - a ~/ factor: Integer division করে।
   - a % factor: coordinate remainder হিসাব করে।
   - a == b: Value equality পরীক্ষা করে।

📌 Static method:

FractionalOffset.lerp(
  FractionalOffset? a,
  FractionalOffset? b,
  double t,
)
   - দুই FractionalOffset-এর মধ্যে linear interpolation করে।

================================================================================
🇧🇩 7. RELATED CLASSES AND WIDGETS
================================================================================

- AlignmentGeometry
- Alignment
- AlignmentDirectional
- FractionalOffset
- Align
- Center
- FittedBox
- Offset
- Size
- Rect
- TextDirection

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. FractionalOffset(0, 0) দিয়ে top-left position করো।
2. FractionalOffset(0.5, 0.5) দিয়ে center position করো।
3. FractionalOffset(1, 1) দিয়ে bottom-right position করো।
4. fromOffsetAndRect() ব্যবহার করো।
5. fromOffsetAndSize() ব্যবহার করো।
6. withinRect() ও inscribe() পরীক্ষা করো।
7. FractionalOffset এবং Alignment-এর coordinate origin তুলনা করো।
8. নতুন code-এ Alignment ব্যবহার করে একই layout তৈরি করো।

================================================================================
*/
