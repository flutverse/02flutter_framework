import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const EdgeInsetsPracticeApp());

class EdgeInsetsPracticeApp extends StatelessWidget {
  const EdgeInsetsPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('EdgeInsets Practice')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
            child: Container(
              color: Colors.teal.shade100,
              child: const Text('EdgeInsets'),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CLASS OVERVIEW – EDGEINSETS
================================================================================

📌 EdgeInsets কী?
   - EdgeInsets হলো চার পাশের inset/spacing value ধারণ করার immutable class।
   - এটি left, top, right ও bottom—এই physical edge ব্যবহার করে।
   - এটি Widget নয়; Padding, Container.margin, Container.padding এবং অন্যান্য
     EdgeInsetsGeometry parameter-এ value হিসেবে ব্যবহার হয়।

📌 Inheritance:
   Object → EdgeInsetsGeometry → EdgeInsets

📌 Direction:
   - EdgeInsets-এর left/right TextDirection অনুযায়ী বদলায় না।
   - RTL/LTR উভয় layout-এ start/end অনুযায়ী spacing চাইলে EdgeInsetsDirectional
     ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - EdgeInsets-এর constructor ও properties ব্যবহার করা।
   - Physical এবং directional inset-এর পার্থক্য বোঝা।
   - EdgeInsetsGeometry-এর সঙ্গে সম্পর্ক বোঝা।

================================================================================
🇧🇩 3. CONSTRUCTORS
================================================================================

1. const EdgeInsets.all(double value)
   - চার পাশে একই inset তৈরি করে।

2. const EdgeInsets.fromLTRB(
     double left,
     double top,
     double right,
     double bottom,
   )
   - চারটি physical side-এর value আলাদাভাবে নির্ধারণ করে।

3. const EdgeInsets.only({
     double left = 0.0,
     double top = 0.0,
     double right = 0.0,
     double bottom = 0.0,
   })
   - নির্দিষ্ট side-এর inset তৈরি করে।

4. const EdgeInsets.symmetric({
     double vertical = 0.0,
     double horizontal = 0.0,
   })
   - Top/bottom এবং left/right pair-এর জন্য সমান inset তৈরি করে।

5. EdgeInsets.fromViewPadding(
     ViewPadding padding,
     double devicePixelRatio,
   )
   - ViewPadding ও device pixel ratio থেকে logical EdgeInsets তৈরি করে।

📌 Legacy constructor:
   - EdgeInsets.fromWindowPadding(...) deprecated; নতুন code-এ
     EdgeInsets.fromViewPadding(...) ব্যবহার করো।

================================================================================
🇧🇩 4. PROPERTIES
================================================================================

1. left → double
   - Left edge-এর inset।

2. top → double
   - Top edge-এর inset।

3. right → double
   - Right edge-এর inset।

4. bottom → double
   - Bottom edge-এর inset।

5. horizontal → double
   - left + right।

6. vertical → double
   - top + bottom।

7. isNonNegative → bool
   - সব inset non-negative কি না।

8. collapsedSize → Size
   - Empty interior সহ inset-এর মোট occupied Size।

9. flipped → EdgeInsets
   - Left/right এবং top/bottom value swap করে।

10. topLeft → Offset
    - Top-left corner-এর inset vector।

11. topRight → Offset
    - Top-right corner-এর inset vector।

12. bottomLeft → Offset
    - Bottom-left corner-এর inset vector।

13. bottomRight → Offset
    - Bottom-right corner-এর inset vector।

================================================================================
🇧🇩 5. METHODS
================================================================================

1. copyWith({
     double? left,
     double? top,
     double? right,
     double? bottom,
   }) → EdgeInsets
   - নির্দিষ্ট value পরিবর্তন করে নতুন EdgeInsets তৈরি করে।

2. resolve(TextDirection? direction) → EdgeInsets
   - EdgeInsets physical inset হওয়ায় একই instance ফেরত দেয়।

3. along(Axis axis) → double
   - নির্দিষ্ট axis বরাবর total inset ফেরত দেয়।

4. add(EdgeInsetsGeometry other) → EdgeInsetsGeometry
   - অন্য EdgeInsetsGeometry-এর সঙ্গে inset যোগ করে।

5. subtract(EdgeInsetsGeometry other) → EdgeInsetsGeometry
   - অন্য EdgeInsetsGeometry-এর inset বিয়োগ করে।

6. clamp(EdgeInsetsGeometry min, EdgeInsetsGeometry max)
   - প্রতিটি inset-কে min/max range-এর মধ্যে সীমাবদ্ধ করে।

7. inflateSize(Size size) → Size
   - Inset যোগ করে size বড় করে।

8. deflateSize(Size size) → Size
   - Inset বাদ দিয়ে size ছোট করে।

9. inflateRect(Rect rect) → Rect
   - Rect-এর চার পাশ বাইরে প্রসারিত করে।

10. deflateRect(Rect rect) → Rect
    - Rect-এর চার পাশ ভেতরে সংকুচিত করে।

11. inflateRRect(RRect rect) → RRect
    - Rounded rectangle-এর bounds ও corner radius প্রসারিত করে।

12. deflateRRect(RRect rect) → RRect
    - Rounded rectangle-এর bounds ও corner radius সংকুচিত করে।

13. toString() → String
    - EdgeInsets-এর string representation দেয়।

================================================================================
🇧🇩 6. OPERATORS, STATIC METHOD AND CONSTANT
================================================================================

📌 Operators:

1. a + b
   - দুই EdgeInsets-এর inset যোগ করে।

2. a - b
   - দুই EdgeInsets-এর inset বিয়োগ করে।

3. -a
   - প্রতিটি inset-এর sign উল্টে দেয়।

4. a * factor
   - প্রতিটি inset-কে factor দিয়ে গুণ করে।

5. a / factor
   - প্রতিটি inset-কে factor দিয়ে ভাগ করে।

6. a ~/ factor
   - Integer division করে।

7. a % factor
   - প্রতিটি inset-এর remainder হিসাব করে।

8. a == b
   - Value equality পরীক্ষা করে।

📌 Static method:

EdgeInsets.lerp(EdgeInsets? a, EdgeInsets? b, double t)
   - দুই EdgeInsets-এর মধ্যে linear interpolation করে।

📌 Constant:

EdgeInsets.zero
   - চার পাশে zero inset।

================================================================================
🇧🇩 7. RELATED CLASSES AND WIDGETS
================================================================================

- EdgeInsetsGeometry
- EdgeInsetsDirectional
- Padding
- Container
- SliverPadding
- ViewPadding
- Size
- Offset
- Rect
- RRect
- TextDirection
- Axis

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. EdgeInsets.all() দিয়ে চার পাশে সমান inset তৈরি করো।
2. EdgeInsets.fromLTRB() দিয়ে চারটি side আলাদা করো।
3. EdgeInsets.only() ও EdgeInsets.symmetric() তুলনা করো।
4. EdgeInsets.zero ব্যবহার করো।
5. copyWith() দিয়ে একটি side পরিবর্তন করো।
6. horizontal ও vertical property-এর value হিসাব করো।
7. EdgeInsets.lerp() দিয়ে দুটি inset-এর মাঝের value বের করো।
8. EdgeInsets ও EdgeInsetsDirectional-এর RTL/LTR behavior তুলনা করো।
9. Padding এবং Container.margin-এ একই EdgeInsets ব্যবহার করে ফলাফল তুলনা করো।

================================================================================
*/
