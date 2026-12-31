import 'package:material_ui/material_ui.dart';

void main() => runApp(const TransformPracticeApp());

class TransformPracticeApp extends StatelessWidget {
  const TransformPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: TransformPracticePage(),
    );
  }
}

class TransformPracticePage extends StatefulWidget {
  const TransformPracticePage({super.key});

  @override
  State<TransformPracticePage> createState() => _TransformPracticePageState();
}

class _TransformPracticePageState extends State<TransformPracticePage> {
  double _angle = 0.15;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transform Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.rotate(
              angle: _angle,
              alignment: Alignment.center,
              transformHitTests: true,
              child: Container(
                width: 180,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Transform',
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
              ),
            ),
            const SizedBox(height: 32),
            Text('Angle: ${_angle.toStringAsFixed(2)} rad'),
            Slider(
              value: _angle,
              min: -1.0,
              max: 1.0,
              onChanged: (value) => setState(() => _angle = value),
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

1. Transform.rotate child-এর paint output rotate করে।
2. angle radian-এ দেওয়া হয়।
3. alignment: Alignment.center rotation pivot নির্ধারণ করে।
4. transformHitTests true হলে pointer hit testing transformed position অনুসরণ করে।
5. Slider setState() দিয়ে angle পরিবর্তন করে।
6. Transform layout constraints বা child-এর layout size বদলায় না; এটি paint transform করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – TRANSFORM
================================================================================

📌 Transform কী?
   - Child widget-এর paint coordinate system-এ Matrix4 transformation apply করে।
   - এটি SingleChildRenderObjectWidget।
   - Underlying RenderObject হলো RenderTransform।

📌 Important behavior:
   1. transform constructor-এ Matrix4 required।
   2. Transform.rotate/scale/translate/flip convenience constructors।
   3. Transform layout size পরিবর্তন করে না; child-এর original layout footprint থাকে।
   4. Visual output parent-এর bounds-এর বাইরে যেতে পারে।
   5. transformHitTests default true; transformed visual area অনুযায়ী hit test হয়।
   6. transformHitTests false হলে hit test original/untransformed coordinate ব্যবহার করে।
   7. origin ও alignment transform pivot নির্ধারণে ব্যবহৃত হয়।
   8. angle সবসময় radians।
   9. filterQuality null হলে extra image filtering set করা হয় না।
   10. Layout size বদলাতে হলে SizedBox/ConstrainedBox/FractionallySizedBox-এর মতো layout widget ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - Matrix transform ও convenience constructors বোঝা।
   - Paint transform ও layout-এর পার্থক্য বোঝা।
   - Pivot/origin/alignment বোঝা।
   - Hit testing ও filter quality বুঝতে পারা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TRANSFORM
================================================================================

Transform({
  Key? key,
  required Matrix4 transform,
  Offset? origin,
  AlignmentGeometry? alignment,
  bool transformHitTests = true,
  FilterQuality? filterQuality,
  Widget? child,
})

1. transform → Matrix4
   - Required।
   - 4×4 transformation matrix।

2. origin → Offset?
   - Default null।
   - Local coordinate-এ transform origin offset।

3. alignment → AlignmentGeometry?
   - Default null।
   - Child bounds-এর relative pivot point।
   - origin ও alignment দুটোই null হলে transform top-left corner থেকে apply হয়;
     Transform.rotate/scale convenience constructors alignment default center রাখে।

4. transformHitTests → bool
   - Default true।
   - Hit testing transformed coordinate অনুসরণ করবে কি না।

5. filterQuality → FilterQuality?
   - Default null।
   - Transformed child image sampling quality।

6. child → Widget?
   - Transform apply হওয়া child।

================================================================================
🇧🇩 4.1 TRANSFORM – NAMED CONSTRUCTORS
================================================================================

1. Transform.rotate({
     Key? key,
     required double angle,
     Offset? origin,
     AlignmentGeometry alignment = Alignment.center,
     bool transformHitTests = true,
     FilterQuality? filterQuality,
     Widget? child,
   })
   - Radian angle দিয়ে rotate করে।

2. Transform.scale({
     Key? key,
     double? scale,
     double? scaleX,
     double? scaleY,
     Offset? origin,
     AlignmentGeometry alignment = Alignment.center,
     bool transformHitTests = true,
     FilterQuality? filterQuality,
     Widget? child,
   })
   - Uniform বা X/Y axis অনুযায়ী scale করে।

3. Transform.translate({
     Key? key,
     required Offset offset,
     bool transformHitTests = true,
     FilterQuality? filterQuality,
     Widget? child,
   })
   - Offset অনুযায়ী translate করে।

4. Transform.flip({
     Key? key,
     bool flipX = false,
     bool flipY = false,
     Offset? origin,
     bool transformHitTests = true,
     FilterQuality? filterQuality,
     Widget? child,
   })
   - X/Y axis অনুযায়ী mirror/flip করে; origin হলো Offset?।

================================================================================
🇧🇩 4.2 TRANSFORM – IMPORTANT PROPERTIES
================================================================================

1. transform → Matrix4
2. origin → Offset?
3. alignment → AlignmentGeometry?
4. transformHitTests → bool
5. filterQuality → FilterQuality?
6. child → Widget?

📌 Transform widget-এর নিজস্ব public methods নেই।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Matrix4
   - 4×4 transform matrix।

2. AlignmentGeometry
   - Transform pivot alignment।

3. Offset
   - Translation/origin coordinate।

4. RenderTransform
   - Transform widget-এর RenderObject implementation।

5. RotatedBox
   - Layout-এর অংশ হিসেবে quarter-turn rotation করে; Transform.rotate-এর মতো নয়।

6. FractionalTranslation
   - Child size-এর fraction অনুযায়ী translate করে।

7. TransformLayer
   - Compositing transform layer।

8. FilterQuality
   - Transformed image sampling quality।

9. GestureDetector
   - Transformed hit testing পরীক্ষা করতে ব্যবহার করা যায়।

10. RepaintBoundary
    - Repaint isolation; Transform-এর replacement নয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Rotate

Transform.rotate(
  angle: 0.5,
  child: const FlutterLogo(size: 100),
);

📌 B. Scale

Transform.scale(
  scaleX: 1.5,
  scaleY: 0.8,
  child: const FlutterLogo(size: 100),
);

📌 C. Translate

Transform.translate(
  offset: const Offset(30, 20),
  child: const FlutterLogo(size: 100),
);

📌 D. Flip

Transform.flip(
  flipX: true,
  child: const FlutterLogo(size: 100),
);

📌 E. Matrix transform

Transform(
  transform: Matrix4.identity()..rotateZ(0.4),
  alignment: Alignment.center,
  child: const FlutterLogo(size: 100),
);

📌 F. Hit testing
   - transformHitTests true/false করে transformed child-এ tap পরীক্ষা করো।
   - Visual position ও hit-test position তুলনা করো।

📌 G. Origin and alignment
   - origin Offset.zero দিয়ে পরীক্ষা করো।
   - alignment center/topLeft/bottomRight করে pivot পরিবর্তন করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Transform
- RenderTransform
- Matrix4
- Alignment
- AlignmentGeometry
- Offset
- RotatedBox
- FractionalTranslation
- TransformLayer
- FilterQuality
- GestureDetector
- RepaintBoundary

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and change the angle.
2. Compare 0, pi/2 and pi radians.
3. Use Transform.scale with scaleX and scaleY.
4. Translate the child by different Offset values.
5. Flip horizontally and vertically.
6. Change alignment and origin.
7. Compare transformHitTests true/false.
8. Compare Transform.rotate with RotatedBox.
9. Use Matrix4.identity() and rotateZ().
10. Explain why Transform does not change the child's layout size.

================================================================================
*/
