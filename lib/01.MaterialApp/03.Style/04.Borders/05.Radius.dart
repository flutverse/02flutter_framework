import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const RadiusPracticeApp());

class RadiusPracticeApp extends StatelessWidget {
  const RadiusPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Radius Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 260,
                height: 100,
                decoration: const BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.all(
                    Radius.circular(24),
                  ),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Circular Radius',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(height: 24),
              Container(
                width: 260,
                height: 100,
                decoration: const BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.elliptical(36, 12),
                    bottomRight: Radius.elliptical(36, 12),
                  ),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Elliptical Radius',
                  style: TextStyle(color: Colors.white),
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

1. Radius একটি single corner-এর circular বা elliptical radius describe করে।
2. Radius.circular(24) হলে x ও y radius দুটোই 24।
3. Radius.elliptical(36, 12) হলে horizontal radius 36 এবং vertical radius 12।
4. BorderRadius.all() একই Radius চার corner-এ প্রয়োগ করে।
5. BorderRadius.only() নির্দিষ্ট corner-এ আলাদা Radius প্রয়োগ করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – RADIUS
================================================================================

📌 Radius কী?
   - Circular বা elliptical shape-এর একটি corner radius describe করে।
   - এটি Widget নয়; dart:ui-এর immutable value class।
   - BorderRadius, BorderRadiusDirectional, RRect ও অন্যান্য geometry API-তে ব্যবহৃত হয়।

📌 Circular vs Elliptical:
   - Circular: x == y।
   - Elliptical: x ও y আলাদা হতে পারে।
   - Radius.circular(value) একই x/y value তৈরি করে।
   - Radius.elliptical(x, y) আলাদা horizontal/vertical radius তৈরি করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. x horizontal axis-এর radius।
   2. y vertical axis-এর radius।
   3. Radius.zero উভয় axis-এ zero radius।
   4. Radius value নিজে corner/shape তৈরি করে না; BorderRadius বা RRect-এ ব্যবহার হয়।
   5. Negative values geometry calculation-এ সম্ভব হলেও সাধারণ rounded-corner UI-তে
      non-negative radius ব্যবহার করা উচিত।

📌 শেখার লক্ষ্য:
   - Circular ও elliptical radius তৈরি করা।
   - x/y properties পড়া।
   - Radius arithmetic ও interpolation ব্যবহার করা।
   - BorderRadius-এর সঙ্গে Radius-এর সম্পর্ক বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – RADIUS
================================================================================

📌 A. Radius.circular()

const Radius.circular(double radius)

   - Circular radius তৈরি করে।
   - x ও y উভয়ই radius value হয়।

📌 B. Radius.elliptical()

const Radius.elliptical(double x, double y)

   - Elliptical radius তৈরি করে।
   - x horizontal এবং y vertical radius।

================================================================================
🇧🇩 4.1 RADIUS – PROPERTIES AND CONSTANT
================================================================================

1. x → double
   - Horizontal axis radius।

2. y → double
   - Vertical axis radius।

3. Radius.zero → Radius
   - x ও y দুটোই zero এমন constant।

================================================================================
🇧🇩 4.2 RADIUS – METHODS
================================================================================

1. clamp({
     Radius? minimum,
     Radius? maximum,
   }) → Radius
   - Current radius-এর x/y values নির্দিষ্ট minimum/maximum-এর মধ্যে clamp করে।

2. clampValues({
     double? minimumX,
     double? minimumY,
     double? maximumX,
     double? maximumY,
   }) → Radius
   - x ও y আলাদাভাবে numeric bounds-এর মধ্যে clamp করে।

3. Radius.lerp(Radius? a, Radius? b, double t) → Radius?
   - দুইটি Radius-এর মধ্যে linear interpolation করে।

4. toString() → String
   - Radius-এর readable string representation।

================================================================================
🇧🇩 4.3 RADIUS – OPERATORS
================================================================================

1. operator +(Radius other) → Radius
   - দুইটি radius-এর x/y values যোগ করে।

2. operator -(Radius other) → Radius
   - দুইটি radius-এর x/y values বিয়োগ করে।

3. operator *(double operand) → Radius
   - x/y values scale করে।

4. operator /(double operand) → Radius
   - x/y values divide করে।

5. operator %(double operand) → Radius
   - x/y values-এর remainder বের করে।

6. operator unary-() → Radius
   - x ও y-এর sign reverse করে।

7. operator ==(Object other) → bool
   - দুইটি Radius equal কি না পরীক্ষা করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. BorderRadius
   - Rectangle-এর চারটি physical corner-এর radius একত্রে রাখে।

2. BorderRadiusDirectional
   - Rectangle-এর logical start/end corner radius configure করে।

3. BorderRadiusGeometry
   - Direction-aware ও physical radius-এর abstract base class।

4. RRect
   - Rounded rectangle geometry।

5. RSuperellipse
   - Rounded superellipse geometry।

6. BoxDecoration
   - BorderRadiusGeometry দিয়ে box corner configure করে।

7. ClipRRect
   - Child-কে rounded rectangle shape-এ clip করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Circular radius

const Radius.circular(20);

📌 B. Elliptical radius

const Radius.elliptical(30, 12);

📌 C. Read radius values

const radius = Radius.elliptical(30, 12);
final horizontal = radius.x;
final vertical = radius.y;

📌 D. Clamp radius

final safeRadius = const Radius.elliptical(40, 20).clamp(
  minimum: Radius.zero,
  maximum: const Radius.circular(24),
);

📌 E. Clamp x and y separately

final clamped = const Radius.elliptical(40, 20).clampValues(
  maximumX: 30,
  maximumY: 16,
);

📌 F. Scale radius

final scaled = const Radius.elliptical(30, 12) * 0.5;

📌 G. Interpolate radius

final middle = Radius.lerp(
  Radius.zero,
  const Radius.circular(24),
  0.5,
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Radius
- BorderRadius
- BorderRadiusDirectional
- BorderRadiusGeometry
- RRect
- RSuperellipse
- BoxDecoration
- ClipRRect
- ClipRSuperellipse

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a circular radius using Radius.circular().
2. Create an elliptical radius using Radius.elliptical().
3. Read x and y values.
4. Compare Radius.zero with Radius.circular(0).
5. Use clamp() and clampValues().
6. Scale a radius using the multiplication operator.
7. Use Radius.lerp() to animate a corner.
8. Apply circular and elliptical Radius values to BorderRadius.
9. Compare BorderRadius and BorderRadiusDirectional.
10. Build a card with different elliptical corner radii.

================================================================================
*/
