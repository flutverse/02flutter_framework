import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const EdgeInsetsGeometryPracticeApp());

class EdgeInsetsGeometryPracticeApp extends StatelessWidget {
  const EdgeInsetsGeometryPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    const EdgeInsetsGeometry ltrInsets = EdgeInsets.fromLTRB(24, 12, 8, 12);
    const EdgeInsetsGeometry directionalInsets =
        EdgeInsetsDirectional.fromSTEB(24, 12, 8, 12);

    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('EdgeInsetsGeometry Practice')),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: ltrInsets,
              child: const Text('Physical EdgeInsets'),
            ),
            Directionality(
              textDirection: TextDirection.rtl,
              child: Padding(
                padding: directionalInsets,
                child: const Text('Directional EdgeInsets'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CLASS OVERVIEW – EDGEINSETSGEOMETRY
================================================================================

📌 EdgeInsetsGeometry কী?
   - EdgeInsetsGeometry হলো inset/spacing value-এর abstract base class।
   - EdgeInsets এবং EdgeInsetsDirectional—দুইটি এর প্রধান concrete subtype।
   - Padding, Container.margin, Container.padding-এর মতো API এই type গ্রহণ করে।

📌 Inheritance:
   Object → EdgeInsetsGeometry
                   ├── EdgeInsets
                   └── EdgeInsetsDirectional

📌 মূল ধারণা:
   - EdgeInsets physical left/right ব্যবহার করে।
   - EdgeInsetsDirectional logical start/end ব্যবহার করে।
   - resolve(TextDirection) দিয়ে generic geometry-কে concrete EdgeInsets-এ
     convert করা যায়।

================================================================================
🇧🇩 3. CONSTRUCTORS AND FACTORY CONSTRUCTORS
================================================================================

1. const EdgeInsetsGeometry()
   - Abstract const constructor; subclass ও factory constructor-এর জন্য base।

2. EdgeInsetsGeometry.all(double value)
   - চার পাশে একই inset তৈরি করে।

3. EdgeInsetsGeometry.directional({
     double start = 0.0,
     double top = 0.0,
     double end = 0.0,
     double bottom = 0.0,
   })
   - Direction-aware inset তৈরি করে।

4. EdgeInsetsGeometry.fromLTRB(
     double left,
     double top,
     double right,
     double bottom,
   )
   - Physical edge inset তৈরি করে।

5. EdgeInsetsGeometry.fromSTEB(
     double start,
     double top,
     double end,
     double bottom,
   )
   - Direction-aware inset তৈরি করে।

6. EdgeInsetsGeometry.fromViewPadding(
     ViewPadding padding,
     double devicePixelRatio,
   )
   - ViewPadding থেকে logical inset তৈরি করে।

7. EdgeInsetsGeometry.only({
     double left = 0.0,
     double right = 0.0,
     double top = 0.0,
     double bottom = 0.0,
   })
   - Physical left, right, top ও bottom inset তৈরি করে।
   - এটি EdgeInsets ফেরত দেয়; start/end-এর জন্য directional() ব্যবহার করো।

8. EdgeInsetsGeometry.symmetric({
     double vertical = 0.0,
     double horizontal = 0.0,
   })
   - Symmetric inset তৈরি করে।

📌 Factory constructor concrete EdgeInsets বা EdgeInsetsDirectional ফেরত দিতে পারে।

================================================================================
🇧🇩 4. PROPERTIES
================================================================================

1. horizontal → double
   - Left + right অথবা start + end total।

2. vertical → double
   - Top + bottom total।

3. collapsedSize → Size
   - Empty interior সহ inset-এর মোট occupied Size।

4. flipped → EdgeInsetsGeometry
   - Horizontal এবং vertical edge pair swap করে।

5. isNonNegative → bool
   - সব inset non-negative কি না।

================================================================================
🇧🇩 5. METHODS
================================================================================

1. add(EdgeInsetsGeometry other) → EdgeInsetsGeometry
   - অন্য inset geometry-এর সঙ্গে value যোগ করে।

2. subtract(EdgeInsetsGeometry other) → EdgeInsetsGeometry
   - অন্য inset geometry-এর value বিয়োগ করে।

3. along(Axis axis) → double
   - নির্দিষ্ট axis বরাবর total inset ফেরত দেয়।

4. clamp(EdgeInsetsGeometry min, EdgeInsetsGeometry max)
   - প্রতিটি inset-কে min/max range-এর মধ্যে সীমাবদ্ধ করে।

5. deflateSize(Size size) → Size
   - Inset বাদ দিয়ে size ছোট করে।

6. inflateSize(Size size) → Size
   - Inset যোগ করে size বড় করে।

7. resolve(TextDirection? direction) → EdgeInsets
   - Direction অনুযায়ী logical start/end-কে physical left/right-এ resolve করে।

8. toString() → String
   - Geometry-এর string representation দেয়।

================================================================================
🇧🇩 6. OPERATORS, STATIC METHOD AND CONSTANTS
================================================================================

📌 Operators:
   - a * factor: প্রতিটি inset-কে factor দিয়ে গুণ করে।
   - a / factor: প্রতিটি inset-কে factor দিয়ে ভাগ করে।
   - a ~/ factor: Integer division করে।
   - a % factor: প্রতিটি inset-এর remainder হিসাব করে।
   - -a: প্রতিটি inset-এর sign উল্টে দেয়।
   - a == b: Value equality পরীক্ষা করে।

📌 Static method:

EdgeInsetsGeometry.lerp(
  EdgeInsetsGeometry? a,
  EdgeInsetsGeometry? b,
  double t,
)

   - দুই geometry-এর মধ্যে linear interpolation করে।

📌 Constants:
   - EdgeInsetsGeometry.zero: সব inset zero।
   - EdgeInsetsGeometry.infinity: সব inset infinite।

================================================================================
🇧🇩 7. RELATED CLASSES AND WIDGETS
================================================================================

- EdgeInsets
- EdgeInsetsDirectional
- EdgeInsetsGeometry
- Padding
- Container
- SliverPadding
- TextDirection
- ViewPadding
- Axis
- Size

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. EdgeInsetsGeometry type variable-এ EdgeInsets assign করো।
2. একই variable-এ EdgeInsetsDirectional assign করো।
3. EdgeInsetsGeometry.all() ও directional() ব্যবহার করো।
4. resolve() দিয়ে LTR ও RTL direction-এ inset resolve করো।
5. add() ও subtract() দিয়ে geometry combine করো।
6. lerp() দিয়ে দুই inset-এর মাঝের value তৈরি করো।
7. horizontal ও vertical properties-এর value হিসাব করো।
8. Padding-এ দুই subtype ব্যবহার করে ফলাফল তুলনা করো।

================================================================================
*/
