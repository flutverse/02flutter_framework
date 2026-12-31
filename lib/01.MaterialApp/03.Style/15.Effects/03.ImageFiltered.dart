import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ImageFilteredPracticeApp());

class ImageFilteredPracticeApp extends StatelessWidget {
  const ImageFilteredPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ImageFiltered Practice')),
        body: Center(
          child: ImageFiltered(
            imageFilter: ui.ImageFilter.blur(
              sigmaX: 5,
              sigmaY: 5,
            ),
            enabled: true,
            child: Image.network(
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
              width: 260,
              height: 180,
              fit: BoxFit.cover,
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

1. ImageFiltered একটি SingleChildRenderObjectWidget।
2. imageFilter property-তে ImageFilter.blur() দেওয়া হয়েছে।
3. sigmaX horizontal এবং sigmaY vertical blur strength নির্ধারণ করে।
4. enabled true থাকায় child-এর rendered output filter হয়।
5. Image.network child হিসেবে display হয়।
6. ImageFiltered child-এর own output filter করে; পেছনের backdrop নয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – IMAGEFILTERED
================================================================================

📌 ImageFiltered কী?
   - Child widget-এর rendered output-এ ImageFilter apply করে।
   - এটি SingleChildRenderObjectWidget।
   - Underlying RenderObject হলো RenderImageFiltered।

📌 Important behavior:
   1. imageFilter required।
   2. enabled default true।
   3. child optional।
   4. enabled false হলে filter bypass হয় এবং child unfiltered render হয়।
   5. Child-এর layout size পরিবর্তন হয় না; শুধু rendered output filter হয়।
   6. ImageFilter.blur(), dilate(), erode(), matrix(), compose() ইত্যাদি ব্যবহার করা যায়।
   7. ImageFiltered child-এর own output filter করে; BackdropFilter পেছনের already-painted content filter করে।
   8. ImageFilter.blur() expensive হতে পারে; বড় subtree/area filter করার আগে profile করো।
   9. Filter identity হলে enabled false করা performance-এর জন্য উপকারী হতে পারে।

📌 শেখার লক্ষ্য:
   - ImageFilter ও ImageFiltered-এর পার্থক্য বোঝা।
   - Blur/dilate/erode filters apply করা।
   - enabled দিয়ে filter toggle করা।
   - BackdropFilter-এর সঙ্গে পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – IMAGEFILTERED
================================================================================

📌 Constructor:

ImageFiltered({
  Key? key,
  required ImageFilter imageFilter,
  bool enabled = true,
  Widget? child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. imageFilter → ImageFilter
   - Required।
   - Child-এর rendered output-এ apply হওয়া filter।

3. enabled → bool
   - Default true।
   - Filter apply হবে কি না।

4. child → Widget?
   - Filter apply হওয়া child subtree।

================================================================================
🇧🇩 4.1 IMAGEFILTERED – IMPORTANT PROPERTIES
================================================================================

1. imageFilter → ImageFilter
   - Current image filter configuration।

2. enabled → bool
   - Filter operation enable/disable।

3. child → Widget?
   - Child subtree।

================================================================================
🇧🇩 4.2 IMAGEFILTER – COMMON FACTORIES
================================================================================

1. ImageFilter.blur({sigmaX, sigmaY, tileMode, bounds})
   - Gaussian blur।

2. ImageFilter.dilate({radiusX, radiusY})
   - Pixel expansion/dilation।

3. ImageFilter.erode({radiusX, radiusY})
   - Pixel contraction/erosion।

4. ImageFilter.matrix(Float64List matrix4, {filterQuality})
   - Matrix transformation।

5. ImageFilter.compose({required outer, required inner})
   - দুইটি filter compose করে।

6. ImageFilter.shader(FragmentShader shader)
   - FragmentShader দিয়ে custom filter।

📌 বিস্তারিত factory signatures: 13.Shaders/02.ImageFilter.dart।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ImageFilter
   - Raster image filter configuration।

2. RenderImageFiltered
   - ImageFiltered-এর RenderObject implementation।

3. BackdropFilter
   - Child-এর পিছনের content filter করে।

4. ColorFiltered
   - Child-এর color transformation apply করে।

5. ShaderMask
   - Child output-এ Shader blend করে।

6. ClipRect
   - Filtered child-এর paint bounds clip করে।

7. RepaintBoundary
   - Repaint isolation boundary তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Blur

ImageFiltered(
  imageFilter: ui.ImageFilter.blur(
    sigmaX: 10,
    sigmaY: 10,
  ),
  child: const FlutterLogo(size: 120),
);

📌 B. Toggle filter

ImageFiltered(
  imageFilter: ui.ImageFilter.blur(sigmaX: 6, sigmaY: 6),
  enabled: isBlurEnabled,
  child: const MyContent(),
);

📌 C. Dilate

ImageFiltered(
  imageFilter: ui.ImageFilter.dilate(radiusX: 3, radiusY: 3),
  child: const Text('Dilation'),
);

📌 D. Erode

ImageFiltered(
  imageFilter: ui.ImageFilter.erode(radiusX: 3, radiusY: 3),
  child: const Text('Erosion'),
);

📌 E. Compose filters
   - ImageFilter.compose() দিয়ে dilate + blur combine করো।

📌 F. Compare with BackdropFilter
   - ImageFiltered child-এর output filter করে।
   - BackdropFilter child-এর পিছনের painted content filter করে।

📌 G. Performance
   - শুধু child blur দরকার হলে ImageFiltered ব্যবহার করো।
   - BackdropFilter ব্যবহার করে অপ্রয়োজনীয় backdrop capture এড়িয়ে চলো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ImageFiltered
- RenderImageFiltered
- ImageFilter
- BackdropFilter
- ColorFiltered
- ShaderMask
- FragmentShader
- ClipRect
- RepaintBoundary
- CustomPaint

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and compare filtered/unfiltered image.
2. Change sigmaX and sigmaY.
3. Toggle enabled.
4. Apply dilate and erode.
5. Compose two filters.
6. Apply ImageFilter.matrix().
7. Compare ImageFiltered and BackdropFilter.
8. Clip a large filtered child with ClipRect.
9. Profile a large image blur.
10. Build a blur toggle control.

================================================================================
*/
