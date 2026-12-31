import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const BorderRadiusPracticeApp());

class BorderRadiusPracticeApp extends StatelessWidget {
  const BorderRadiusPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('BorderRadius Practice')),
        body: Center(
          child: Container(
            width: 260,
            height: 160,
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              border: Border.all(color: Colors.teal, width: 3),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(32),
                topRight: Radius.circular(8),
                bottomLeft: Radius.circular(8),
                bottomRight: Radius.circular(32),
              ),
            ),
            child: const Center(child: Text('BorderRadius')),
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

1. BorderRadius হলো চারটি visual corner-এর Radius configuration।
2. BorderRadius.only() প্রতিটি corner-এর radius আলাদাভাবে নির্ধারণ করে।
3. Radius.circular(32) circular corner radius তৈরি করে।
4. BoxDecoration.borderRadius rectangular box-এর corner round করে।
5. BorderRadius visual left/right corner ব্যবহার করে; TextDirection অনুযায়ী নিজে বদলায় না।

================================================================================
🇧🇩 3. LEARNING TOPIC – BORDERRADIUS
================================================================================

📌 BorderRadius কী?
   - Rectangle-এর topLeft, topRight, bottomLeft ও bottomRight corner-এর radius নির্ধারণ করে।
   - এটি Widget নয়; BorderRadiusGeometry-এর concrete implementation।
   - BoxDecoration, ClipRRect, ShapeBorder ও অন্যান্য painting/layout API-তে ব্যবহৃত হয়।

📌 Radius বনাম BorderRadius:
   - Radius: একটি corner-এর horizontal/vertical radius describe করে।
   - BorderRadius: চারটি corner-এর Radius একসঙ্গে রাখে।
   - BorderRadius.circular(double) চার corner-এ একই circular radius দেয়।
   - BorderRadius.only() প্রতিটি corner আলাদাভাবে configure করে।

📌 Important:
   1. BorderRadius-এর corner properties-এর type Radius, double নয়।
   2. Radius.circular(x) circular radius তৈরি করে।
   3. Radius.elliptical(x, y) elliptical radius তৈরি করে।
   4. BorderRadius visual left/right corners ব্যবহার করে; RTL-এ পরিবর্তন হয় না।
   5. Direction-aware corners দরকার হলে BorderRadiusDirectional ব্যবহার করো।
   6. BorderRadius শুধু shape describe করে; child automatically clip করে না।
   7. ClipRRect/ClipPath ব্যবহার করে child clipping করতে হয়।

📌 শেখার লক্ষ্য:
   - Uniform ও per-corner radius তৈরি করা।
   - Circular ও elliptical Radius ব্যবহার করা।
   - BorderRadius ও BorderRadiusDirectional-এর পার্থক্য বোঝা।
   - RRect তৈরি ও interpolation করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – BORDERRADIUS
================================================================================

📌 A. BorderRadius.all()

const BorderRadius.all(Radius radius)

   - চারটি corner-এ একই Radius প্রয়োগ করে।

📌 B. BorderRadius.circular()

BorderRadius.circular(double radius)

   - চারটি corner-এ একই circular radius প্রয়োগ করে।
   - const BorderRadius.all(Radius.circular(value)) বিকল্প।

📌 C. BorderRadius.only()

const BorderRadius.only({
  Radius topLeft = Radius.zero,
  Radius topRight = Radius.zero,
  Radius bottomLeft = Radius.zero,
  Radius bottomRight = Radius.zero,
})

   - নির্দিষ্ট corner-এর radius configure করে।
   - অন্য corner-এর default Radius.zero।

📌 D. BorderRadius.horizontal()

const BorderRadius.horizontal({
  Radius left = Radius.zero,
  Radius right = Radius.zero,
})

   - left value topLeft ও bottomLeft-এ প্রয়োগ করে।
   - right value topRight ও bottomRight-এ প্রয়োগ করে।

📌 E. BorderRadius.vertical()

const BorderRadius.vertical({
  Radius top = Radius.zero,
  Radius bottom = Radius.zero,
})

   - top value topLeft ও topRight-এ প্রয়োগ করে।
   - bottom value bottomLeft ও bottomRight-এ প্রয়োগ করে।

================================================================================
🇧🇩 4.1 BORDERRADIUS – PROPERTIES
================================================================================

1. topLeft → Radius
   - Top-left corner radius।

2. topRight → Radius
   - Top-right corner radius।

3. bottomLeft → Radius
   - Bottom-left corner radius।

4. bottomRight → Radius
   - Bottom-right corner radius।

📌 Static constant:
   - BorderRadius.zero → BorderRadius
   - সব corner-এর radius zero।

================================================================================
🇧🇩 4.2 BORDERRADIUS – METHODS AND OPERATORS
================================================================================

1. copyWith({
     Radius? topLeft,
     Radius? topRight,
     Radius? bottomLeft,
     Radius? bottomRight,
   }) → BorderRadius
   - নির্দিষ্ট corner replace করে নতুন BorderRadius তৈরি করে।

2. resolve(TextDirection? direction) → BorderRadius
   - Direction-dependent BorderRadiusGeometry-কে physical corner-এ resolve করে।
   - BorderRadius নিজে direction-dependent নয়।

3. toRRect(Rect rect) → RRect
   - নির্দিষ্ট Rect-এর জন্য rounded rectangle তৈরি করে।

4. toRSuperellipse(Rect rect) → RSuperellipse
   - নির্দিষ্ট Rect-এর জন্য rounded superellipse তৈরি করে।

5. add(BorderRadiusGeometry other) → BorderRadiusGeometry
   - অন্য radius geometry-এর সঙ্গে যোগ করে।

6. subtract(BorderRadiusGeometry other) → BorderRadiusGeometry
   - অন্য radius geometry বিয়োগ করে।

7. BorderRadius.lerp(BorderRadius? a, BorderRadius? b, double t) → BorderRadius?
   - দুইটি BorderRadius-এর মধ্যে interpolation করে।

8. operator *(double other) → BorderRadius
   - সব corner radius scale করে।

9. operator +(BorderRadius other) → BorderRadius
   - দুইটি BorderRadius যোগ করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Radius
   - একটি corner-এর circular/elliptical radius describe করে।

2. BorderRadiusGeometry
   - BorderRadius ও BorderRadiusDirectional-এর abstract base class।

3. BorderRadiusDirectional
   - TextDirection-aware start/end corners configure করে।

4. RRect
   - Rounded rectangle geometry।

5. RSuperellipse
   - Rounded superellipse geometry।

6. BoxDecoration
   - borderRadius property-তে BorderRadiusGeometry ব্যবহার করে।

7. ClipRRect
   - Child-কে rounded rectangle shape-এ clip করে।

8. ShapeBorder
   - Shape outline ও corner geometry configure করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Same radius for all corners

const BorderRadius.all(Radius.circular(20));

📌 B. Circular shortcut

BorderRadius.circular(20);

📌 C. Different corner radii

const BorderRadius.only(
  topLeft: Radius.circular(24),
  topRight: Radius.circular(8),
  bottomLeft: Radius.circular(8),
  bottomRight: Radius.circular(24),
);

📌 D. Elliptical corner

const BorderRadius.only(
  topLeft: Radius.elliptical(30, 12),
);

📌 E. Horizontal symmetry

const BorderRadius.horizontal(
  left: Radius.circular(20),
  right: Radius.circular(4),
);

📌 F. Vertical symmetry

const BorderRadius.vertical(
  top: Radius.circular(20),
  bottom: Radius.circular(4),
);

📌 G. Copy and modify

final updated = const BorderRadius.all(
  Radius.circular(12),
).copyWith(
  topLeft: const Radius.circular(28),
);

📌 H. Convert to RRect

final RRect roundedRect = BorderRadius.circular(20).toRRect(
  const Rect.fromLTWH(0, 0, 200, 100),
);

📌 I. Animate radius

final radius = BorderRadius.lerp(
  BorderRadius.zero,
  BorderRadius.circular(24),
  0.5,
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- BorderRadius
- BorderRadiusGeometry
- BorderRadiusDirectional
- Radius
- RRect
- RSuperellipse
- BoxDecoration
- ClipRRect
- ClipPath
- ShapeBorder
- RoundedRectangleBorder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create the same radius for all four corners.
2. Use BorderRadius.only() to make each corner different.
3. Compare Radius.circular() and Radius.elliptical().
4. Create horizontal and vertical symmetric radius.
5. Use copyWith() to change one corner.
6. Convert BorderRadius to RRect.
7. Compare BorderRadius and BorderRadiusDirectional in RTL layout.
8. Animate between zero and circular radius.
9. Clip a child using ClipRRect.
10. Apply BorderRadius to BoxDecoration and RoundedRectangleBorder.

================================================================================
*/
