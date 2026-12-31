import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const BoxShadowPracticeApp());

class BoxShadowPracticeApp extends StatelessWidget {
  const BoxShadowPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('BoxShadow Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _card(
                'Single shadow',
                const [
                  BoxShadow(
                    color: Colors.black38,
                    blurRadius: 14,
                    offset: Offset(4, 6),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _card(
                'Layered shadows',
                const [
                  BoxShadow(
                    color: Colors.black54,
                    blurRadius: 2,
                    offset: Offset(1, 1),
                  ),
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 12,
                    offset: Offset(4, 8),
                  ),
                  BoxShadow(
                    color: Colors.teal,
                    blurRadius: 20,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _card(
                'Spread shadow',
                const [
                  BoxShadow(
                    color: Colors.teal,
                    blurRadius: 8,
                    spreadRadius: 4,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _card(
                'Inner blur',
                const [
                  BoxShadow(
                    color: Colors.teal,
                    blurRadius: 12,
                    spreadRadius: 2,
                    blurStyle: BlurStyle.inner,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card(String label, List<BoxShadow> shadows) {
    return Container(
      width: 220,
      height: 90,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: shadows,
      ),
      child: Center(child: Text(label)),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. BoxShadow হলো Shadow-এর subclass, তাই color, offset ও blurRadius inherited।
2. spreadRadius shadow-এর shape expand বা shrink করে।
3. blurStyle blur-এর ভিতর/বাইরের behavior নির্ধারণ করে।
4. BoxDecoration.boxShadow List<BoxShadow> গ্রহণ করে।
5. একাধিক BoxShadow list-এ layered shadow তৈরি করে।
6. Parent widget clipping করলে shadow-এর বাইরের অংশ clip হতে পারে।

================================================================================
🇧🇩 3. LEARNING TOPIC – BOXSHADOW
================================================================================

📌 BoxShadow কী?
   - Box বা shape-এর পেছনে shadow paint করার configuration class।
   - এটি Shadow extend করে এবং spreadRadius ও blurStyle যোগ করে।
   - BoxDecoration, ShapeDecoration ও অন্যান্য box/shape painting API-তে ব্যবহার হয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. color default opaque black।
   2. offset default Offset.zero।
   3. blurRadius default 0.0।
   4. spreadRadius default 0.0।
   5. blurStyle default BlurStyle.normal।
   6. Positive spreadRadius shadow shape expand করে।
   7. Negative spreadRadius shadow shape shrink করে।
   8. blurRadius Gaussian blur-এর standard deviation নির্ধারণ করে।
   9. blurStyle normal, solid, outer অথবা inner হতে পারে।
   10. BoxShadow list-এর order অনুযায়ী shadows paint/composite হয়।
   11. Shadow clip না করতে parent-এর clip behavior ও available paint bounds বিবেচনা করো।

📌 BlurStyle:
   - normal: Shape-এর ভিতর ও বাইরে blur।
   - solid: Solid shape-এর সঙ্গে বাইরের blur।
   - outer: Shape-এর ভিতরে কিছু আঁকে না; বাইরের blur।
   - inner: Shape-এর ভিতরে blur; বাইরে কিছু আঁকে না।

📌 শেখার লক্ষ্য:
   - Spread ও blur-এর পার্থক্য বোঝা।
   - BlurStyle values ব্যবহার করা।
   - Multiple shadow layer তৈরি করা।
   - Material elevation ও manual BoxShadow তুলনা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – BOXSHADOW
================================================================================

📌 Constructor:

const BoxShadow({
  Color color = const Color(0xFF000000),
  Offset offset = Offset.zero,
  double blurRadius = 0.0,
  double spreadRadius = 0.0,
  BlurStyle blurStyle = BlurStyle.normal,
})

1. color → Color
   - Default opaque black।
   - Shadow color ও alpha নির্ধারণ করে।

2. offset → Offset
   - Default Offset.zero।
   - Shadow-এর horizontal/vertical displacement।

3. blurRadius → double
   - Default 0.0।
   - Gaussian blur standard deviation; non-negative হতে হবে।

4. spreadRadius → double
   - Default 0.0।
   - Blur-এর আগে shadow shape কতটা expand/shrink হবে।

5. blurStyle → BlurStyle
   - Default BlurStyle.normal।
   - Blur-এর inside/outside behavior নির্ধারণ করে।

================================================================================
🇧🇩 4.1 BOXSHADOW – PROPERTIES
================================================================================

1. color → Color
   - Inherited shadow color।

2. offset → Offset
   - Inherited shadow displacement।

3. blurRadius → double
   - Inherited Gaussian blur radius।

4. blurSigma → double
   - blurRadius-এর sigma representation।

5. spreadRadius → double
   - Shadow shape expansion/shrink amount।

6. blurStyle → BlurStyle
   - Blur painting style।

================================================================================
🇧🇩 4.2 BOXSHADOW – METHODS AND STATIC METHODS
================================================================================

1. copyWith({
     Color? color,
     Offset? offset,
     double? blurRadius,
     double? spreadRadius,
     BlurStyle? blurStyle,
   }) → BoxShadow
   - Selected properties replace করে নতুন BoxShadow তৈরি করে।

2. scale(double factor) → BoxShadow
   - Offset, blurRadius ও spreadRadius scale করে।
   - Color ও blurStyle অপরিবর্তিত থাকে।

3. toPaint() → Paint
   - Shadow color ও blurStyle অনুযায়ী Paint তৈরি করে।
   - Spread radius ও offset আলাদাভাবে shape painting-এ apply হয়।

4. BoxShadow.lerp(BoxShadow? a, BoxShadow? b, double t) → BoxShadow?
   - দুইটি BoxShadow-এর মধ্যে interpolation করে।

5. BoxShadow.lerpList(
     List<BoxShadow>? a,
     List<BoxShadow>? b,
     double t,
   ) → List<BoxShadow>?
   - দুইটি BoxShadow list-এর মধ্যে interpolation করে।

================================================================================
🇧🇩 4.3 BLURSTYLE – ENUM VALUES
================================================================================

1. BlurStyle.normal
   - Shape-এর ভিতরে ও বাইরে blur।

2. BlurStyle.solid
   - Solid shape-এর সঙ্গে বাইরের blur।

3. BlurStyle.outer
   - Shape-এর বাইরে blur; ভিতরে shadow paint হয় না।

4. BlurStyle.inner
   - Shape-এর ভিতরে blur; বাইরে shadow paint হয় না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Shadow
   - Base class; color, offset ও blurRadius সরবরাহ করে।

2. BoxDecoration
   - boxShadow property-তে BoxShadow list গ্রহণ করে।

3. ShapeDecoration
   - Shape-এর shadow configure করে।

4. BlurStyle
   - Shadow blur behavior enum।

5. Material
   - elevation দিয়ে Material shadow তৈরি করে।

6. PhysicalModel
   - Physical shape/elevation-based shadow তৈরি করে।

7. ClipRRect
   - Rounded rectangle shape-এ child clip করে।

8. Offset
   - Shadow displacement vector।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Material-like soft shadow

const BoxShadow(
  color: Color(0x24000000),
  blurRadius: 8,
  offset: Offset(0, 2),
);

📌 B. Colored glow

const BoxShadow(
  color: Colors.teal,
  blurRadius: 20,
  spreadRadius: 2,
);

📌 C. Negative spread

const BoxShadow(
  color: Colors.black38,
  blurRadius: 12,
  spreadRadius: -4,
);

📌 D. Inner shadow

const BoxShadow(
  color: Colors.black26,
  blurRadius: 12,
  blurStyle: BlurStyle.inner,
);

📌 E. Multiple shadows

const [
  BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
  BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, 8)),
];

📌 F. Transparent shadow

BoxShadow(
  color: Colors.black.withValues(alpha: 0.14),
  blurRadius: 12,
  offset: const Offset(0, 6),
);

📌 G. Copy and update

final updated = const BoxShadow(
  color: Colors.black26,
  blurRadius: 8,
).copyWith(
  spreadRadius: 4,
);

📌 H. Animate shadow list
   - AnimatedContainer.decoration-এ BoxDecoration.boxShadow পরিবর্তন করে shadow transition দেখো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- BoxShadow
- Shadow
- BlurStyle
- BoxDecoration
- ShapeDecoration
- Material
- PhysicalModel
- ClipRRect
- Offset
- Paint

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a BoxShadow with default values.
2. Change blurRadius and offset.
3. Test spreadRadius with positive, zero and negative values.
4. Compare all four BlurStyle values.
5. Add multiple shadows to BoxDecoration.
6. Compare Material elevation with manual BoxShadow.
7. Use copyWith() to change spreadRadius.
8. Scale a BoxShadow using scale().
9. Interpolate two shadows using BoxShadow.lerp().
10. Animate a card shadow using AnimatedContainer.

================================================================================
*/
