import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ImageFilterPracticeApp());

class ImageFilterPracticeApp extends StatelessWidget {
  const ImageFilterPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ImageFilter Practice')),
        body: Center(
          child: ImageFiltered(
            imageFilter: ui.ImageFilter.blur(
              sigmaX: 4,
              sigmaY: 4,
            ),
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

1. ImageFilter হলো dart:ui-এর raster image filter class।
2. ImageFilter.blur() Gaussian blur filter তৈরি করে।
3. sigmaX horizontal blur এবং sigmaY vertical blur নির্ধারণ করে।
4. ImageFiltered widget filter-টি child-এর rendered output-এ apply করে।
5. ImageFilter নিজে Widget নয়; ImageFiltered/BackdropFilter-এর মতো widget এটি ব্যবহার করে।
6. ImageFiltered child-এর নিজস্ব output filter করে; BackdropFilter পেছনের already-painted content filter করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – IMAGEFILTER
================================================================================

📌 ImageFilter কী?
   - Raster image/rendered content-এর উপর filter operation describe করে।
   - এটি dart:ui-এর abstract class।
   - Blur, dilation, erosion, matrix transform, shader ও filter composition support করে।

📌 কোথায় ব্যবহার হয়?
   - ImageFiltered: Child-এর rendered output filter করে।
   - BackdropFilter: Child-এর পিছনের already-painted content filter করে।
   - SceneBuilder: Low-level layer filter API।

📌 Available filter types:
   1. blur: Gaussian blur।
   2. dilate: Pixel channel values local maximum-এর দিকে expand করে।
   3. erode: Pixel channel values local minimum-এর দিকে shrink করে।
   4. matrix: ImageFilter-এর matrix transformation।
   5. compose: একাধিক filter compose করে।
   6. shader: FragmentShader দিয়ে custom image filter।

📌 Important:
   - ImageFilter abstract; direct constructor নেই।
   - Factory constructors দিয়ে concrete filter তৈরি হয়।
   - Blur sigma logical pixel unit-এ।
   - ImageFilter.matrix-এর matrix হলো Float64List 4x4 transform data।
   - ImageFilter.shader support backend/platform অনুযায়ী নির্ভর করতে পারে।
   - Filter area ও offscreen rendering performance cost বাড়াতে পারে।

📌 শেখার লক্ষ্য:
   - ImageFilter factory methods বোঝা।
   - ImageFiltered ও BackdropFilter-এর পার্থক্য বোঝা।
   - Blur/dilate/erode/matrix filters ব্যবহার করা।
   - Multiple filter compose করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – IMAGEFILTER
================================================================================

📌 A. ImageFilter.blur()

ImageFilter.blur({
  double sigmaX = 0.0,
  double sigmaY = 0.0,
  TileMode? tileMode,
  Rect? bounds,
})

1. sigmaX → double
   - Default 0.0।
   - Horizontal Gaussian blur sigma।

2. sigmaY → double
   - Default 0.0।
   - Vertical Gaussian blur sigma।

3. tileMode → TileMode?
   - Blur edge-এর বাইরে sampling behavior।

4. bounds → Rect?
   - Optional filter bounds।

📌 B. ImageFilter.dilate()

ImageFilter.dilate({
  double radiusX = 0.0,
  double radiusY = 0.0,
})

   - Pixel channel values-এর local maximum অনুযায়ী dilation effect।

📌 C. ImageFilter.erode()

ImageFilter.erode({
  double radiusX = 0.0,
  double radiusY = 0.0,
})

   - Pixel channel values-এর local minimum অনুযায়ী erosion effect।

📌 D. ImageFilter.matrix()

ImageFilter.matrix(
  Float64List matrix4, {
  FilterQuality filterQuality = FilterQuality.medium,
})

   - Image content-এ 4x4 matrix transformation apply করে।
   - FilterQuality resampling quality নির্ধারণ করে।

📌 E. ImageFilter.compose()

ImageFilter.compose({
  required ImageFilter outer,
  required ImageFilter inner,
})

   - Inner filter-এর output-এর উপর outer filter apply করে।

📌 F. ImageFilter.shader()

ImageFilter.shader(FragmentShader shader)

   - FragmentShader দিয়ে custom image filter তৈরি করে।
   - Current rendering backend-এ shader image filter support থাকতে হবে।

================================================================================
🇧🇩 4.1 IMAGEFILTER – PROPERTIES
================================================================================

1. debugShortDescription → String
   - Composite filter-এর debug description।

2. ImageFilter.isShaderFilterSupported → bool
   - Current backend shader image filter support করে কি না।

📌 ImageFilter-এর factory configuration-এর জন্য সাধারণ public getters নেই; filter object
   immutable।

================================================================================
🇧🇩 4.2 IMAGEFILTER – RELATED WIDGETS
================================================================================

📌 A. ImageFiltered

ImageFiltered({
  Key? key,
  required ImageFilter imageFilter,
  bool enabled = true,
  Widget? child,
})

   - Child-এর rendered output filter করে।

📌 B. BackdropFilter

BackdropFilter({
  Key? key,
  required ImageFilter filter,
  BlendMode blendMode = BlendMode.srcOver,
  Widget? child,
  BackdropKey? backdropGroupKey,
})

   - Child-এর পেছনে already-painted content filter করে।
   - Detailed API পরের BackdropFilter lesson-এ।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ImageFiltered
   - Child content-এ ImageFilter apply করে।

2. BackdropFilter
   - Backdrop content filter করে।

3. ColorFilter
   - Color transformation; ImageFilter-এর থেকে আলাদা।

4. FragmentShader
   - Custom shader code execute করে।

5. TileMode
   - Blur edge sampling mode।

6. FilterQuality
   - Matrix filter resampling quality।

7. SceneBuilder
   - Low-level image/backdrop filter layer তৈরি করে।

8. ShaderMask
   - Child pixels-এ Shader blend করে; ImageFilter নয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Blur child

ImageFiltered(
  imageFilter: ui.ImageFilter.blur(
    sigmaX: 8,
    sigmaY: 8,
  ),
  child: Image.asset('assets/images/photo.jpg'),
);

📌 B. Dilate

ImageFiltered(
  imageFilter: ui.ImageFilter.dilate(
    radiusX: 4,
    radiusY: 4,
  ),
  child: const Text('Dilation'),
);

📌 C. Erode

ImageFiltered(
  imageFilter: ui.ImageFilter.erode(
    radiusX: 4,
    radiusY: 4,
  ),
  child: const Text('Erosion'),
);

📌 D. Compose filters

final filter = ui.ImageFilter.compose(
  outer: ui.ImageFilter.blur(sigmaX: 4, sigmaY: 4),
  inner: ui.ImageFilter.dilate(radiusX: 2, radiusY: 2),
);

📌 E. Matrix filter
   - Float64List.fromList() দিয়ে 4x4 matrix data তৈরি করো।
   - ImageFilter.matrix() ব্যবহার করে transform/filter পরীক্ষা করো।

📌 F. Shader filter
   - FragmentShader তৈরি করে ImageFilter.shader() ব্যবহার করো।
   - Backend support check করতে ImageFilter.isShaderFilterSupported দেখো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ImageFilter
- ImageFiltered
- BackdropFilter
- ColorFilter
- FragmentShader
- Shader
- TileMode
- FilterQuality
- SceneBuilder
- Image
- ui.Image

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Apply horizontal and vertical blur.
2. Compare sigmaX and sigmaY.
3. Use different TileMode values for blur.
4. Apply dilate and erode to an image.
5. Compose two ImageFilters.
6. Apply ImageFilter.matrix().
7. Compare ImageFiltered and BackdropFilter.
8. Check shader filter support.
9. Profile blur on a large child.
10. Build a blurred image card with a readable foreground label.

================================================================================
*/
