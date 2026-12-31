import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const PerformanceOverlayPracticeApp());

class PerformanceOverlayPracticeApp extends StatelessWidget {
  const PerformanceOverlayPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      showPerformanceOverlay: true,
      home: Scaffold(
        appBar: AppBar(title: const Text('Performance Overlay Practice')),
        body: const Center(
          child: Text(
            'Observe the UI and raster frame graphs.',
            textAlign: TextAlign.center,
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

1. MaterialApp.showPerformanceOverlay: true performance overlay display করে।
2. Overlay-তে UI thread ও raster thread-এর frame timing graph দেখা যায়।
3. Green/red indicator frame budget-এর তুলনায় কাজ সময়মতো হয়েছে কি না বোঝায়।
4. MaterialApp.showPerformanceOverlay false করলে overlay hide হয়।
5. Explicit PerformanceOverlay widget ব্যবহার করেও overlay screen-এর নির্দিষ্ট জায়গায়
   বসানো যায়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – PERFORMANCEOVERLAY
================================================================================

📌 PerformanceOverlay কী?
   - Flutter app-এর UI thread ও raster thread frame timing visualize করে।
   - Rendering performance/jank diagnose করতে সাহায্য করে।
   - এটি একটি RenderObjectWidget; RenderPerformanceOverlay তৈরি করে।

📌 Overlay কী দেখায়?
   1. UI thread: build/layout/paint-related framework work-এর সময়।
   2. Raster thread: frame rasterize/composite করার সময়।
   3. Frame budget: display refresh rate অনুযায়ী frame deadline।
   4. Budget ছাড়ালে graph red indicator দেখাতে পারে।

📌 Frame budget:
   - 60 Hz display-এ আনুমানিক 16.67 ms।
   - 90 Hz display-এ আনুমানিক 11.11 ms।
   - 120 Hz display-এ আনুমানিক 8.33 ms।
   - Actual budget ও scheduling device/platform অনুযায়ী ভিন্ন হতে পারে।

📌 Important:
   1. PerformanceOverlay bottleneck নিজে fix করে না; শুধু timing visualize করে।
   2. UI graph slow হলে build/layout/logic investigation করো।
   3. Raster graph slow হলে painting, clipping, shader, image ও layer investigation করো।
   4. Profile mode-এ performance measure করো; debug mode-এর timing representative নয়।
   5. PerformanceOverlay আর checkerboardRasterCacheImages এক জিনিস নয়।

📌 শেখার লক্ষ্য:
   - UI ও raster thread-এর পার্থক্য বোঝা।
   - Frame budget বোঝা।
   - Jank-এর সম্ভাব্য source শনাক্ত করা।
   - PerformanceOverlay widget ও MaterialApp property ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – PERFORMANCEOVERLAY
================================================================================

📌 A. PerformanceOverlay constructor

const PerformanceOverlay({
  Key? key,
  int optionsMask = 0,
})

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. optionsMask → int
   - Default 0।
   - কোন performance statistics display হবে তা bitmask দিয়ে নির্ধারণ করে।

📌 B. PerformanceOverlay.allEnabled()

PerformanceOverlay.allEnabled({Key? key})

   - সব available performance statistics enable করে।

📌 C. MaterialApp.showPerformanceOverlay

showPerformanceOverlay → bool
   - Default false।
   - true হলে app-এর performance overlay display করে।

================================================================================
🇧🇩 4.1 PERFORMANCEOVERLAYOPTION – ENUM VALUES
================================================================================

1. PerformanceOverlayOption.displayRasterizerStatistics
   - Rasterizer timing statistics display করে।

2. PerformanceOverlayOption.visualizeRasterizerStatistics
   - Rasterizer statistics visualization display করে।

3. PerformanceOverlayOption.displayEngineStatistics
   - Engine/UI-related statistics display করে।

4. PerformanceOverlayOption.visualizeEngineStatistics
   - Engine/UI-related statistics visualization display করে।

📌 optionsMask তৈরি করার pattern:

final mask =
    1 << PerformanceOverlayOption.displayRasterizerStatistics.index;

================================================================================
🇧🇩 4.2 RELATED DEBUG VISUALIZATION OPTIONS
================================================================================

1. checkerboardRasterCacheImages
   - Raster cache images checkerboard দিয়ে visualize করে।
   - MaterialApp/WidgetsApp configuration।

2. checkerboardOffscreenLayers
   - Offscreen bitmap layers checkerboard দিয়ে visualize করে।

3. debugRepaintRainbowEnabled
   - Repaint হওয়া regions rainbow color দিয়ে mark করে।

4. debugPaintLayerBordersEnabled
   - Layer boundary debug outline দেখায়।

📌 এগুলো PerformanceOverlay-এর optionsMask property নয়; আলাদা debug/configuration options।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. RenderPerformanceOverlay
   - PerformanceOverlay-এর RenderObject implementation।

2. PerformanceOverlayLayer
   - Compositing layer-এ performance statistics draw করে।

3. PerformanceOverlayOption
   - Statistics selection enum।

4. MaterialApp
   - showPerformanceOverlay property সরবরাহ করে।

5. WidgetsApp
   - Performance overlay configuration-এর lower-level app widget।

6. Flutter DevTools Performance view
   - Frame timeline ও jank analysis করে।

7. SchedulerBinding
   - Frame scheduling ও timing coordination করে।

8. PipelineOwner
   - Rendering pipeline work coordinate করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Enable using MaterialApp

MaterialApp(
  showPerformanceOverlay: true,
  home: const MyHomePage(),
);

📌 B. Explicit overlay widget

Stack(
  children: const [
    Positioned.fill(
      child: MyHomePage(),
    ),
    Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: PerformanceOverlay.allEnabled(),
    ),
  ],
);

📌 C. Select options

PerformanceOverlay(
  optionsMask:
      1 << PerformanceOverlayOption.displayRasterizerStatistics.index,
);

📌 D. Diagnose UI thread
   - UI graph frame budget ছাড়ালে build(), layout, synchronous work ও state updates profile করো।

📌 E. Diagnose raster thread
   - Raster graph frame budget ছাড়ালে custom painting, large images, clips, opacity, shadows ও
     layer composition inspect করো।

📌 F. Profile mode
   - flutter run --profile দিয়ে performance test করো।
   - Debug mode-এ JIT/assert/diagnostic overhead থাকে।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- PerformanceOverlay
- PerformanceOverlayOption
- RenderPerformanceOverlay
- PerformanceOverlayLayer
- MaterialApp
- WidgetsApp
- SchedulerBinding
- PipelineOwner
- Flutter DevTools
- RepaintBoundary
- CustomPaint

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the app with showPerformanceOverlay: true.
2. Compare UI and raster graphs.
3. Compare frame budget at different refresh rates.
4. Create a CPU-heavy synchronous task and observe UI graph.
5. Create a complex CustomPainter and observe raster graph.
6. Compare debug and profile mode.
7. Use PerformanceOverlay.allEnabled().
8. Set optionsMask for a single statistic.
9. Compare PerformanceOverlay with checkerboardRasterCacheImages.
10. Use DevTools Performance view to identify a janky frame.

================================================================================
*/
