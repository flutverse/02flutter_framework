import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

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
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ImageFilter Practice')),
        body: Stack(
          fit: StackFit.expand,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.teal.shade200,
                    Colors.teal,
                    Colors.teal.shade900,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            const Center(
              child: Icon(
                Icons.flutter_dash,
                size: 220,
                color: Colors.white54,
              ),
            ),
            Center(
              child: ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                  child: Container(
                    width: 260,
                    height: 150,
                    color: Colors.white24,
                    alignment: Alignment.center,
                    child: const Text(
                      'Blurred backdrop',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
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

1. ImageFilter হলো dart:ui-এর raster image filter abstraction।
2. ImageFilter.blur() Gaussian blur filter তৈরি করে।
3. BackdropFilter existing painted content filter করে, তারপর child paint করে।
4. ClipRect filter-এর affected area child-এর rectangular bounds-এ সীমাবদ্ধ করে।
5. Container-এর translucent color filtered backdrop-এর উপর paint হয়।
6. এখানে filter background content-এ apply হয়; child Text-এ সরাসরি নয়।
7. BackdropFilter-এর বদলে শুধু child blur করতে হলে ImageFiltered বেশি উপযুক্ত।

================================================================================
🇧🇩 3. LEARNING TOPIC – IMAGEFILTER
================================================================================

📌 ImageFilter কী?
   - dart:ui-এর immutable filter object, যা raster image/content-এ effect apply করে।
   - Widget নয়; BackdropFilter, ImageFiltered বা lower-level scene API-তে ব্যবহার হয়।

📌 Main factory constructors:
   1. ImageFilter.blur()
   2. ImageFilter.dilate()
   3. ImageFilter.erode()
   4. ImageFilter.matrix()
   5. ImageFilter.compose()
   6. ImageFilter.shader()

📌 BackdropFilter বনাম ImageFiltered:
   - BackdropFilter: widget-এর আগে paint হওয়া background content filter করে।
   - ImageFiltered: নিজের child-এর output filter করে।
   - শুধু একটি child blur করতে হলে ImageFiltered সাধারণত সহজ ও বেশি efficient।
   - BackdropFilter-এর area parent/ancestor clip দ্বারা সীমাবদ্ধ হয়; clip না থাকলে পুরো screen
     area affect হতে পারে।

📌 Important:
   1. Blur-এর sigmaX/sigmaY blur strength নির্ধারণ করে।
   2. ImageFilter.blur-এর tileMode ও bounds optional।
   3. ImageFilter.matrix-এর matrix4 হলো 16-element Float64List।
   4. ImageFilter.compose inner filter-এর পরে outer filter apply করে।
   5. ImageFilter.shader FragmentShader থেকে filter তৈরি করে।
   6. BackdropFilter-এ filter অথবা filterConfig—ঠিক একটি দিতে হয়।
   7. BackdropFilter blur expensive হতে পারে; filter area clip করো।

📌 শেখার লক্ষ্য:
   - Blur/dilate/erode filter তৈরি করা।
   - Matrix transform ও filter composition বোঝা।
   - BackdropFilter এবং ImageFiltered-এর পার্থক্য বোঝা।
   - Filter bounds ও clipping-এর performance impact বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – IMAGEFILTER
================================================================================

📌 ImageFilter abstract class:
   - dart:ui library-তে সংজ্ঞায়িত।
   - Factory constructors দিয়ে concrete filter তৈরি হয়।

1. ImageFilter.blur({
     double sigmaX = 0.0,
     double sigmaY = 0.0,
     TileMode? tileMode,
     Rect? bounds,
   })
   - Gaussian blur তৈরি করে।
   - sigmaX/sigmaY blur strength।
   - tileMode default null; edge sampling behavior নির্ধারণ করে।
   - bounds default null; optional bounded blur region।

2. ImageFilter.dilate({
     double radiusX = 0.0,
     double radiusY = 0.0,
   })
   - Pixel channel-এর maximum value অনুযায়ী region expand করে।

3. ImageFilter.erode({
     double radiusX = 0.0,
     double radiusY = 0.0,
   })
   - Pixel channel-এর minimum value অনুযায়ী region shrink করে।

4. ImageFilter.matrix(
     Float64List matrix4, {
       FilterQuality filterQuality = FilterQuality.medium,
     }
   )
   - 4×4 transformation matrix দিয়ে image filter তৈরি করে।
   - matrix4-এ ঠিক 16টি value থাকতে হবে।

5. ImageFilter.compose({
     required ImageFilter outer,
     required ImageFilter inner,
   })
   - প্রথমে inner, পরে outer filter apply করে।

6. ImageFilter.shader(
     FragmentShader shader, {
       FilterQuality filterQuality = FilterQuality.none,
     }
   )
   - FragmentShader থেকে image filter তৈরি করে।
   - শুধু Impeller backend-এ supported; অন্য backend-এ UnsupportedError হতে পারে।

7. ImageFilter.isShaderFilterSupported → bool (static getter)
   - Current rendering backend ImageFilter.shader support করে কি না জানায়।

📌 Example matrix:

final identityMatrix = Float64List.fromList([
  1, 0, 0, 0,
  0, 1, 0, 0,
  0, 0, 1, 0,
  0, 0, 0, 1,
]);

final matrixFilter = ImageFilter.matrix(identityMatrix);

================================================================================
🇧🇩 4.1 BACKDROPFILTER – CONSTRUCTOR
================================================================================

BackdropFilter({
  Key? key,
  ImageFilter? filter,
  ImageFilterConfig? filterConfig,
  Widget? child,
  BlendMode blendMode = BlendMode.srcOver,
  bool enabled = true,
  BackdropKey? backdropGroupKey,
})

📌 Exactly one of filter or filterConfig দিতে হবে; দুটো একসঙ্গে বা দুটোই null হলে
   assertion error হয়।

1. filter → ImageFilter?
   - Existing painted backdrop-এ apply হওয়া filter।

2. filterConfig → ImageFilterConfig?
   - Filter configuration object; filter-এর বিকল্প।
   - filter-এর সঙ্গে একসঙ্গে দেওয়া যাবে না।

3. child → Widget?
   - Filtered backdrop-এর উপর paint হওয়া child।

4. blendMode → BlendMode
   - Default BlendMode.srcOver।
   - Filtered backdrop ও child/background surface blend করে।

5. enabled → bool
   - Default true।
   - false হলে backdrop filter operation apply হয় না।

6. backdropGroupKey → BackdropKey?
   - Shared backdrop capture/grouping-এর key।
   - Default null।

📌 BackdropFilter.grouped({
  Key? key,
  ImageFilter? filter,
  ImageFilterConfig? filterConfig,
  Widget? child,
  BlendMode blendMode = BlendMode.srcOver,
  bool enabled = true,
})
   - Nearest BackdropGroup-এর সঙ্গে filter share করে।
   - একাধিক sibling backdrop filter-এর একই backdrop capture reuse করতে পারে।

================================================================================
🇧🇩 4.2 RELATED WIDGETS AND CONFIGURATION
================================================================================

1. ImageFiltered
   - imageFilter → ImageFilter (required)
   - enabled → bool (default true)
   - child → Widget?
   - নিজের child output filter করে।

2. BackdropGroup
   - child → Widget (required)
   - backdropKey → BackdropKey?
   - Grouped BackdropFilter widgets-এর backdrop capture share করতে সাহায্য করে।

3. ClipRect
   - BackdropFilter-এর affected region সীমাবদ্ধ করতে ব্যবহার হয়।

4. ImageFilterConfig
   - BackdropFilter-এর filter configuration object।
   - Supported configuration ও bounded filter option-এর জন্য current API reference দেখো।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ImageFilter
   - Raster image filter abstraction।

2. ImageFilterConfig
   - BackdropFilter filter configuration।

3. BackdropFilter
   - Existing painted backdrop filter করে।

4. BackdropFilter.grouped
   - Nearest BackdropGroup-এর সঙ্গে grouping করে।

5. BackdropGroup
   - একাধিক grouped backdrop filter-এর জন্য shared backdrop establish করে।

6. BackdropKey
   - Backdrop capture identify করে।

7. ImageFiltered
   - Child output filter করে।

8. FragmentShader
   - Programmable fragment shader।

9. TileMode
   - Shader/filter edge sampling behavior।

10. FilterQuality
    - Matrix/shader filter sampling quality।

11. ClipRect
    - Filter region clip করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Blur a child directly

ImageFiltered(
  imageFilter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
  child: const FlutterLogo(size: 160),
);

📌 B. Dilate and erode

final dilateFilter = ImageFilter.dilate(radiusX: 2, radiusY: 2);
final erodeFilter = ImageFilter.erode(radiusX: 2, radiusY: 2);

📌 C. Compose filters

final composed = ImageFilter.compose(
  outer: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
  inner: ImageFilter.dilate(radiusX: 2, radiusY: 2),
);

📌 D. Disable filter

BackdropFilter(
  filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
  enabled: false,
  child: const SizedBox.expand(),
);

📌 E. Group multiple filters

BackdropGroup(
  child: Column(
    children: [
      ClipRect(
        child: BackdropFilter.grouped(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: const SizedBox(height: 100),
        ),
      ),
      ClipRect(
        child: BackdropFilter.grouped(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: const SizedBox(height: 100),
        ),
      ),
    ],
  ),
);

📌 F. Performance:
   - BackdropFilter-কে ClipRect দিয়ে সীমাবদ্ধ করো।
   - শুধু child filter করতে ImageFiltered ব্যবহার করো।
   - Overlapping filters একই BackdropKey share করলে visual result ভুল হতে পারে।
   - Multiple grouped filters-এর filter configuration equivalent রাখো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ImageFilter
- ImageFilterConfig
- BackdropFilter
- BackdropGroup
- BackdropKey
- ImageFiltered
- FragmentShader
- TileMode
- FilterQuality
- ClipRect
- BlendMode
- SceneBuilder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the backdrop blur example.
2. Change sigmaX and sigmaY independently.
3. Add ImageFiltered and compare it with BackdropFilter.
4. Try dilate and erode filters.
5. Compose two filters.
6. Build an identity matrix with Float64List.
7. Use ImageFilter.matrix().
8. Use BackdropFilter.enabled false/true.
9. Group multiple filters with BackdropGroup.
10. Compare performance with and without ClipRect.

================================================================================
*/
