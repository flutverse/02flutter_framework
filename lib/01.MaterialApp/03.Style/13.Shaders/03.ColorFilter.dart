import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ColorFilterPracticeApp());

class ColorFilterPracticeApp extends StatelessWidget {
  const ColorFilterPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ColorFilter Practice')),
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

1. ColorFilter হলো dart:ui-এর immutable color transformation configuration।
2. ColorFilter.mode() source color ও BlendMode দিয়ে filter তৈরি করে।
3. ColorFiltered widget child-এর painted output-এ filter apply করে।
4. BlendMode.srcATop source tint ও destination image pixel combine করে।
5. ColorFilter নিজে Widget নয়; ColorFiltered বা Paint.colorFilter-এ ব্যবহার হয়।
6. ColorFilter ও ImageFilter আলাদা: প্রথমটি color values পরিবর্তন করে, দ্বিতীয়টি raster image
   processing/geometry effects apply করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – COLORFILTER
================================================================================

📌 ColorFilter কী?
   - Shape draw বা layer compositing-এর সময় color transformation describe করে।
   - এটি dart:ui-এর immutable class।
   - Paint.colorFilter এবং ColorFiltered widget-এর মাধ্যমে apply করা যায়।

📌 Available constructors:
   1. mode: একটি source Color ও BlendMode ব্যবহার করে।
   2. matrix: 4x5 color transformation matrix ব্যবহার করে।
   3. linearToSrgbGamma: RGB channel-এ sRGB gamma curve apply করে।
   4. srgbToLinearGamma: sRGB gamma curve-এর inverse apply করে।
   5. saturation: RGB channel-এর saturation পরিবর্তন করে।

📌 Important:
   - ColorFilter.matrix() একটি 20-element List<double> নেয়।
   - Matrix row-major 4x5 format।
   - ColorFilter.mode() source color ও destination layer color blend করে।
   - ColorFiltered child-এর layout size পরিবর্তন করে না।
   - Paint.colorFilter Canvas drawing-এর সময় filter apply করে।
   - BackdropFilter ImageFilter নেয়; ColorFilter নয়।

📌 শেখার লক্ষ্য:
   - ColorFilter.mode() ও BlendMode ব্যবহার করা।
   - Matrix দিয়ে grayscale/invert/tint তৈরি করা।
   - Saturation ও gamma filters বোঝা।
   - ColorFiltered ও Paint.colorFilter-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – COLORFILTER
================================================================================

📌 A. ColorFilter.mode()

const ColorFilter.mode(
  Color color,
  BlendMode blendMode,
)

1. color → Color
   - Source color।

2. blendMode → BlendMode
   - Source color ও destination pixel কীভাবে combine হবে তা নির্ধারণ করে।

📌 B. ColorFilter.matrix()

const ColorFilter.matrix(List<double> matrix)

1. matrix → List<double>
   - Required 20 values।
   - 4x5 row-major color transformation matrix।
   - RGB ও alpha channel-এর output নির্ধারণ করে।

📌 C. ColorFilter.linearToSrgbGamma()

const ColorFilter.linearToSrgbGamma()

   - RGB channel-এ linear-to-sRGB gamma conversion apply করে।

📌 D. ColorFilter.srgbToLinearGamma()

const ColorFilter.srgbToLinearGamma()

   - sRGB-to-linear gamma conversion apply করে।

📌 E. ColorFilter.saturation()

ColorFilter.saturation(double saturation)

   - RGB saturation নির্ধারণ করে।
   - 0.0 = grayscale।
   - 1.0 = original saturation।
   - 1.0-এর বেশি = increased saturation।

================================================================================
🇧🇩 4.1 COLORFILTER – PROPERTIES
================================================================================

1. debugShortDescription → String
   - Composite ImageFilter-এর debug description।

2. hashCode → int
   - Object hash code।

3. runtimeType → Type
   - Runtime type।

📌 ColorFilter-এর matrix/mode values-এর জন্য public getter নেই; filter immutable।

================================================================================
🇧🇩 4.2 COLORFILTER – MATRIX FORMAT
================================================================================

📌 4x5 matrix-এর row order:

| Output channel | Coefficients |
|---|---|
| Red | R, G, B, A, Offset |
| Green | R, G, B, A, Offset |
| Blue | R, G, B, A, Offset |
| Alpha | R, G, B, A, Offset |

📌 Grayscale example:

const ColorFilter.matrix([
  0.2126, 0.7152, 0.0722, 0, 0,
  0.2126, 0.7152, 0.0722, 0, 0,
  0.2126, 0.7152, 0.0722, 0, 0,
  0,      0,      0,      1, 0,
]);

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ColorFiltered
   - Child widget-এর উপর ColorFilter apply করে।

2. Paint.colorFilter
   - Canvas drawing-এর সময় color filter apply করে।

3. BlendMode
   - Source ও destination pixel blending operation।

4. ImageFilter
   - Blur, dilate, erode ও matrix image filter।

5. BackdropFilter
   - Backdrop-এর উপর ImageFilter apply করে।

6. ShaderMask
   - Child output-এ Shader blend করে।

7. Color
   - RGBA color value।

8. RenderColorFiltered
   - ColorFiltered-এর RenderObject implementation।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Mode filter

const ColorFilter.mode(
  Colors.teal,
  BlendMode.srcATop,
);

📌 B. Grayscale

const ColorFilter.matrix([
  0.2126, 0.7152, 0.0722, 0, 0,
  0.2126, 0.7152, 0.0722, 0, 0,
  0.2126, 0.7152, 0.0722, 0, 0,
  0, 0, 0, 1, 0,
]);

📌 C. Invert RGB

const ColorFilter.matrix([
  -1, 0, 0, 0, 255,
  0, -1, 0, 0, 255,
  0, 0, -1, 0, 255,
  0, 0, 0, 1, 0,
]);

📌 D. Saturation

ColorFilter.saturation(0.0); // Grayscale
ColorFilter.saturation(1.0); // Original
ColorFilter.saturation(1.8); // More saturated

📌 E. Gamma conversion

const ColorFilter.linearToSrgbGamma();
const ColorFilter.srgbToLinearGamma();

📌 F. Apply to Canvas Paint

final paint = Paint()
  ..colorFilter = const ColorFilter.mode(
    Colors.teal,
    BlendMode.srcATop,
  );

📌 G. Combine with ImageFiltered
   - ColorFiltered ও ImageFiltered nested করে color transform ও blur একসঙ্গে পরীক্ষা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ColorFilter
- ColorFiltered
- RenderColorFiltered
- Paint
- BlendMode
- Color
- ImageFilter
- ImageFiltered
- BackdropFilter
- ShaderMask
- Canvas

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Apply ColorFilter.mode() to an image.
2. Compare BlendMode.srcIn, srcATop and modulate.
3. Create a grayscale matrix filter.
4. Create an invert-color matrix.
5. Change matrix offset values.
6. Compare saturation 0.0, 1.0 and 2.0.
7. Apply linearToSrgbGamma().
8. Apply srgbToLinearGamma().
9. Use Paint.colorFilter in CustomPainter.
10. Combine ColorFiltered and ImageFiltered.

================================================================================
*/
