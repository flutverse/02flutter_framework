import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const TransformFlipPracticeApp());

class TransformFlipPracticeApp extends StatelessWidget {
  const TransformFlipPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Transform.flip Practice')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Original'),
              Image.network(
                'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
                width: 180,
                height: 120,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 24),
              const Text('Flipped horizontally'),
              Transform.flip(
                flipX: true,
                child: Image.network(
                  'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
                  width: 180,
                  height: 120,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 24),
              const Text('Flipped vertically'),
              Transform.flip(
                flipY: true,
                child: Image.network(
                  'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
                  width: 180,
                  height: 120,
                  fit: BoxFit.cover,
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

1. Transform.flip() X/Y axis অনুযায়ী reflection matrix তৈরি করে।
2. flipX: true horizontal direction-এ mirror করে।
3. flipY: true vertical direction-এ mirror করে।
4. flipX ও flipY দুটোই true হলে দুই axis-এ reflection হয়।
5. origin alignment transformation pivot নির্ধারণ করে।
6. transformHitTests true থাকলে flipped position অনুযায়ী hit testing হয়।
7. Transform.flip layout size পরিবর্তন করে না; শুধু paint output flip করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – TRANSFORM.FLIP
================================================================================

📌 Transform.flip কী?
   - Child widget-কে horizontal/vertical axis-এ reflect বা mirror করে।
   - এটি Transform-এর named constructor।
   - flipX ও flipY boolean দিয়ে reflection axis নির্বাচন করে।

📌 Flip behavior:
   - flipX false, flipY false: original orientation।
   - flipX true: horizontal mirror।
   - flipY true: vertical mirror।
   - flipX true ও flipY true: দুই axis-এ reflection; 2D plane-এ 180-degree rotation-এর
     equivalent visual orientation হতে পারে।

📌 Important:
   1. flipX default false।
   2. flipY default false।
   3. origin default null।
   4. origin হলো AlignmentGeometry; transform-এর pivot alignment।
   5. transformHitTests default true।
   6. filterQuality default null।
   7. Child layout size অপরিবর্তিত থাকে।
   8. RTL layout-এর directional content mirror করতে Directionality-aware alternative consider করো;
      সব content-কে blindly flip করলে text/icons উল্টো হয়ে যেতে পারে।

📌 শেখার লক্ষ্য:
   - Horizontal/vertical flip বোঝা।
   - origin pivot configure করা।
   - Hit-test behavior বোঝা।
   - Transform.flip ও Image.flip/Directionality-এর use case আলাদা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TRANSFORM.FLIP
================================================================================

📌 Constructor:

Transform.flip({
  Key? key,
  bool flipX = false,
  bool flipY = false,
  AlignmentGeometry? origin,
  bool transformHitTests = true,
  FilterQuality? filterQuality,
  Widget? child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. flipX → bool
   - Default false।
   - Horizontal mirror/reflection enable করে।

3. flipY → bool
   - Default false।
   - Vertical mirror/reflection enable করে।

4. origin → AlignmentGeometry?
   - Default null।
   - Reflection-এর pivot alignment।

5. transformHitTests → bool
   - Default true।
   - Hit testing transformed coordinate অনুসরণ করবে কি না।

6. filterQuality → FilterQuality?
   - Default null।
   - Non-null হলে transformed child intermediate image-এ rasterize করে filtering apply হয়।

7. child → Widget?
   - Flip হওয়া child subtree।

================================================================================
🇧🇩 4.1 TRANSFORM.FLIP – IMPORTANT CONFIGURATIONS
================================================================================

1. Horizontal flip

Transform.flip(
  flipX: true,
  child: const FlutterLogo(size: 100),
);

2. Vertical flip

Transform.flip(
  flipY: true,
  child: const FlutterLogo(size: 100),
);

3. Both axes

Transform.flip(
  flipX: true,
  flipY: true,
  child: const FlutterLogo(size: 100),
);

4. Custom origin

Transform.flip(
  flipX: true,
  origin: Alignment.centerLeft,
  child: const FlutterLogo(size: 100),
);

================================================================================
🇧🇩 4.2 TRANSFORM.FLIP – RELATED ALTERNATIVES
================================================================================

1. Transform
   - Matrix4 দিয়ে custom reflection matrix তৈরি করা যায়।

2. Transform.rotate
   - Rotation matrix।

3. Transform.scale
   - Scaling; negative scale factor দিয়েও reflection সম্ভব।

4. Image.flip
   - Image rendering-এর জন্য image-specific flipping option।

5. Directionality
   - Text/layout-এর logical start/end direction নির্ধারণ করে; visual transform নয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Transform
   - General matrix transformation।

2. Matrix4
   - 4×4 transformation matrix।

3. AlignmentGeometry
   - Flip pivot alignment।

4. Transform.rotate
   - Rotation।

5. Transform.scale
   - Scaling।

6. Transform.translate
   - Translation।

7. Image
   - Image widget; image-specific flip options থাকতে পারে।

8. Directionality
   - Text/layout direction context।

9. RenderTransform
   - Transform-এর RenderObject implementation।

10. FilterQuality
    - Rasterized transform filtering quality।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Horizontal mirror

Transform.flip(
  flipX: true,
  child: const Icon(Icons.arrow_forward, size: 80),
);

📌 B. Vertical mirror

Transform.flip(
  flipY: true,
  child: const Icon(Icons.arrow_upward, size: 80),
);

📌 C. Flip both axes

Transform.flip(
  flipX: true,
  flipY: true,
  child: const FlutterLogo(size: 100),
);

📌 D. Compare with negative scale
   - Transform.scale(scaleX: -1) এবং Transform.flip(flipX: true) compare করো।

📌 E. Hit testing
   - transformHitTests true/false করে flipped child interaction compare করো।

📌 F. RTL caution
   - Text বা directional icons flip করলে content mirror হয়ে যেতে পারে।
   - শুধু directional layout change দরকার হলে Directionality/RTL-aware widgets ব্যবহার করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Transform.flip
- Transform
- RenderTransform
- Matrix4
- AlignmentGeometry
- Transform.scale
- Transform.rotate
- Transform.translate
- Image
- Directionality
- FilterQuality
- FlutterLogo

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and compare original/flipped images.
2. Flip an icon horizontally.
3. Flip a widget vertically.
4. Enable both flipX and flipY.
5. Change origin alignment.
6. Compare Transform.flip and negative scaleX.
7. Toggle transformHitTests.
8. Test flip behavior with text and directional icons.
9. Compare Transform.flip with image-specific flipping.
10. Build a mirror preview widget.

================================================================================
*/
