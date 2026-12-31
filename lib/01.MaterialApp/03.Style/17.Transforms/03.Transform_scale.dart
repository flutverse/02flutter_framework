import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const TransformScalePracticeApp());

class TransformScalePracticeApp extends StatelessWidget {
  const TransformScalePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TransformScalePage(),
    );
  }
}

class TransformScalePage extends StatefulWidget {
  const TransformScalePage({super.key});

  @override
  State<TransformScalePage> createState() => _TransformScalePageState();
}

class _TransformScalePageState extends State<TransformScalePage> {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transform.scale Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.scale(
              scale: _scale,
              alignment: Alignment.center,
              child: Container(
                width: 140,
                height: 90,
                color: Colors.deepPurple,
                alignment: Alignment.center,
                child: const Text(
                  'Scale',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
            const SizedBox(height: 60),
            Text('Scale: ${_scale.toStringAsFixed(2)}'),
            Slider(
              value: _scale,
              min: 0.5,
              max: 1.8,
              onChanged: (value) {
                setState(() => _scale = value);
              },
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

1. Transform.scale() scale matrix automatically তৈরি করে।
2. scale parameter X ও Y axis-এ uniform scale apply করে।
3. alignment: Alignment.center child-এর center pivot করে।
4. Slider scale value update করে।
5. Transform scale paint-time geometry বদলায়; layout size অপরিবর্তিত থাকে।
6. Scale factor 1.0 হলে original size; 1.0-এর বেশি বড়, 1.0-এর কম ছোট দেখায়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – TRANSFORM.SCALE
================================================================================

📌 Transform.scale কী?
   - Child widget-কে X/Y axis-এ scale করে।
   - এটি Transform-এর named constructor।
   - Underlying RenderObject হলো RenderTransform।

📌 Scale behavior:
   - scale = 1.0: original size।
   - scale > 1.0: enlarge।
   - 0.0 < scale < 1.0: shrink।
   - Negative scale: axis reflection-এর মতো result দিতে পারে।
   - scaleX ও scaleY আলাদা দিলে non-uniform scaling হয়।

📌 Important:
   1. scale, scaleX ও scaleY-এর মধ্যে compatible configuration দিতে হবে।
   2. scale দিলে uniform scale; scaleX/scaleY দিয়ে independent axis control।
   3. alignment/origin pivot নির্ধারণ করে।
   4. transformHitTests default true।
   5. filterQuality default null।
   6. Transform.scale layout size পরিবর্তন করে না; transformed paint bounds visual overflow করতে পারে।

📌 শেখার লক্ষ্য:
   - Uniform ও non-uniform scaling বোঝা।
   - Scale pivot alignment বোঝা।
   - Scale ও layout sizing-এর পার্থক্য বোঝা।
   - Transform hit testing ও filterQuality বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TRANSFORM.SCALE
================================================================================

📌 Constructor:

Transform.scale({
  Key? key,
  double? scale,
  double? scaleX,
  double? scaleY,
  Offset? origin,
  AlignmentGeometry? alignment,
  bool transformHitTests = true,
  FilterQuality? filterQuality,
  Widget? child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. scale → double?
   - Uniform X/Y scale factor।
   - null হলে scaleX/scaleY values ব্যবহার হয়; সব null হলে identity scale।

3. scaleX → double?
   - Horizontal scale factor।

4. scaleY → double?
   - Vertical scale factor।

5. origin → Offset?
   - Default null।
   - Local pivot offset।

6. alignment → AlignmentGeometry?
   - Default null।
   - Child bounds-এর relative pivot alignment।

7. transformHitTests → bool
   - Default true।
   - Hit test transformed coordinate অনুসরণ করবে কি না।

8. filterQuality → FilterQuality?
   - Default null।
   - Non-null হলে transformed child rasterize/filter করা হয়।

9. child → Widget?
   - Scale হওয়া child subtree।

================================================================================
🇧🇩 4.1 TRANSFORM.SCALE – IMPORTANT CONFIGURATIONS
================================================================================

1. Uniform scale

Transform.scale(
  scale: 1.2,
  child: const FlutterLogo(size: 100),
);

2. Horizontal scale

Transform.scale(
  scaleX: 1.5,
  scaleY: 1.0,
  child: const FlutterLogo(size: 100),
);

3. Vertical scale

Transform.scale(
  scaleX: 1.0,
  scaleY: 1.5,
  child: const FlutterLogo(size: 100),
);

4. Pivot alignment

Transform.scale(
  scale: 1.3,
  alignment: Alignment.topLeft,
  child: const FlutterLogo(size: 100),
);

================================================================================
🇧🇩 4.2 SCALE – IMPORTANT RELATED CONCEPTS
================================================================================

1. Matrix4.diagonal3Values()
   - Scale matrix তৈরি করে।

2. Transform
   - General Matrix4 transform widget।

3. AnimatedScale
   - Scale value পরিবর্তনে implicit animation চালায়।

4. ScaleTransition
   - Animation<double> দিয়ে scale control করে।

5. FittedBox
   - Available layout constraints অনুযায়ী child fit/scale করে; Transform.scale-এর মতো নয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Transform
   - General matrix transformation।

2. Transform.rotate
   - Rotation।

3. Transform.translate
   - Translation।

4. Transform.flip
   - Axis flip।

5. Matrix4
   - 4×4 transform matrix।

6. AlignmentGeometry
   - Pivot alignment।

7. AnimatedScale
   - Implicit scale animation।

8. ScaleTransition
   - Explicit scale animation।

9. FittedBox
   - Constraint-based fitting/scaling।

10. RenderTransform
    - Transform-এর RenderObject implementation।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Uniform scale

Transform.scale(
  scale: 1.5,
  child: const Icon(Icons.star, size: 50),
);

📌 B. Non-uniform scale

Transform.scale(
  scaleX: 1.8,
  scaleY: 0.8,
  child: const FlutterLogo(size: 100),
);

📌 C. Animated scale

AnimatedScale(
  scale: isExpanded ? 1.3 : 1.0,
  duration: const Duration(milliseconds: 300),
  child: const FlutterLogo(size: 100),
);

📌 D. ScaleTransition

ScaleTransition(
  scale: animation,
  child: const FlutterLogo(size: 100),
);

📌 E. Compare with SizedBox
   - SizedBox width/height layout constraints পরিবর্তন করে।
   - Transform.scale paint output scale করে, layout size অপরিবর্তিত রাখে।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Transform.scale
- Transform
- RenderTransform
- Matrix4
- AlignmentGeometry
- Offset
- AnimatedScale
- ScaleTransition
- FittedBox
- SizedBox
- FlutterLogo

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and change scale with Slider.
2. Compare scale 0.5, 1.0 and 1.8.
3. Use scaleX and scaleY independently.
4. Change alignment to topLeft and bottomRight.
5. Add origin and compare pivot behavior.
6. Toggle transformHitTests.
7. Compare Transform.scale and AnimatedScale.
8. Compare Transform.scale and FittedBox.
9. Observe visual overflow after scaling up.
10. Build a zoomable card using Transform.scale.

================================================================================
*/
