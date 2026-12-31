import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const EdgeInsetsDirectionalPracticeApp());

class EdgeInsetsDirectionalPracticeApp extends StatelessWidget {
  const EdgeInsetsDirectionalPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('EdgeInsetsDirectional Practice')),
        body: Center(
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(24, 12, 8, 12),
              child: Container(
                color: Colors.teal.shade100,
                child: const Text('Directional padding'),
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
🇧🇩 2. CLASS OVERVIEW – EDGEINSETSDIRECTIONAL
================================================================================

📌 EdgeInsetsDirectional কী?
   - EdgeInsetsDirectional হলো চার পাশের inset/spacing value ধারণ করার immutable
     class, যার horizontal sides writing direction অনুযায়ী resolve হয়।
   - এটি start, top, end ও bottom ব্যবহার করে।
   - LTR-এ start = left এবং end = right।
   - RTL-এ start = right এবং end = left।

📌 Inheritance:
   Object → EdgeInsetsGeometry → EdgeInsetsDirectional

📌 EdgeInsets-এর সঙ্গে পার্থক্য:
   - EdgeInsets physical left/right ব্যবহার করে।
   - EdgeInsetsDirectional logical start/end ব্যবহার করে।
   - RTL/LTR উভয় layout support করতে directional padding/margin-এ
     EdgeInsetsDirectional বেশি উপযোগী।

================================================================================
🇧🇩 3. CONSTRUCTORS
================================================================================

1. const EdgeInsetsDirectional.all(double value)
   - চার পাশে একই inset তৈরি করে।

2. const EdgeInsetsDirectional.fromSTEB(
     double start,
     double top,
     double end,
     double bottom,
   )
   - Start, top, end ও bottom-এর value আলাদাভাবে নির্ধারণ করে।

3. const EdgeInsetsDirectional.only({
     double start = 0.0,
     double top = 0.0,
     double end = 0.0,
     double bottom = 0.0,
   })
   - নির্দিষ্ট side-এর inset তৈরি করে।

4. const EdgeInsetsDirectional.symmetric({
     double horizontal = 0.0,
     double vertical = 0.0,
   })
   - Horizontal ও vertical pair-এর জন্য সমান inset তৈরি করে।

================================================================================
🇧🇩 4. PROPERTIES
================================================================================

1. start → double
   - Text direction অনুযায়ী reading start side-এর inset।

2. top → double
   - Top edge-এর inset।

3. end → double
   - Text direction অনুযায়ী reading end side-এর inset।

4. bottom → double
   - Bottom edge-এর inset।

5. horizontal → double
   - start + end।

6. vertical → double
   - top + bottom।

7. isNonNegative → bool
   - সব inset non-negative কি না।

8. collapsedSize → Size
   - Empty interior সহ inset-এর মোট occupied Size।

9. flipped → EdgeInsetsDirectional
   - start/end এবং top/bottom value swap করে।

================================================================================
🇧🇩 5. METHODS
================================================================================

1. copyWith({
     double? start,
     double? top,
     double? end,
     double? bottom,
   }) → EdgeInsetsDirectional
   - নির্দিষ্ট value পরিবর্তন করে নতুন instance তৈরি করে।

2. resolve(TextDirection? direction) → EdgeInsets
   - Direction অনুযায়ী start/end-কে physical left/right-এ convert করে।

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

9. toString() → String
   - String representation দেয়।

================================================================================
🇧🇩 6. OPERATORS, STATIC METHOD AND CONSTANT
================================================================================

📌 Operators:
   - a + b: দুই EdgeInsetsDirectional যোগ করে।
   - a - b: দুই EdgeInsetsDirectional বিয়োগ করে।
   - -a: প্রতিটি inset-এর sign উল্টে দেয়।
   - a * factor: প্রতিটি inset-কে factor দিয়ে গুণ করে।
   - a / factor: প্রতিটি inset-কে factor দিয়ে ভাগ করে।
   - a ~/ factor: Integer division করে।
   - a % factor: প্রতিটি inset-এর remainder হিসাব করে।
   - a == b: Value equality পরীক্ষা করে।

📌 Static method:

EdgeInsetsDirectional.lerp(
  EdgeInsetsDirectional? a,
  EdgeInsetsDirectional? b,
  double t,
)

   - দুই EdgeInsetsDirectional-এর মধ্যে linear interpolation করে।

📌 Constant:

EdgeInsetsDirectional.zero
   - চার পাশে zero inset।

================================================================================
🇧🇩 7. RELATED CLASSES AND WIDGETS
================================================================================

- EdgeInsetsGeometry
- EdgeInsets
- Directionality
- TextDirection
- Padding
- Container
- EdgeInsetsDirectional
- AlignmentDirectional
- BorderRadiusDirectional

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. EdgeInsetsDirectional.all() দিয়ে চার পাশে সমান inset তৈরি করো।
2. fromSTEB() দিয়ে start, top, end ও bottom আলাদা করো।
3. only() ও symmetric() ব্যবহার করো।
4. Directionality.ltr-এর মধ্যে directional padding পরীক্ষা করো।
5. Directionality.rtl-এর মধ্যে একই padding পরীক্ষা করো।
6. resolve() দিয়ে EdgeInsetsDirectional-কে EdgeInsets-এ convert করো।
7. copyWith() ও lerp() ব্যবহার করো।
8. EdgeInsets এবং EdgeInsetsDirectional তুলনা করো।

================================================================================
*/
