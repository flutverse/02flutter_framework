import 'dart:ui' show BlendMode, ColorFilter;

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
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: ColorFilteredPage(),
    );
  }
}

class ColorFilteredPage extends StatefulWidget {
  const ColorFilteredPage({super.key});

  @override
  State<ColorFilteredPage> createState() => _ColorFilteredPageState();
}

class _ColorFilteredPageState extends State<ColorFilteredPage> {
  bool _grayscale = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ColorFiltered Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ColorFiltered(
              colorFilter: _grayscale
                  ? const ColorFilter.mode(Colors.grey, BlendMode.saturation)
                  : const ColorFilter.mode(Colors.white, BlendMode.dst),
              child: Container(
                width: 240,
                height: 140,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.teal.shade200, Colors.teal, Colors.teal.shade900],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'ColorFiltered',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),
            const SizedBox(height: 20),
            SwitchListTile(
              title: const Text('Grayscale'),
              value: _grayscale,
              onChanged: (value) => setState(() => _grayscale = value),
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

1. ColorFiltered একটি SingleChildRenderObjectWidget।
2. colorFilter property-তে ColorFilter.mode() দেওয়া হয়েছে।
3. BlendMode.saturation এবং grey source color grayscale effect তৈরি করে।
4. SwitchListTile state পরিবর্তন করে filter enable/disable করে।
5. BlendMode.dst destination unchanged রাখে; তাই filter source effect দেখা যায় না।
6. ColorFiltered child output-এর color filter করে; backdrop filter করে না।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – COLORFILTERED
================================================================================

📌 ColorFiltered কী?
   - Child subtree-এর rendered output-এ ColorFilter apply করে।
   - এটি SingleChildRenderObjectWidget।
   - Underlying RenderObject হলো RenderColorFiltered।

📌 Important behavior:
   1. colorFilter required।
   2. child optional।
   3. ColorFilter.mode() একটি Color ও BlendMode combine করে।
   4. ColorFilter.matrix() 4×5 color transformation matrix ব্যবহার করে।
   5. ColorFilter.saturation() saturation adjust করে।
   6. ColorFilter.linearToSrgbGamma()/srgbToLinearGamma() gamma conversion করে।
   7. ColorFiltered child output filter করে; previously painted backdrop নয়।
   8. Filter পুরো child subtree-তে apply হয়।
   9. শুধু Color alpha change করতে Color.withValues(alpha: ...) বেশি efficient।
   10. ColorFiltered নিজে animation চালায় না; state বা AnimatedBuilder দিয়ে update করো।

📌 শেখার লক্ষ্য:
   - ColorFilter factory constructors বোঝা।
   - BlendMode-এর প্রভাব বোঝা।
   - Color matrix তৈরি করা।
   - ColorFiltered ও ImageFiltered-এর পার্থক্য বোঝা।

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
   - Child output-এর color transformation/filter।

3. child → Widget?
   - Filter apply হওয়া child subtree।

📌 ColorFiltered-এর নিজস্ব public methods নেই।

================================================================================
🇧🇩 4.1 COLORFILTER – FACTORY CONSTRUCTORS
================================================================================

1. ColorFilter.mode(Color color, BlendMode blendMode)
   - Color ও BlendMode দিয়ে color filter তৈরি করে।

2. ColorFilter.matrix(List<double> matrix)
   - 4×5 matrix দিয়ে RGBA color transformation করে।
   - Matrix-এ 20টি value থাকতে হবে।

3. ColorFilter.saturation(double saturation)
   - Saturation-based color filter তৈরি করে।
   - 0.0 grayscale; 1.0 original saturation।

4. ColorFilter.linearToSrgbGamma()
   - Linear color space থেকে sRGB gamma conversion।

5. ColorFilter.srgbToLinearGamma()
   - sRGB gamma থেকে linear color conversion।

📌 ColorFilter নিজস্ব compose constructor দেয় না।
   - ColorFilter implements ImageFilter; ImageFilter.compose() দিয়ে ColorFilter
     অন্য ImageFilter-এর সঙ্গে compose করা যায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ColorFilter
   - ColorFiltered-এর required filter object।

2. BlendMode
   - Source/destination color blending operation।

3. Color
   - Filter mode-এর source color।

4. ImageFiltered
   - Child output-এ ImageFilter apply করে।

5. BackdropFilter
   - Previously painted backdrop filter করে।

6. ImageFilter
   - Blur, dilate, erode, matrix ও shader image filters।

7. RenderColorFiltered
   - ColorFiltered-এর RenderObject implementation।

8. Color.withValues()
   - Color-এর alpha/RGBA channel পরিবর্তন করে।

9. Paint
   - Lower-level drawing color/filter configuration।

10. CustomPaint
    - Custom canvas drawing।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Grayscale

ColorFiltered(
  colorFilter: const ColorFilter.mode(
    Colors.grey,
    BlendMode.saturation,
  ),
  child: const FlutterLogo(size: 140),
);

📌 B. Color matrix

const grayscaleMatrix = <double>[
  0.2126, 0.7152, 0.0722, 0, 0,
  0.2126, 0.7152, 0.0722, 0, 0,
  0.2126, 0.7152, 0.0722, 0, 0,
  0,      0,      0,      1, 0,
];

ColorFiltered(
  colorFilter: const ColorFilter.matrix(grayscaleMatrix),
  child: const FlutterLogo(size: 140),
);

📌 C. Gamma conversion

ColorFiltered(
  colorFilter: ColorFilter.linearToSrgbGamma(),
  child: const FlutterLogo(size: 140),
);

📌 D. Compose filters

ImageFiltered(
  imageFilter: ImageFilter.compose(
    outer: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
    inner: ColorFilter.saturation(0.4),
  ),
  child: const FlutterLogo(size: 140),
);

📌 E. Performance
   - Filter only the subtree that needs it।
   - Avoid repeatedly creating expensive matrix/list objects in build.
   - For simple opacity/color changes, use Color/Color.withValues where possible।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ColorFiltered
- RenderColorFiltered
- ColorFilter
- BlendMode
- Color
- ImageFiltered
- ImageFilter
- BackdropFilter
- Paint
- CustomPaint

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and toggle grayscale.
2. Compare BlendMode.saturation and BlendMode.color.
3. Create a 20-value grayscale color matrix.
4. Adjust saturation to 0.0, 0.5 and 1.0.
5. Try linearToSrgbGamma and srgbToLinearGamma.
6. Compose two ColorFilter instances.
7. Compare ColorFiltered and ImageFiltered.
8. Apply filter to an Image widget.
9. Apply filter to a complex subtree and profile it.
10. Explain why ColorFiltered does not filter the backdrop.

================================================================================
*/
