import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const DecorationImagePracticeApp());

class DecorationImagePracticeApp extends StatelessWidget {
  const DecorationImagePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('DecorationImage Practice')),
        body: Center(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: Colors.teal.shade100,
              borderRadius: BorderRadius.circular(20),
              image: const DecorationImage(
                image: NetworkImage(
                  'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
                ),
                fit: BoxFit.cover,
                alignment: Alignment.center,
              ),
            ),
            child: const SizedBox(
              width: 280,
              height: 200,
              child: Center(
                child: Text(
                  'DecorationImage',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        color: Colors.black54,
                        blurRadius: 4,
                        offset: Offset(1, 2),
                      ),
                    ],
                  ),
                ),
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

1. DecorationImage image parameter-এ NetworkImage দেওয়া হয়েছে।
2. BoxDecoration.image image-টিকে box background-এর উপর paint করে।
3. fit: BoxFit.cover image-কে box পূর্ণ করার মতো scale/crop করে।
4. alignment: Alignment.center image crop/position-এর কেন্দ্র নির্ধারণ করে।
5. borderRadius rounded corner দেয় এবং BoxDecoration-এর image সেই radius অনুযায়ী
   clip হয়।
6. SizedBox decoration-এর নির্দিষ্ট width/height দেয়।
7. Child Text image-এর উপর foreground content হিসেবে দেখায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – DECORATIONIMAGE
================================================================================

📌 DecorationImage কী?
   - BoxDecoration বা ShapeDecoration-এর ভিতরে ImageProvider থেকে image paint করার
     immutable configuration class।
   - এটি Widget নয়।
   - Image.asset/Image.network-এর মতো সরাসরি widget তৈরি করে না; Decoration-এর painter
     image resolve ও paint করে।

📌 ImageProvider sources:
   - AssetImage: App asset image।
   - NetworkImage: Internet URL থেকে image।
   - FileImage: Local file থেকে image।
   - MemoryImage: Uint8List memory data থেকে image।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. image required।
   2. fit null হলে image paint-এর default fitting behavior ব্যবহার হয়।
   3. alignment default Alignment.center।
   4. repeat default ImageRepeat.noRepeat।
   5. matchTextDirection default false।
   6. scale default 1.0।
   7. opacity default 1.0।
   8. filterQuality default FilterQuality.medium।
   9. invertColors ও isAntiAlias default false।
   10. centerSlice nine-patch image scaling-এর জন্য।
   11. colorFilter image paint করার আগে color effect প্রয়োগ করে।
   12. onError image load failure handle করতে পারে।
   13. BoxDecoration borderRadius/circle shape অনুযায়ী image clipping করে।

📌 শেখার লক্ষ্য:
   - ImageProvider ও DecorationImage-এর সম্পর্ক বোঝা।
   - BoxFit ও Alignment ব্যবহার করা।
   - Repeat, centerSlice ও colorFilter configure করা।
   - Image loading/error ও rendering quality বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – DECORATIONIMAGE
================================================================================

const DecorationImage({
  required ImageProvider<Object> image,
  ImageProvider<Object>? placeholder,
  ImageErrorListener? onError,
  ColorFilter? colorFilter,
  BoxFit? fit,
  AlignmentGeometry alignment = Alignment.center,
  Rect? centerSlice,
  ImageRepeat repeat = ImageRepeat.noRepeat,
  bool matchTextDirection = false,
  double scale = 1.0,
  double opacity = 1.0,
  FilterQuality filterQuality = FilterQuality.medium,
  bool invertColors = false,
  bool isAntiAlias = false,
})

📌 Constructor Parameters:

1. image → ImageProvider<Object>
   - Required।
   - Main image source provider; AssetImage/NetworkImage/FileImage/MemoryImage ব্যবহার হয়।

2. placeholder → ImageProvider<Object>?
   - Main image loading অবস্থায় optional placeholder image paint করে।

3. onError → ImageErrorListener?
   - Main image বা placeholder load/decode failure হলে error callback।

4. colorFilter → ColorFilter?
   - Image paint করার আগে color filter apply করে।

5. fit → BoxFit?
   - Image box-এর মধ্যে কীভাবে fit/crop হবে।

6. alignment → AlignmentGeometry
   - Default Alignment.center।
   - Image-এর alignment/position নির্ধারণ করে।

7. centerSlice → Rect?
   - Nine-patch scaling-এর center region নির্ধারণ করে।
   - Resizable frame/button image-এ ব্যবহার হয়।

8. repeat → ImageRepeat
   - Default ImageRepeat.noRepeat।
   - Box-এর uncovered area-তে image repeat করবে কি না।

9. matchTextDirection → bool
   - Default false।
   - TextDirection অনুযায়ী image horizontally flip করবে কি না।

10. scale → double
    - Default 1.0।
    - Image pixel density scale factor।

11. opacity → double
    - Default 1.0।
    - Image pixel opacity multiplier।

12. filterQuality → FilterQuality
    - Default FilterQuality.medium।
    - Image scaling-এর sampling quality/performance trade-off।

13. invertColors → bool
    - Default false।
    - Image colors invert করবে কি না।

14. isAntiAlias → bool
    - Default false।
    - Image painting-এ anti-aliasing প্রয়োগ করবে কি না।

================================================================================
🇧🇩 4.1 DECORATIONIMAGE – PROPERTIES
================================================================================

1. image → ImageProvider<Object>
   - Main image source।

2. placeholder → ImageProvider<Object>?
   - Main image loading অবস্থায় placeholder image।

3. onError → ImageErrorListener?
   - Main image/placeholder load failure callback।

3. colorFilter → ColorFilter?
   - Color transformation।

4. fit → BoxFit?
   - Image fitting behavior।

5. alignment → AlignmentGeometry
   - Image position।

6. centerSlice → Rect?
   - Nine-patch center rectangle।

7. repeat → ImageRepeat
   - Repeat behavior।

8. matchTextDirection → bool
   - Text direction অনুযায়ী mirror behavior।

9. scale → double
   - Image scale factor।

10. opacity → double
    - Image opacity multiplier।

11. filterQuality → FilterQuality
    - Sampling quality।

12. invertColors → bool
    - Color inversion flag।

13. isAntiAlias → bool
    - Anti-aliasing flag।

================================================================================
🇧🇩 4.2 DECORATIONIMAGE – METHODS
================================================================================

1. createPainter(VoidCallback onChanged) → DecorationImagePainter
   - Image paint করার painter তৈরি করে।
   - Image load/animation-এর কারণে repaint দরকার হলে onChanged callback invoke হয়।

2. DecorationImage.lerp(
     DecorationImage? a,
     DecorationImage? b,
     double t,
   ) → DecorationImage?
   - দুইটি DecorationImage-এর মধ্যে interpolation করে।

📌 DecorationImagePainter:
   - paint(Canvas canvas, Rect rect, Path? clipPath, ImageConfiguration configuration,
     {double blend = 1.0, BlendMode blendMode = BlendMode.srcOver}) → void
   - dispose() → void
   - Image painting resource release করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ImageProvider
   - Image source abstraction।

2. AssetImage
   - AssetBundle থেকে image load করে।

3. NetworkImage
   - Network URL থেকে image load করে।

4. FileImage
   - Local file থেকে image load করে।

5. MemoryImage
   - Memory byte data থেকে image load করে।

6. BoxFit
   - Image fitting behavior নির্ধারণ করে।

7. AlignmentGeometry
   - Image position/alignment নির্ধারণ করে।

8. ImageRepeat
   - Image repeat behavior নির্ধারণ করে।

9. ColorFilter
   - Image color transformation করে।

10. BoxDecoration
    - DecorationImage-কে box-এর মধ্যে paint করে।

11. ShapeDecoration
    - DecorationImage-কে arbitrary shape-এর মধ্যে paint করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Asset image

DecorationImage(
  image: const AssetImage('assets/images/photo.jpg'),
  fit: BoxFit.cover,
);

📌 B. Network image

DecorationImage(
  image: const NetworkImage('https://example.com/photo.jpg'),
  fit: BoxFit.contain,
);

📌 C. Repeat image

DecorationImage(
  image: const AssetImage('assets/images/pattern.png'),
  repeat: ImageRepeat.repeat,
);

📌 D. Color filter

DecorationImage(
  image: const AssetImage('assets/images/photo.jpg'),
  colorFilter: ColorFilter.mode(
    Colors.teal.withValues(alpha: 0.35),
    BlendMode.srcATop,
  ),
  fit: BoxFit.cover,
);

📌 E. Match text direction

DecorationImage(
  image: const AssetImage('assets/images/arrow.png'),
  matchTextDirection: true,
);

📌 F. Opacity and filter quality

DecorationImage(
  image: const AssetImage('assets/images/photo.jpg'),
  opacity: 0.5,
  filterQuality: FilterQuality.high,
);

📌 G. Placeholder while loading

DecorationImage(
  image: const NetworkImage('https://example.com/photo.jpg'),
  placeholder: const AssetImage('assets/images/placeholder.jpg'),
  fit: BoxFit.cover,
);

📌 H. Error handling

DecorationImage(
  image: const NetworkImage('https://example.com/photo.jpg'),
  onError: (exception, stackTrace) {
    debugPrint('Image load failed: $exception');
  },
);

📌 I. Nine-patch image
   - centerSlice দিয়ে stretchable center region নির্ধারণ করো।
   - Button/frame background image resize করেও corner proportions বজায় রাখো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- DecorationImage
- DecorationImagePainter
- ImageProvider
- AssetImage
- NetworkImage
- FileImage
- MemoryImage
- BoxFit
- Alignment
- AlignmentGeometry
- ImageRepeat
- FilterQuality
- ColorFilter
- BoxDecoration
- ShapeDecoration

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Load an asset image using DecorationImage.
2. Load a network image using NetworkImage.
3. Compare BoxFit.cover, contain, fill and scaleDown.
4. Change Alignment.center to topLeft and bottomRight.
5. Test ImageRepeat.repeat, repeatX and repeatY.
6. Apply ColorFilter.mode with different BlendMode values.
7. Change opacity and filterQuality.
8. Use matchTextDirection with an arrow image.
9. Configure onError for a broken image URL.
10. Use centerSlice to build a nine-patch background.

================================================================================
*/
