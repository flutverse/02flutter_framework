import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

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
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: ImageFilteredPage(),
    );
  }
}

class ImageFilteredPage extends StatefulWidget {
  const ImageFilteredPage({super.key});

  @override
  State<ImageFilteredPage> createState() => _ImageFilteredPageState();
}

class _ImageFilteredPageState extends State<ImageFilteredPage> {
  double _sigma = 4;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ImageFiltered Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ImageFiltered(
              imageFilter: ImageFilter.blur(
                sigmaX: _sigma,
                sigmaY: _sigma,
              ),
              enabled: true,
              child: Container(
                width: 240,
                height: 140,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.teal.shade200, Colors.teal.shade900],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Filtered child',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text('Blur sigma: ${_sigma.toStringAsFixed(1)}'),
            Slider(
              value: _sigma,
              min: 0,
              max: 12,
              onChanged: (value) => setState(() => _sigma = value),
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

1. ImageFiltered একটি SingleChildRenderObjectWidget।
2. imageFilter property-তে ImageFilter.blur() দেওয়া হয়েছে।
3. sigmaX ও sigmaY horizontal/vertical blur strength নির্ধারণ করে।
4. enabled true হলে child output filter হয়।
5. Slider setState() দিয়ে blur sigma পরিবর্তন করে।
6. ImageFiltered নিজের child output filter করে; পেছনের sibling/background নয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – IMAGEFILTERED
================================================================================

📌 ImageFiltered কী?
   - Child subtree-এর rendered output-এ ImageFilter apply করে।
   - এটি SingleChildRenderObjectWidget।
   - Underlying RenderObject হলো RenderImageFiltered।

📌 Important behavior:
   1. imageFilter required।
   2. enabled default true।
   3. child optional।
   4. enabled false হলে child filter ছাড়া paint হয়।
   5. Blur/dilate/erode/matrix/composed filter ব্যবহার করা যায়।
   6. ImageFiltered শুধু নিজের child output filter করে।
   7. BackdropFilter-এর মতো আগে paint হওয়া backdrop filter করে না।
   8. ImageFilter.blur sigma 0 হলে effective blur নেই।
   9. একই filter config reuse করলে unnecessary object creation কমে।
   10. Child-only filter-এর জন্য ImageFiltered সাধারণত BackdropFilter-এর চেয়ে উপযুক্ত।

📌 শেখার লক্ষ্য:
   - ImageFiltered-এর purpose বোঝা।
   - ImageFilter factory ব্যবহার করা।
   - enabled toggle করা।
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
   - Child output-এ apply হওয়া filter object।

3. enabled → bool
   - Default true।
   - Filter operation চালু/বন্ধ করে।

4. child → Widget?
   - Filter apply হওয়া child subtree।

📌 ImageFiltered-এর নিজস্ব public methods নেই।

================================================================================
🇧🇩 4.1 IMAGEFILTER – COMMON FACTORY CONSTRUCTORS
================================================================================

1. ImageFilter.blur({double sigmaX = 0.0, double sigmaY = 0.0, TileMode? tileMode, Rect? bounds})
   - Gaussian blur।

2. ImageFilter.dilate({double radiusX = 0.0, double radiusY = 0.0})
   - Pixel region expand করে।

3. ImageFilter.erode({double radiusX = 0.0, double radiusY = 0.0})
   - Pixel region shrink করে।

4. ImageFilter.matrix(Float64List matrix4, {FilterQuality filterQuality = FilterQuality.medium})
   - Matrix transformation filter।

5. ImageFilter.compose({required ImageFilter outer, required ImageFilter inner})
   - Inner-এর পরে outer filter apply করে।

6. ImageFilter.shader(FragmentShader shader, {FilterQuality filterQuality = FilterQuality.none})
   - Fragment shader-based image filter।

📌 ImageFilter-এর পূর্ণ constructor reference 13.Shaders/02.ImageFilter lesson-এ রাখা হয়েছে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ImageFilter
   - ImageFiltered-এর required filter object।

2. RenderImageFiltered
   - ImageFiltered-এর RenderObject implementation।

3. BackdropFilter
   - আগে paint হওয়া backdrop filter করে।

4. FragmentShader
   - Programmable fragment shader।

5. CustomPaint
   - Custom drawing ও shader rendering।

6. ClipRect
   - Filter region clip করে।

7. ColorFiltered
   - Child output-এ ColorFilter apply করে।

8. Opacity
   - Child output-এর opacity control করে।

9. Image
   - Image widget।

10. Shader
    - dart:ui shader base class।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Disable filter

ImageFiltered(
  imageFilter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
  enabled: false,
  child: const FlutterLogo(size: 120),
);

📌 B. Dilate filter

ImageFiltered(
  imageFilter: ImageFilter.dilate(radiusX: 3, radiusY: 3),
  child: const FlutterLogo(size: 120),
);

📌 C. Erode filter

ImageFiltered(
  imageFilter: ImageFilter.erode(radiusX: 3, radiusY: 3),
  child: const FlutterLogo(size: 120),
);

📌 D. Compose filters

ImageFiltered(
  imageFilter: ImageFilter.compose(
    outer: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
    inner: ImageFilter.dilate(radiusX: 2, radiusY: 2),
  ),
  child: const FlutterLogo(size: 120),
);

📌 E. Compare with BackdropFilter
   - ImageFiltered: child output filter।
   - BackdropFilter: previously painted backdrop filter।
   - Same ImageFilter object type দুই widget-এ ব্যবহার হতে পারে।

📌 F. Performance
   - Only filter what needs filtering।
   - Large child surfaces ও high blur sigma rendering cost বাড়াতে পারে।
   - enabled false করে filter cost বাদ দেওয়া যায়।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ImageFiltered
- RenderImageFiltered
- ImageFilter
- BackdropFilter
- ColorFiltered
- FragmentShader
- CustomPaint
- ClipRect
- Opacity
- Shader

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and change blur sigma.
2. Compare sigma 0, 4 and 12.
3. Toggle enabled true/false.
4. Try dilate and erode.
5. Compose blur with dilate.
6. Use ImageFiltered around an Image widget.
7. Compare ImageFiltered with BackdropFilter.
8. Use a fragment shader-based ImageFilter.
9. Profile a large child with high blur sigma.
10. Explain why ImageFiltered is preferable for child-only effects.

================================================================================
*/
