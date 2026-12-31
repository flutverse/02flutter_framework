import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const DecorationPracticeApp());

class DecorationPracticeApp extends StatelessWidget {
  const DecorationPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Decoration Practice')),
        body: Center(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.teal.shade100,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(2, 4),
                ),
              ],
            ),
            position: DecorationPosition.background,
            child: const Padding(
              padding: EdgeInsets.all(32),
              child: Text('Decoration'),
            ),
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

1. DecoratedBox widget একটি Decoration object ব্যবহার করে box-এর decoration paint করে।
2. BoxDecoration হলো Decoration-এর concrete implementation।
3. color background fill করে।
4. borderRadius box-এর corner round করে।
5. boxShadow box-এর পেছনে shadow paint করে।
6. position: DecorationPosition.background হলে decoration child-এর পেছনে paint হয়।
7. Padding child content-কে decoration edge থেকে দূরে রাখে।

================================================================================
🇧🇩 3. LEARNING TOPIC – DECORATION
================================================================================

📌 Decoration কী?
   - Decoration হলো একটি abstract class, যা rectangular box-এর appearance describe করে।
   - এটি নিজে Widget নয়; DecoratedBox, Container বা অন্য painting/layout API-এর মাধ্যমে
     ব্যবহার হয়।
   - BoxDecoration, ShapeDecoration, FlutterLogoDecoration ও UnderlineTabIndicator
     Decoration-এর concrete implementation।

📌 Decoration-এর কাজ:
   1. Box-এর visual appearance বর্ণনা করা।
   2. BoxPainter তৈরি করে decoration paint করানো।
   3. প্রয়োজন হলে content-এর জন্য padding/insets জানানো।
   4. Hit testing ও clipping-এর জন্য shape-related information সরবরাহ করা।
   5. দুইটি decoration-এর মধ্যে interpolation support করা।

📌 Important distinction:
   - Decoration: Abstract configuration class।
   - BoxDecoration: Rectangular/circular box paint করার concrete class।
   - DecoratedBox: Decoration render করার widget।
   - BoxPainter: Decoration-এর actual painting করে।

📌 শেখার লক্ষ্য:
   - Decoration ও DecoratedBox-এর পার্থক্য বোঝা।
   - BoxDecoration-কে Decoration হিসেবে ব্যবহার করা।
   - BoxPainter-এর দায়িত্ব বোঝা।
   - Decoration-এর hit-test, clip ও interpolation API শনাক্ত করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – DECORATION
================================================================================

📌 Abstract constructor:

const Decoration()

   - Abstract const constructor।
   - Custom Decoration subclass-কে const constructor দিতে সক্ষম করে।

📌 Properties:

1. isComplex → bool
   - Decoration painting cache করলে performance benefit হবে কি না জানায়।
   - Default false।

2. padding → EdgeInsetsGeometry
   - Decoration edge ও child content-এর মাঝে inset নির্ধারণ করে।
   - Default EdgeInsets.zero।

📌 Methods:

3. createBoxPainter([VoidCallback? onChanged]) → BoxPainter
   - Decoration paint করার জন্য BoxPainter তৈরি করে।
   - Decoration subclass-কে implement করতে হয়।
   - Asynchronous resource load হলে onChanged callback invoke হতে পারে।

4. debugAssertIsValid() → bool
   - Debug mode-এ decoration configuration valid কি না পরীক্ষা করে।

5. getClipPath(Rect rect, TextDirection textDirection) → Path
   - Decoration-এর outer edge-এর clipping path ফেরত দেয়।
   - Default implementation UnsupportedError throw করে; clipping support করা subclass
     এটি override করে।

6. hitTest(
     Size size,
     Offset position, {
       TextDirection? textDirection,
     }
   ) → bool
   - Decoration-এর bounds-এর মধ্যে নির্দিষ্ট point hit করেছে কি না পরীক্ষা করে।
   - Default implementation true ফেরত দেয়।

7. lerpFrom(Decoration? a, double t) → Decoration?
   - অন্য Decoration থেকে current decoration-এ interpolation করে।

8. lerpTo(Decoration? b, double t) → Decoration?
   - Current decoration থেকে অন্য Decoration-এ interpolation করে।

9. scale(double factor) → Decoration?
   - Decoration-এর dimension/visual values scale করে।
   - Subclass অনুযায়ী support নির্ভর করে।

10. Decoration.lerp(Decoration? a, Decoration? b, double t) → Decoration?
    - দুইটি Decoration-এর মধ্যে interpolation করে।

================================================================================
🇧🇩 4.1 DECORATEDBOX – WIDGET API
================================================================================

DecoratedBox({
  Key? key,
  required Decoration decoration,
  DecorationPosition position = DecorationPosition.background,
  Widget? child,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. decoration → Decoration
   - Required।
   - Paint করার decoration; যেমন BoxDecoration বা ShapeDecoration।

3. position → DecorationPosition
   - Default DecorationPosition.background।
   - Child-এর পেছনে অথবা সামনে decoration paint করবে কি না।

4. child → Widget?
   - Decoration-এর সঙ্গে render হওয়া child widget।

📌 DecorationPosition enum:

1. DecorationPosition.background
   - Child-এর পেছনে decoration paint হয়।

2. DecorationPosition.foreground
   - Child-এর সামনে decoration paint হয়।

================================================================================
🇧🇩 4.2 BOXPAINTER – IMPORTANT API
================================================================================

📌 BoxPainter:

abstract class BoxPainter {
  BoxPainter([VoidCallback? onChanged]);

  VoidCallback? get onChanged;

  void paint(
    Canvas canvas,
    Offset offset,
    ImageConfiguration configuration,
  );

  void dispose();
}

1. onChanged → VoidCallback?
   - Decoration-এর asynchronous resource update হলে callback।

2. paint(canvas, offset, configuration) → void
   - Canvas-এ decoration paint করে।

3. dispose() → void
   - Painter-এর cached resources release করে।

📌 সাধারণ application code-এ BoxPainter manually তৈরি করার প্রয়োজন হয় না; DecoratedBox
   ও Container এটি internally manage করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. BoxDecoration
   - Color, gradient, image, border, radius ও shadow দিয়ে box decorate করে।

2. ShapeDecoration
   - ShapeBorder ভিত্তিক decoration তৈরি করে।

3. DecoratedBox
   - Decoration object render করে।

4. Container
   - Decoration, padding, constraints, alignment ইত্যাদি একত্রে ব্যবহার করে।

5. DecorationImage
   - BoxDecoration/ShapeDecoration-এ image paint করে।

6. BoxPainter
   - Decoration-এর actual canvas painting করে।

7. DecorationPosition
   - Background/foreground paint order নির্ধারণ করে।

8. CustomPaint
   - Arbitrary custom painting-এর জন্য widget।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Background decoration

DecoratedBox(
  decoration: const BoxDecoration(
    color: Colors.teal,
  ),
  child: const Padding(
    padding: EdgeInsets.all(16),
    child: Text('Background decoration'),
  ),
);

📌 B. Foreground decoration

DecoratedBox(
  decoration: BoxDecoration(
    color: Colors.black.withValues(alpha: 0.15),
  ),
  position: DecorationPosition.foreground,
  child: const Padding(
    padding: EdgeInsets.all(24),
    child: Text('Foreground decoration'),
  ),
);

📌 C. ShapeDecoration

DecoratedBox(
  decoration: ShapeDecoration(
    color: Colors.teal.shade100,
    shape: const StadiumBorder(),
  ),
  child: const Padding(
    padding: EdgeInsets.all(20),
    child: Text('Shape decoration'),
  ),
);

📌 D. Decoration padding
   - Decoration.padding inspect করে child-এর জন্য প্রয়োজনীয় inset বোঝো।
   - Border thickness-সহ custom Decoration subclass তৈরি করে padding override করো।

📌 E. Custom painter
   - Decoration subclass-এর createBoxPainter() implement করো।
   - BoxPainter.paint() দিয়ে Canvas-এ shape আঁকো।
   - Painter dispose() করে cached resource release করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Decoration
- BoxDecoration
- ShapeDecoration
- DecoratedBox
- DecorationPosition
- BoxPainter
- DecorationImage
- BoxShadow
- ShapeBorder
- CustomPaint
- Container
- Canvas
- ImageConfiguration

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and inspect the BoxDecoration.
2. Compare DecorationPosition.background and foreground.
3. Replace BoxDecoration with ShapeDecoration.
4. Inspect Decoration.padding and isComplex.
5. Read Decoration.hitTest() and getClipPath() documentation.
6. Compare BoxDecoration.lerp() results between two colors.
7. Create a custom Decoration subclass.
8. Implement createBoxPainter() and paint().
9. Dispose a custom BoxPainter correctly.
10. Compare DecoratedBox with Container(decoration: ...).

================================================================================
*/
