import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const TransformPracticeApp());

class TransformPracticeApp extends StatelessWidget {
  const TransformPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Transform Practice')),
        body: Center(
          child: Transform.rotate(
            angle: 0.25,
            alignment: Alignment.center,
            transformHitTests: true,
            child: Container(
              width: 180,
              height: 100,
              color: Colors.deepPurple,
              alignment: Alignment.center,
              child: const Text(
                'Transform',
                style: TextStyle(color: Colors.white, fontSize: 20),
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

1. Transform একটি SingleChildRenderObjectWidget।
2. Transform.rotate() angle radians-এ নেয়।
3. alignment: Alignment.center child-এর center-কে rotation pivot করে।
4. transformHitTests true থাকায় transformed position অনুযায়ী hit testing হয়।
5. Transform child-এর layout size পরিবর্তন করে না; শুধু painting coordinate transform করে।
6. Transform-এর general constructor-এ Matrix4 transform দিতে হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – TRANSFORM
================================================================================

📌 Transform কী?
   - Child widget-কে paint করার সময় matrix transformation apply করে।
   - এটি SingleChildRenderObjectWidget।
   - Translation, rotation, scale, flip ও 3D perspective transform করা যায়।

📌 Important behavior:
   1. Transform layout-এর সময় child-এর original size রাখে।
   2. Transform শুধুমাত্র paint coordinate বদলায়।
   3. origin/alignment transform pivot নির্ধারণ করে।
   4. transformHitTests default true।
   5. transformHitTests false হলে hit testing transformed coordinate অনুসরণ করে না।
   6. filterQuality default null; non-null হলে transformed child intermediate image-এ rasterize
      করে filtering apply হয়।
   7. origin ও alignment দুটোই null হলে transform child-এর top-left origin থেকে apply হয়।
   8. Transform child-এর layout position পরিবর্তন করতে চাইলে translation নয়, অন্য layout widget
      প্রয়োজন হতে পারে।

📌 শেখার লক্ষ্য:
   - Matrix4 transformation বোঝা।
   - Origin ও alignment pivot বোঝা।
   - Paint transform ও layout-এর পার্থক্য বোঝা।
   - Hit testing ও filterQuality behavior বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TRANSFORM
================================================================================

📌 General constructor:

Transform({
  Key? key,
  required Matrix4 transform,
  Offset? origin,
  AlignmentGeometry? alignment,
  bool transformHitTests = true,
  FilterQuality? filterQuality,
  Widget? child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. transform → Matrix4
   - Required।
   - Child-এর paint transformation matrix।

3. origin → Offset?
   - Default null।
   - Transform-এর local origin/pivot offset।

4. alignment → AlignmentGeometry?
   - Default null।
   - Child bounds-এর relative pivot alignment।
   - origin ও alignment দুটোই null হলে child-এর top-left origin ব্যবহৃত হয়।

5. transformHitTests → bool
   - Default true।
   - Hit testing transformed coordinate অনুসরণ করবে কি না।

6. filterQuality → FilterQuality?
   - Default null।
   - Non-null হলে transformed child intermediate image-এ rasterize করে filtering apply হয়।

7. child → Widget?
   - Transform apply হওয়া child subtree।

================================================================================
🇧🇩 4.1 TRANSFORM – IMPORTANT PROPERTIES
================================================================================

1. transform → Matrix4
   - Paint transformation matrix।

2. origin → Offset?
   - Local pivot offset।

3. alignment → AlignmentGeometry?
   - Child bounds-এর relative pivot।

4. transformHitTests → bool
   - Hit-test coordinate transform behavior।

5. filterQuality → FilterQuality?
   - Rasterized transformed child filtering quality।

6. child → Widget?
   - Child subtree।

================================================================================
🇧🇩 4.2 TRANSFORM – NAMED CONSTRUCTORS
================================================================================

1. Transform.rotate()
   - Angle দিয়ে rotation matrix তৈরি করে।

2. Transform.scale()
   - Scale factor দিয়ে scale matrix তৈরি করে।

3. Transform.translate()
   - Offset দিয়ে translation matrix তৈরি করে।

4. Transform.flip()
   - X/Y axis-এ reflection/flip তৈরি করে।

📌 প্রতিটি named constructor-এর detailed parameters নিজস্ব lesson file-এ আলোচনা করা হয়েছে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Matrix4
   - 4×4 transformation matrix।

2. Transform.rotate
   - Rotation transform।

3. Transform.scale
   - Scale transform।

4. Transform.translate
   - Translation transform।

5. Transform.flip
   - Axis reflection।

6. AlignmentGeometry
   - Transform pivot alignment।

7. Offset
   - Translation/origin vector।

8. FilterQuality
   - Rasterized transform sampling quality।

9. RenderTransform
   - Transform-এর RenderObject implementation।

10. RotatedBox
    - Layout-time quarter-turn rotation; Transform-এর paint-only rotation থেকে আলাদা।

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
  scale: 1.2,
  child: const FlutterLogo(size: 100),
);

📌 C. Translate

Transform.translate(
  offset: const Offset(20, 10),
  child: const FlutterLogo(size: 100),
);

📌 D. Flip

Transform.flip(
  flipX: true,
  child: const FlutterLogo(size: 100),
);

📌 E. Matrix transform
   - Matrix4.identity() থেকে শুরু করে rotate/scale/translate operations apply করো।
   - Matrix operation order বদলে output compare করো।

📌 F. Hit testing
   - transformHitTests true/false করে transformed child tap behavior compare করো।

📌 G. Layout distinction
   - Transform.translate এবং Padding/Align-এর layout effect compare করো।
   - Transform paint position বদলায়; layout constraints/size নয়।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Transform
- RenderTransform
- Matrix4
- Offset
- Alignment
- AlignmentGeometry
- FilterQuality
- Transform.rotate
- Transform.scale
- Transform.translate
- Transform.flip
- RotatedBox
- FlutterLogo

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the rotation example.
2. Change angle and pivot alignment.
3. Add origin and compare with alignment.
4. Toggle transformHitTests.
5. Change filterQuality.
6. Compare Transform and RotatedBox.
7. Create a Matrix4 with multiple operations.
8. Compare transform operation order.
9. Compare Transform.translate with Padding.
10. Build a card with combined rotation and scale.

================================================================================
*/
