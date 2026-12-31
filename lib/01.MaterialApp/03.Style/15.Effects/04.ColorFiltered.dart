import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ColorFilteredPracticeApp());

class ColorFilteredPracticeApp extends StatelessWidget {
  const ColorFilteredPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ColorFiltered Practice')),
        body: Center(
          child: ColorFiltered(
            colorFilter: const ColorFilter.mode(
              Colors.teal,
              BlendMode.srcATop,
            ),
            child: Image.network(
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
              width: 240,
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

1. ColorFiltered একটি SingleChildRenderObjectWidget।
2. colorFilter required; এখানে ColorFilter.mode() ব্যবহার করা হয়েছে।
3. BlendMode.srcATop source tint ও destination image pixel combine করে।
4. Image.network child হিসেবে display হয়।
5. ColorFiltered পুরো child subtree-এর rendered colors transform করে।
6. Child-এর layout size অপরিবর্তিত থাকে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – COLORFILTERED
================================================================================

📌 ColorFiltered কী?
   - Child widget subtree-এর rendered colors-এ ColorFilter apply করে।
   - এটি SingleChildRenderObjectWidget।
   - Underlying RenderObject হলো RenderColorFiltered।

📌 Important behavior:
   1. colorFilter required।
   2. child optional।
   3. ColorFiltered child-এর layout size পরিবর্তন করে না।
   4. ColorFilter.mode(), matrix(), saturation(), gamma filters ব্যবহার করা যায়।
   5. BlendMode source/destination colors কীভাবে combine হবে তা নির্ধারণ করে।
   6. এটি ImageFilter-এর মতো blur/geometry filter নয়।
   7. ColorFiltered child subtree-এর paint output filter করে।
   8. শুধু একটি background Color-এর alpha/tint বদলাতে Container color/Color.withValues() যথেষ্ট হতে পারে।

📌 ColorFiltered বনাম ShaderMask:
   - ColorFiltered: ColorFilter দিয়ে color transformation।
   - ShaderMask: Shader ও BlendMode দিয়ে child output mask/blend।

📌 শেখার লক্ষ্য:
   - ColorFilter apply করা।
   - BlendMode-এর প্রভাব বোঝা।
   - ColorFiltered ও ImageFiltered-এর পার্থক্য বোঝা।
   - Image/text/icon-এর color effects তৈরি করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – COLORFILTERED
================================================================================

📌 Constructor:

ColorFiltered({
  Key? key,
  required ColorFilter colorFilter,
  Widget? child,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. colorFilter → ColorFilter
   - Required।
   - Child-এর rendered color output transform করে।

3. child → Widget?
   - Filter apply হওয়া child subtree।

================================================================================
🇧🇩 4.1 COLORFILTERED – IMPORTANT PROPERTIES
================================================================================

1. colorFilter → ColorFilter
   - Current color transformation।

2. child → Widget?
   - Child subtree।

================================================================================
🇧🇩 4.2 COLORFILTER – COMMON FACTORIES
================================================================================

1. ColorFilter.mode(Color color, BlendMode blendMode)
   - Source color ও blend operation দিয়ে filter।

2. ColorFilter.matrix(List<double> matrix)
   - 4x5 color transformation matrix।

3. ColorFilter.saturation(double saturation)
   - Color saturation পরিবর্তন করে।

4. ColorFilter.linearToSrgbGamma()
   - Linear-to-sRGB gamma conversion।

5. ColorFilter.srgbToLinearGamma()
   - sRGB-to-linear gamma conversion।

📌 বিস্তারিত factory signatures: 13.Shaders/03.ColorFilter.dart।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ColorFilter
   - Color transformation configuration।

2. RenderColorFiltered
   - ColorFiltered-এর RenderObject implementation।

3. BlendMode
   - Source/destination pixel compositing operation।

4. ImageFiltered
   - Child output-এ ImageFilter apply করে।

5. BackdropFilter
   - Backdrop content filter করে।

6. ShaderMask
   - Child output-এ Shader blend করে।

7. Opacity
   - Child subtree visual opacity পরিবর্তন করে।

8. Paint.colorFilter
   - Canvas drawing-এর সময় color filter apply করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Grayscale image

ColorFiltered(
  colorFilter: const ColorFilter.matrix([
    0.2126, 0.7152, 0.0722, 0, 0,
    0.2126, 0.7152, 0.0722, 0, 0,
    0.2126, 0.7152, 0.0722, 0, 0,
    0, 0, 0, 1, 0,
  ]),
  child: Image.asset('assets/images/photo.jpg'),
);

📌 B. Saturation

ColorFiltered(
  colorFilter: const ColorFilter.saturation(0),
  child: const FlutterLogo(size: 120),
);

📌 C. Tint with mode

ColorFiltered(
  colorFilter: const ColorFilter.mode(
    Colors.teal,
    BlendMode.srcATop,
  ),
  child: const Icon(Icons.favorite, size: 100),
);

📌 D. Compare BlendMode
   - srcIn, srcATop, color, modulate ও screen compare করো।

📌 E. Combine filters
   - ColorFiltered ও ImageFiltered nested করে color effect + blur তৈরি করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ColorFiltered
- RenderColorFiltered
- ColorFilter
- BlendMode
- ImageFiltered
- BackdropFilter
- ShaderMask
- Opacity
- Paint
- FlutterLogo
- Image

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and compare original/filtered image.
2. Apply a grayscale matrix.
3. Change saturation to 0, 1 and 2.
4. Apply ColorFilter.mode() with different BlendMode values.
5. Tint an Icon and an Image.
6. Compare ColorFiltered with ShaderMask.
7. Compare ColorFiltered with ImageFiltered.
8. Apply color filtering to a subtree with multiple children.
9. Use Paint.colorFilter in CustomPainter.
10. Build a photo filter preview with selectable color effects.

================================================================================
*/
