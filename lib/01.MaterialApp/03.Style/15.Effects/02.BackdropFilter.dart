import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const BackdropFilterPracticeApp());

class BackdropFilterPracticeApp extends StatelessWidget {
  const BackdropFilterPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('BackdropFilter Practice')),
        body: Stack(
          fit: StackFit.expand,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.teal.shade200, Colors.teal, Colors.teal.shade900],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
            const Center(
              child: Icon(Icons.flutter_dash, size: 220, color: Colors.white54),
            ),
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                  child: Container(
                    width: 280,
                    height: 160,
                    color: Colors.white24,
                    alignment: Alignment.center,
                    child: const Text(
                      'Frosted Glass',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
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

1. Stack প্রথমে gradient background ও Flutter icon paint করে।
2. ClipRRect BackdropFilter-এর affected area rounded rectangle-এ সীমাবদ্ধ করে।
3. ImageFilter.blur() existing painted backdrop blur করে।
4. BackdropFilter child Container filtered backdrop-এর উপর paint করে।
5. Container-এর translucent color frosted-glass appearance তৈরি করে।
6. filter parameter-এ ImageFilter দেওয়া হয়েছে।
7. BackdropFilter child নিজেকে blur করে না; এর পেছনে আগে paint হওয়া content filter করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – BACKDROPFILTER
================================================================================

📌 BackdropFilter কী?
   - Widget-এর আগে paint হওয়া content-এর উপর ImageFilter apply করে, তারপর child paint করে।
   - এটি SingleChildRenderObjectWidget।
   - Underlying RenderObject হলো RenderBackdropFilter।

📌 Important behavior:
   1. filter অথবা filterConfig—ঠিক একটি দিতে হবে।
   2. enabled default true।
   3. blendMode default BlendMode.srcOver।
   4. child optional।
   5. backdropGroupKey optional; multiple filters-এর backdrop capture share করতে পারে।
   6. BackdropFilter.grouped nearest BackdropGroup-এর সঙ্গে automatically group হয়।
   7. Filter পুরো available backdrop area-তে apply হয়; ancestor clip না থাকলে পুরো screen area
      affect হতে পারে।
   8. ClipRect/ClipRRect দিয়ে filter area সীমাবদ্ধ করো।
   9. Backdrop blur expensive হতে পারে।
   10. শুধু child blur করতে হলে ImageFiltered সাধারণত সহজ ও বেশি efficient।

📌 Common use cases:
   - Frosted glass card/dialog।
   - Blurred background panel।
   - Backdrop tint/filter।
   - Shared blur regions in scrolling lists।

📌 শেখার লক্ষ্য:
   - Backdrop ও child filtering-এর পার্থক্য বোঝা।
   - Clip widget দিয়ে filter bounds সীমাবদ্ধ করা।
   - ImageFilter ও blendMode ব্যবহার করা।
   - BackdropGroup দিয়ে shared capture বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – BACKDROPFILTER
================================================================================

📌 Constructor:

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

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. filter → ImageFilter?
   - Default null।
   - Existing painted backdrop-এ apply হওয়া image filter।

3. filterConfig → ImageFilterConfig?
   - Default null।
   - Filter configuration object; filter-এর বিকল্প।
   - filter-এর সঙ্গে একসঙ্গে দেওয়া যাবে না।

4. child → Widget?
   - Default null।
   - Filtered backdrop-এর উপর paint হওয়া child।

5. blendMode → BlendMode
   - Default BlendMode.srcOver।
   - Filtered backdrop কীভাবে background surface-এর সঙ্গে blend হবে তা নির্ধারণ করে।

6. enabled → bool
   - Default true।
   - false হলে backdrop filter operation apply হয় না।

7. backdropGroupKey → BackdropKey?
   - Default null।
   - Shared backdrop capture identify করে।

================================================================================
🇧🇩 4.1 BACKDROPFILTER.GROUPED
================================================================================

BackdropFilter.grouped({
  Key? key,
  ImageFilter? filter,
  ImageFilterConfig? filterConfig,
  Widget? child,
  BlendMode blendMode = BlendMode.srcOver,
  bool enabled = true,
})

📌 কাজ:
   - Nearest BackdropGroup ancestor-এর shared backdrop ব্যবহার করে।
   - backdropGroupKey parameter নেয় না; group থেকে key resolve করে।
   - Exactly one of filter/filterConfig দিতে হয়।

================================================================================
🇧🇩 4.2 BACKDROPGROUP AND BACKDROPKEY
================================================================================

1. BackdropGroup({
     Key? key,
     required Widget child,
     BackdropKey? backdropKey,
   })
   - Grouped BackdropFilter widgets-এর জন্য shared backdrop establish করে।

2. BackdropKey()
   - Backdrop capture uniquely identify করে।

📌 Multiple filters একই BackdropKey share করলে engine backdrop capture reuse করতে পারে।
📌 Overlapping filter regions একই key share করলে visual result unexpected হতে পারে।
📌 Shared filters-এর filter configuration equivalent হওয়া উচিত।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ImageFilter
   - Blur, dilate, erode, matrix ও composed image filters তৈরি করে।

2. ImageFilterConfig
   - BackdropFilter-এর alternative filter configuration।

3. ImageFiltered
   - নিজের child-এর output filter করে।

4. BackdropGroup
   - Shared backdrop establish করে।

5. BackdropKey
   - Backdrop capture identify করে।

6. ClipRect
   - Rectangular filter bounds নির্ধারণ করে।

7. ClipRRect
   - Rounded rectangle filter bounds নির্ধারণ করে।

8. BlendMode
   - Filtered backdrop ও background surface blend করে।

9. RenderBackdropFilter
   - BackdropFilter-এর RenderObject implementation।

10. SceneBuilder
    - Lower-level scene backdrop filter API।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Disable filter

BackdropFilter(
  filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
  enabled: false,
  child: const SizedBox.expand(),
);

📌 B. Clip the filter region

ClipRect(
  child: BackdropFilter(
    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
    child: const SizedBox(width: 240, height: 120),
  ),
);

📌 C. Use ImageFiltered for child blur

ImageFiltered(
  imageFilter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
  child: const FlutterLogo(size: 120),
);

📌 D. Grouped filters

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

📌 E. Performance
   - BackdropFilter area clip করো।
   - Child-only blur-এর জন্য ImageFiltered consider করো।
   - Shared filters-এর জন্য BackdropGroup consider করো।
   - Overlapping filters-এর BackdropKey আলাদা রাখো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- BackdropFilter
- RenderBackdropFilter
- BackdropFilter.grouped
- BackdropGroup
- BackdropKey
- ImageFilter
- ImageFilterConfig
- ImageFiltered
- ClipRect
- ClipRRect
- BlendMode
- SceneBuilder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the frosted glass example.
2. Change sigmaX and sigmaY.
3. Remove ClipRRect and observe affected filter area.
4. Compare BlendMode.srcOver with BlendMode.src.
5. Toggle enabled true/false.
6. Replace BackdropFilter with ImageFiltered and compare.
7. Add two BackdropFilter.grouped widgets inside BackdropGroup.
8. Try separate BackdropKey values.
9. Observe performance with large blur regions.
10. Build a frosted-glass card with rounded corners.

================================================================================
*/
