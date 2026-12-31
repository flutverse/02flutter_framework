import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const MaterialPracticeApp());

class MaterialPracticeApp extends StatelessWidget {
  const MaterialPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Material Widget Practice')),
        body: Center(
          child: Material(
            type: MaterialType.card,
            elevation: 6,
            color: Colors.white,
            shadowColor: Colors.black54,
            surfaceTintColor: Colors.teal,
            borderRadius: BorderRadius.circular(16),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => debugPrint('Material ink surface tapped'),
              child: const Padding(
                padding: EdgeInsets.all(28),
                child: Text('Material + InkWell'),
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
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. Material একটি StatefulWidget; এটি Material surface ও ink controller তৈরি করে।
2. type: MaterialType.card card-style material surface নির্ধারণ করে।
3. elevation surface-এর shadow depth নির্ধারণ করে।
4. color surface fill color নির্ধারণ করে।
5. surfaceTintColor Material 3 elevation tint apply করতে পারে।
6. borderRadius rounded rectangle surface নির্ধারণ করে।
7. clipBehavior child/ink effects-কে shape-এর মধ্যে clip করে।
8. InkWell Material-এর ink feature ব্যবহার করে ripple/splash দেখায়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – MATERIAL
================================================================================

📌 Material কী?
   - Material Design-এর physical surface represent করে।
   - Elevation, shadow, shape, clipping, surface color ও ink reaction-এর context দেয়।
   - এটি StatefulWidget; internal MaterialInkController ও elevation animation manage করে।

📌 Material-এর কাজ:
   1. Surface background paint করা।
   2. Elevation/shadow render করা।
   3. Shape ও clipping configure করা।
   4. Descendant Ink/InkWell/InkResponse-এর জন্য Material ink feature support করা।
   5. Theme-based text style ও surface tint apply করা।

📌 Important rules:
   1. InkWell/InkResponse-এর splash visible হতে Material ancestor প্রয়োজন।
   2. Material-এর child-এর decoration যদি splash ঢেকে দেয়, Ink widget ব্যবহার করো।
   3. borderRadius ও shape দুটোই দিলে shape precedence/configuration বুঝে ব্যবহার করো।
   4. clipBehavior default Clip.none।
   5. elevation shadow ও surfaceTintColor আলাদা concept।
   6. surfaceTintColor Material 3 tonal elevation effect-এ ব্যবহৃত হয়।

📌 শেখার লক্ষ্য:
   - Material surface ও ink context বোঝা।
   - Elevation, shadow ও surface tint configure করা।
   - Shape/clipping behavior বোঝা।
   - Material, Ink ও InkWell-এর relationship বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – MATERIAL
================================================================================

📌 Constructor:

Material({
  Key? key,
  MaterialType type = MaterialType.canvas,
  double elevation = 0.0,
  Color? color,
  Color? shadowColor,
  Color? surfaceTintColor,
  TextStyle? textStyle,
  BorderRadiusGeometry? borderRadius,
  ShapeBorder? shape,
  bool borderOnForeground = true,
  Clip clipBehavior = Clip.none,
  Duration animationDuration = kThemeChangeDuration,
  Widget? child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. type → MaterialType
   - Default MaterialType.canvas।
   - Material surface type নির্বাচন করে।

3. elevation → double
   - Default 0.0।
   - Surface-এর z-depth/shadow elevation।

4. color → Color?
   - Default null।
   - Surface fill color; null হলে theme অনুযায়ী color।

5. shadowColor → Color?
   - Default null।
   - Elevation shadow color।

6. surfaceTintColor → Color?
   - Default null।
   - Material 3 tonal elevation tint।

7. textStyle → TextStyle?
   - Default null।
   - Descendant text-এর default style configuration।

8. borderRadius → BorderRadiusGeometry?
   - Default null।
   - Rounded rectangle surface-এর corner geometry।

9. shape → ShapeBorder?
   - Default null।
   - Material surface-এর shape।
   - shape null হলে type/borderRadius অনুযায়ী default shape।

10. borderOnForeground → bool
    - Default true।
    - Border foreground না background-এ paint হবে তা নির্ধারণ করে।

11. clipBehavior → Clip
    - Default Clip.none।
    - Child/ink clipping behavior।

12. animationDuration → Duration
    - Default kThemeChangeDuration।
    - Material property transition duration।

13. child → Widget?
    - Material surface-এর child subtree।

================================================================================
🇧🇩 4.1 MATERIALTYPE – ENUM VALUES
================================================================================

1. MaterialType.canvas
   - Default canvas-like rectangular surface।

2. MaterialType.card
   - Card-like surface।

3. MaterialType.circle
   - Circular surface।

4. MaterialType.button
   - Button-like surface।

5. MaterialType.transparency
   - Transparent material surface।

📌 type ও shape একসঙ্গে ব্যবহার করলে shape property surface geometry নির্ধারণে প্রাধান্য পায়।

================================================================================
🇧🇩 4.2 MATERIAL – RELATED PROPERTIES AND CLASSES
================================================================================

1. elevation
   - Shadow depth নির্ধারণ করে।

2. shadowColor
   - Shadow color নির্ধারণ করে।

3. surfaceTintColor
   - Material 3 tonal elevation tint।

4. shape
   - ShapeBorder-based surface geometry।

5. borderRadius
   - Rounded rectangle geometry; shape null থাকলে ব্যবহার করা হয়।

6. clipBehavior
   - Child ও ink feature clipping।

7. MaterialInkController
   - Material-এর ink features manage করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Ink
   - Material surface-এ decoration paint করে যাতে ink splash-এর নিচে থাকে।

2. InkWell
   - Rectangular/shape-aware tap ripple interaction।

3. InkResponse
   - Flexible ink reaction/gesture response।

4. MaterialType
   - Material surface type enum।

5. ShapeBorder
   - Material surface-এর custom shape।

6. BorderRadiusGeometry
   - Rounded corner geometry।

7. Clip
   - Clipping behavior enum।

8. MaterialApp
   - Material theme ও app environment দেয়।

9. ThemeData
   - Material surface/text/theme defaults দেয়।

10. MaterialInkController
    - Ink splash/highlight features manage করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic Material

const Material(
  child: Padding(
    padding: EdgeInsets.all(16),
    child: Text('Material surface'),
  ),
);

📌 B. Elevated card surface

Material(
  type: MaterialType.card,
  elevation: 8,
  borderRadius: BorderRadius.circular(16),
  child: const Padding(
    padding: EdgeInsets.all(20),
    child: Text('Card content'),
  ),
);

📌 C. Material with InkWell

Material(
  color: Colors.white,
  child: InkWell(
    onTap: () {},
    child: const Padding(
      padding: EdgeInsets.all(20),
      child: Text('Tap surface'),
    ),
  ),
);

📌 D. Ink decoration

Material(
  child: Ink(
    decoration: BoxDecoration(
      color: Colors.teal,
      borderRadius: BorderRadius.circular(16),
    ),
    child: InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {},
      child: const Padding(
        padding: EdgeInsets.all(20),
        child: Text('Ink decorated surface'),
      ),
    ),
  ),
);

📌 E. Surface tint
   - surfaceTintColor পরিবর্তন করে বিভিন্ন elevation level compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Material
- MaterialType
- MaterialInkController
- Ink
- InkWell
- InkResponse
- ShapeBorder
- BorderRadiusGeometry
- Clip
- ThemeData
- MaterialApp

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a Material surface with default settings.
2. Compare MaterialType.canvas and card.
3. Change elevation and shadowColor.
4. Change surfaceTintColor.
5. Use borderRadius and clipBehavior.
6. Place InkWell inside Material and test ripple.
7. Compare Ink and Container decoration around InkWell.
8. Use a custom ShapeBorder.
9. Compare Material with PhysicalModel.
10. Build an interactive Material card with ripple and elevation.

================================================================================
*/
