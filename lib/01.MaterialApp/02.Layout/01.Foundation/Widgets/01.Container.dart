import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ContainerPracticeApp());

class ContainerPracticeApp extends StatelessWidget {
  const ContainerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Container Widget Practice')),
        body: Center(
          child: Container(
            width: 200,
            height: 150,
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.all(10),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.teal,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black, width: 2),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8,
                  offset: Offset(3, 4),
                ),
              ],
            ),
            child: const Text(
              'Hello Container!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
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

1. MaterialApp অ্যাপের root widget।
2. Scaffold একটি Material page structure তৈরি করে।
3. Center Container-কে page-এর কেন্দ্রে রাখে।
4. width ও height Container-এর size constraints নির্ধারণ করে।
5. margin Container-এর decorated area-এর বাইরে spacing তৈরি করে।
6. padding decoration এবং child-এর মাঝখানে inner spacing তৈরি করে।
7. alignment child-কে Container-এর ভেতরে center-এ রাখে।
8. decoration-এর BoxDecoration background color, border radius, border ও shadow
   আঁকে।
9. child হিসেবে Text widget দেখানো হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – CONTAINER
================================================================================

📌 Container-এর মূল কাজ:
   - Layout, sizing, padding, margin, alignment ও decoration এক widget-এ
     একত্র করে।
   - Container নিজে StatelessWidget।
   - এটি একটি child গ্রহণ করে; child optional।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. width/height ও constraints দিয়ে size নির্ধারণ করা যায়।
   2. padding child-এর চারপাশে inner space তৈরি করে।
   3. margin Container-এর বাইরে outer space তৈরি করে।
   4. alignment child-এর অবস্থান নির্ধারণ করে।
   5. decoration background, border, gradient, image ও shadow আঁকে।
   6. foregroundDecoration child-এর সামনে decoration আঁকে।
   7. transform ও transformAlignment Container-এর paint transform নিয়ন্ত্রণ করে।
   8. clipBehavior child clipping নিয়ন্ত্রণ করে; clipping কার্যকর হওয়ার জন্য
      decoration প্রয়োজন।
   9. color এবং decoration একসঙ্গে দেওয়া যাবে না; decoration-এর BoxDecoration-এ
      color দিতে হবে।

📌 Container-এর layout behavior:
   - Child, width, height, constraints, alignment ও parent constraints অনুযায়ী
     Container-এর size নির্ধারিত হয়।
   - Child ও sizing configuration না থাকলে Container সাধারণত available space
     expand করতে পারে।
   - Container অনেকগুলো widget-এর convenience composition; প্রয়োজন হলে
     Padding, Align, DecoratedBox, ConstrainedBox ও SizedBox সরাসরি ব্যবহার করা যায়।

📌 শেখার লক্ষ্য:
   - Container-এর constructor ও layout behavior বোঝা।
   - Padding ও margin-এর পার্থক্য বোঝা।
   - BoxDecoration দিয়ে Container সাজানো।
   - Constraints ও alignment ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CONTAINER
================================================================================

Container({
  Key? key,
  AlignmentGeometry? alignment,
  EdgeInsetsGeometry? padding,
  Color? color,
  bool isAntiAlias = true,
  Decoration? decoration,
  Decoration? foregroundDecoration,
  double? width,
  double? height,
  BoxConstraints? constraints,
  EdgeInsetsGeometry? margin,
  Matrix4? transform,
  AlignmentGeometry? transformAlignment,
  Clip clipBehavior = Clip.none,
  Widget? child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. alignment
   - Type: AlignmentGeometry?
   - Default: null
   - Child-এর position নির্ধারণ করে।

3. padding
   - Type: EdgeInsetsGeometry?
   - Default: null
   - Child-এর চারপাশে inner spacing তৈরি করে।

4. color
   - Type: Color?
   - Default: null
   - Container-এর background color।
   - decoration-এর সঙ্গে একসঙ্গে ব্যবহার করা যাবে না।

5. isAntiAlias
   - Type: bool
   - Default: true
   - Simple color background paint করার সময় edge anti-aliasing নিয়ন্ত্রণ করে।

6. decoration
   - Type: Decoration?
   - Default: null
   - Background decoration নির্ধারণ করে; সাধারণত BoxDecoration।

7. foregroundDecoration
   - Type: Decoration?
   - Default: null
   - Child-এর উপরে foreground decoration আঁকে।

8. width
   - Type: double?
   - Default: null
   - Container-এর desired width।

9. height
   - Type: double?
   - Default: null
   - Container-এর desired height।

10. constraints
   - Type: BoxConstraints?
   - Default: null
   - Child/container-এর additional minimum ও maximum constraints।

11. margin
    - Type: EdgeInsetsGeometry?
    - Default: null
    - Container-এর decorated area-এর বাইরে spacing তৈরি করে।

12. transform
    - Type: Matrix4?
    - Default: null
    - Paint করার সময় Container-এ transform প্রয়োগ করে।

13. transformAlignment
    - Type: AlignmentGeometry?
    - Default: null
    - Transform-এর origin/alignment নির্ধারণ করে।

14. clipBehavior
    - Type: Clip
    - Default: Clip.none
    - Decoration-এর shape অনুযায়ী child clipping behavior নির্ধারণ করে।

15. child
    - Type: Widget?
    - Default: null
    - Container-এর একমাত্র child।

================================================================================
🇧🇩 4.1 BOXDECORATION – CONSTRUCTOR AND PROPERTIES
================================================================================

BoxDecoration({
  Color? color,
  DecorationImage? image,
  BoxBorder? border,
  BorderRadiusGeometry? borderRadius,
  List<BoxShadow>? boxShadow,
  Gradient? gradient,
  BlendMode? backgroundBlendMode,
  BoxShape shape = BoxShape.rectangle,
})

📌 Properties:

1. color → Color?
   - Background color।

2. image → DecorationImage?
   - Background image।

3. border → BoxBorder?
   - Border আঁকে; যেমন Border.all()।

4. borderRadius → BorderRadiusGeometry?
   - Rounded rectangle corner নির্ধারণ করে।
   - shape: BoxShape.circle হলে borderRadius ব্যবহার করা যাবে না।

5. boxShadow → List<BoxShadow>?
   - এক বা একাধিক shadow আঁকে।

6. gradient → Gradient?
   - LinearGradient, RadialGradient বা SweepGradient ব্যবহার করে।

7. backgroundBlendMode → BlendMode?
   - Background color/image/gradient paint-এর blend mode নির্ধারণ করে।

8. shape → BoxShape
   - Default BoxShape.rectangle।
   - BoxShape.rectangle অথবা BoxShape.circle।

📌 Important:
   - BoxDecoration-এ color এবং gradient একসঙ্গে দেওয়া যাবে না।
   - borderRadius ও circle shape একসঙ্গে ব্যবহার করা যাবে না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Decoration
   - BoxDecoration ও অন্যান্য decoration class-এর base type।

2. DecoratedBox
   - Container-এর মতো layout convenience ছাড়াই decoration আঁকে।

3. BoxDecoration
   - Background color, image, border, gradient, shadow ও shape নির্ধারণ করে।

4. BoxBorder / Border
   - Box-এর border configuration নির্ধারণ করে।

5. BorderRadius / BorderRadiusDirectional
   - Corner radius নির্ধারণ করে।

6. BoxShadow
   - Box-এর shadow configuration ধারণ করে।

7. Gradient
   - Linear, radial ও sweep gradient-এর base type।

8. EdgeInsetsGeometry
   - Padding ও margin-এর spacing value type।

9. BoxConstraints
   - Minimum ও maximum size constraints নির্ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic Container with color

Container(
  width: 100,
  height: 100,
  color: Colors.teal,
);

📌 B. Container with BoxDecoration

Container(
  width: 200,
  height: 150,
  decoration: BoxDecoration(
    color: Colors.teal,
    borderRadius: BorderRadius.circular(12),
    boxShadow: const [
      BoxShadow(
        color: Colors.black26,
        blurRadius: 6,
        offset: Offset(2, 2),
      ),
    ],
  ),
  child: const Text('Decorated Container'),
);

📌 C. Container with padding and margin

Container(
  padding: const EdgeInsets.all(20),
  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  child: const Text('Padded and margined Container'),
);

📌 D. Container with alignment

Container(
  width: 150,
  height: 150,
  color: const Color(0xFF80CBC4),
  alignment: Alignment.bottomRight,
  child: const Text('Aligned Text'),
);

📌 E. Container with constraints

Container(
  constraints: const BoxConstraints.expand(
    width: 200,
    height: 100,
  ),
  color: const Color(0xFF00897B),
  child: const Text('Constrained Container'),
);

📌 F. Container with foreground decoration

Container(
  foregroundDecoration: BoxDecoration(
    border: Border.all(color: const Color(0xFF00695C), width: 2),
  ),
  child: const Text('Foreground decoration'),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Container
- Decoration
- BoxDecoration
- DecoratedBox
- BoxBorder
- Border
- BorderRadius
- BorderRadiusDirectional
- BoxShadow
- Gradient
- EdgeInsetsGeometry
- BoxConstraints
- Padding
- Align
- SizedBox

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a Container with a teal background and rounded corners.
2. Add padding and margin and compare their positions.
3. Apply BoxShadow to a Container.
4. Create a circular Container using BoxShape.circle.
5. Use BoxDecoration with a gradient background.
6. Center a child widget using alignment.
7. Set width/height using BoxConstraints.
8. Add a foregroundDecoration border.
9. Compare Container with DecoratedBox + Padding + SizedBox.
10. Test clipBehavior with a child that extends outside the decoration.

================================================================================
*/
