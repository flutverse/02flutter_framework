import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const TransformTranslatePracticeApp());

class TransformTranslatePracticeApp extends StatelessWidget {
  const TransformTranslatePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: TransformTranslatePage(),
    );
  }
}

class TransformTranslatePage extends StatefulWidget {
  const TransformTranslatePage({super.key});

  @override
  State<TransformTranslatePage> createState() =>
      _TransformTranslatePageState();
}

class _TransformTranslatePageState extends State<TransformTranslatePage> {
  double _dx = 0;
  double _dy = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transform.translate Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.translate(
              offset: Offset(_dx, _dy),
              transformHitTests: true,
              child: Container(
                width: 180,
                height: 100,
                color: Colors.teal,
                alignment: Alignment.center,
                child: const Text(
                  'Translate',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
            const SizedBox(height: 60),
            Text('dx: ${_dx.toStringAsFixed(0)}'),
            Slider(
              value: _dx,
              min: -80,
              max: 80,
              onChanged: (value) => setState(() => _dx = value),
            ),
            Text('dy: ${_dy.toStringAsFixed(0)}'),
            Slider(
              value: _dy,
              min: -80,
              max: 80,
              onChanged: (value) => setState(() => _dy = value),
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. Transform.translate() Offset গ্রহণ করে translation matrix তৈরি করে।
2. Offset.dx horizontal movement নির্ধারণ করে।
3. Offset.dy vertical movement নির্ধারণ করে।
4. Positive dx ডানে, negative dx বামে move করে।
5. Positive dy নিচে, negative dy উপরে move করে।
6. transformHitTests true থাকায় translated position অনুযায়ী hit testing হয়।
7. Transform.translate layout size/position বদলায় না; শুধু paint output shift করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – TRANSFORM.TRANSLATE
================================================================================

📌 Transform.translate কী?
   - Child widget-এর painted output X/Y direction-এ shift করে।
   - এটি Transform-এর named constructor।
   - Offset ব্যবহার করে translation matrix তৈরি করে।

📌 Important behavior:
   1. offset required।
   2. transformHitTests default true।
   3. filterQuality default null।
   4. origin/alignment parameter এই constructor-এ নেই।
   5. Child-এর layout size অপরিবর্তিত থাকে।
   6. Translated content original layout bounds-এর বাইরে paint/overflow করতে পারে।
   7. transformHitTests false হলে hit testing translated position অনুসরণ করে না।
   8. Layout position বদলাতে চাইলে Padding/Align/Positioned/AnimatedPositioned-এর মতো layout widgets
      consider করো।

📌 শেখার লক্ষ্য:
   - Offset দিয়ে horizontal/vertical translation করা।
   - Positive/negative dx/dy বোঝা।
   - Paint transform ও layout positioning-এর পার্থক্য বোঝা।
   - Hit testing ও filterQuality configure করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TRANSFORM.TRANSLATE
================================================================================

📌 Constructor:

Transform.translate({
  Key? key,
  required Offset offset,
  bool transformHitTests = true,
  FilterQuality? filterQuality,
  Widget? child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. offset → Offset
   - Required।
   - Horizontal dx ও vertical dy translation।

3. transformHitTests → bool
   - Default true।
   - Hit testing transformed position অনুসরণ করবে কি না।

4. filterQuality → FilterQuality?
   - Default null।
   - Non-null হলে transformed child intermediate image-এ rasterize করে filtering apply হয়।

5. child → Widget?
   - Translate হওয়া child subtree।

================================================================================
🇧🇩 4.1 OFFSET – IMPORTANT PROPERTIES
================================================================================

1. dx → double
   - Horizontal coordinate/translation।

2. dy → double
   - Vertical coordinate/translation।

3. distance → double
   - Origin থেকে Euclidean distance।

4. direction → double
   - Vector-এর angle in radians।

5. translate(double translateX, double translateY) → Offset
   - Offset-এর সঙ্গে translation যোগ করে নতুন Offset ফেরত দেয়।

6. scale(double scaleX, double scaleY) → Offset
   - Offset coordinate scale করে।

================================================================================
🇧🇩 4.2 TRANSFORM.TRANSLATE – RELATED ALTERNATIVES
================================================================================

1. Transform
   - Matrix4 দিয়ে general paint transformation।

2. Transform.rotate
   - Rotation।

3. Transform.scale
   - Scaling।

4. Transform.flip
   - Reflection/flip।

5. Positioned
   - Stack-এর মধ্যে layout position নির্ধারণ করে।

6. AnimatedPositioned
   - Stack child-এর position implicit animation করে।

7. Padding
   - Layout space/inset পরিবর্তন করে।

📌 Transform.translate paint position বদলায়; Positioned/Padding layout geometry পরিবর্তন করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Transform
   - General transformation widget।

2. Offset
   - 2D translation vector।

3. Matrix4
   - 4×4 transformation matrix।

4. RenderTransform
   - Transform-এর RenderObject implementation।

5. AlignmentGeometry
   - General Transform-এর pivot alignment।

6. Positioned
   - Stack child positioning।

7. AnimatedPositioned
   - Animated Stack positioning।

8. Padding
   - Layout inset।

9. AnimatedSlide
   - Offset-based implicit slide animation।

10. SlideTransition
    - Animation-driven slide transform।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Move right

Transform.translate(
  offset: const Offset(40, 0),
  child: const FlutterLogo(size: 100),
);

📌 B. Move down

Transform.translate(
  offset: const Offset(0, 30),
  child: const FlutterLogo(size: 100),
);

📌 C. Move left/up

Transform.translate(
  offset: const Offset(-30, -20),
  child: const FlutterLogo(size: 100),
);

📌 D. Animate translation

AnimatedSlide(
  offset: isMoved ? const Offset(0.5, 0) : Offset.zero,
  duration: const Duration(milliseconds: 300),
  child: const FlutterLogo(size: 100),
);

📌 E. Compare with layout position
   - Transform.translate এবং Padding/Positioned-এর layout/paint effect compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Transform.translate
- Transform
- RenderTransform
- Offset
- Matrix4
- FilterQuality
- Positioned
- AnimatedPositioned
- Padding
- AnimatedSlide
- SlideTransition
- FlutterLogo

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and change dx/dy with Sliders.
2. Move child right, left, up and down.
3. Compare positive and negative Offset values.
4. Toggle transformHitTests.
5. Compare Transform.translate and Padding.
6. Compare Transform.translate and Positioned.
7. Use AnimatedSlide for implicit animation.
8. Observe visual overflow after large translation.
9. Change filterQuality.
10. Build a draggable-looking card using controlled translation.

================================================================================
*/
