import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const RasterizationPracticeApp());

class RasterizationPracticeApp extends StatelessWidget {
  const RasterizationPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RasterizationPage(),
    );
  }
}

class RasterizationPage extends StatefulWidget {
  const RasterizationPage({super.key});

  @override
  State<RasterizationPage> createState() => _RasterizationPageState();
}

class _RasterizationPageState extends State<RasterizationPage> {
  final GlobalKey _boundaryKey = GlobalKey();
  Uint8List? _pngBytes;
  String? _error;

  Future<void> _capture() async {
    final boundaryContext = _boundaryKey.currentContext;
    if (boundaryContext == null) return;

    final renderObject = boundaryContext.findRenderObject();
    if (renderObject is! RenderRepaintBoundary) return;

    try {
      final image = await renderObject.toImage(pixelRatio: 2.0);

      try {
        final byteData = await image.toByteData(
          format: ui.ImageByteFormat.png,
        );

        if (!mounted || byteData == null) return;

        setState(() {
          _pngBytes = byteData.buffer.asUint8List();
          _error = null;
        });
      } finally {
        image.dispose();
      }
    } catch (error) {
      if (!mounted) return;
      setState(() => _error = error.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rasterization Practice')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              RepaintBoundary(
                key: _boundaryKey,
                child: Container(
                  width: 240,
                  height: 140,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.deepPurple, Colors.teal],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    'Capture this widget',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _capture,
                child: const Text('Capture as PNG'),
              ),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(_error!),
              ],
              if (_pngBytes != null) ...[
                const SizedBox(height: 20),
                const Text('Captured raster image:'),
                const SizedBox(height: 8),
                Image.memory(
                  _pngBytes!,
                  width: 240,
                  fit: BoxFit.contain,
                ),
              ],
            ],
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

1. GlobalKey RepaintBoundary-এর Element access করার handle।
2. findRenderObject() থেকে RenderRepaintBoundary পাওয়া হয়েছে।
3. toImage(pixelRatio: 2.0) subtree-এর current painted output rasterize করে ui.Image দেয়।
4. toByteData(format: ImageByteFormat.png) image-কে PNG bytes-এ convert করে।
5. Uint8List bytes Image.memory() দিয়ে display করা হয়েছে।
6. ui.Image native resource; কাজ শেষে dispose() করা হয়েছে।
7. pixelRatio 2.0 হলে output pixel dimensions logical size-এর দ্বিগুণ হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – RASTERIZATION
================================================================================

📌 Rasterization কী?
   - Vector-like drawing commands, pictures ও composited layers-কে pixel image/framebuffer-এ
     convert করার process।
   - Flutter engine-এর raster thread frame rasterization করে।
   - RepaintBoundary.toImage() দিয়ে নির্দিষ্ট subtree-এর raster snapshot নেওয়া যায়।

📌 Rendering pipeline:
   1. Build: Widget configuration তৈরি/আপডেট।
   2. Layout: RenderObject size/position নির্ধারণ।
   3. Paint: Drawing commands ও layers record।
   4. Compositing: Layer tree scene-এ combine।
   5. Rasterization: Scene pixel output-এ render।
   6. Presentation: Frame display system-এ submit।

📌 Raster snapshot:
   - RenderRepaintBoundary.toImage() current painted subtree capture করে।
   - ui.Image হলো raster pixel resource।
   - ImageByteFormat.png দিয়ে encoded PNG bytes পাওয়া যায়।

📌 Important:
   1. toImage() call করার আগে boundary paint complete হতে হবে।
   2. Debug mode-এ debugNeedsPaint true থাকলে toImage() call করা যাবে না।
   3. pixelRatio output resolution নির্ধারণ করে।
   4. Higher pixelRatio memory/time বেশি ব্যবহার করে।
   5. ui.Image dispose() করতে হবে।
   6. Rasterization ও raster cache এক জিনিস নয়।

📌 শেখার লক্ষ্য:
   - Rasterization pipeline বোঝা।
   - RepaintBoundary.toImage() ব্যবহার করা।
   - ui.Image থেকে PNG bytes তৈরি করা।
   - Pixel ratio ও resource lifecycle বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – RENDERREPAINTBOUNDARY
================================================================================

📌 RenderRepaintBoundary:
   - RepaintBoundary-এর RenderObject implementation।
   - RenderProxyBox-এর subclass।
   - isRepaintBoundary true।

1. toImage({
     double pixelRatio = 1.0,
   }) → Future<ui.Image>
   - Current painted subtree raster image হিসেবে capture করে।
   - pixelRatio logical size-এর তুলনায় output pixel resolution নির্ধারণ করে।

2. toImageSync({
     double pixelRatio = 1.0,
   }) → ui.Image
   - Synchronous snapshot capture।
   - UI thread-এ expensive হতে পারে।

3. debugNeedsPaint → bool
   - Debug mode-এ boundary repaint প্রয়োজন কি না।

4. layer → OffsetLayer?
   - Boundary-এর compositing layer।

📌 toImage() call করার আগে boundary-এর paint সম্পন্ন হয়েছে নিশ্চিত করো।

================================================================================
🇧🇩 4.1 UI.IMAGE – IMPORTANT API
================================================================================

1. width → int
   - Raster image width in pixels।

2. height → int
   - Raster image height in pixels।

3. toByteData({
     ui.ImageByteFormat format = ui.ImageByteFormat.rawRgba,
   }) → Future<ui.ByteData?>
   - Image pixel data নির্দিষ্ট encoding-এ ফেরত দেয়।

4. dispose() → void
   - Native image resource release করে।

5. debugDisposed → bool
   - Debug mode-এ image dispose হয়েছে কি না।

📌 PNG bytes দরকার হলে ImageByteFormat.png specify করো।

================================================================================
🇧🇩 4.2 IMAGEBYTEFORMAT – COMMON VALUES
================================================================================

1. ImageByteFormat.rawRgba
   - Raw RGBA pixel bytes।

2. ImageByteFormat.rawStraightRgba
   - Straight alpha সহ raw RGBA bytes।

3. ImageByteFormat.rawUnmodified
   - Engine-এর native pixel format-এ raw bytes।

4. ImageByteFormat.png
   - PNG encoded bytes।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. RepaintBoundary
   - Widget-level repaint boundary তৈরি করে।

2. RenderRepaintBoundary
   - toImage()/toImageSync() সরবরাহ করে।

3. ui.Image
   - Raster pixel resource।

4. ImageByteFormat
   - Image byte encoding format।

5. ByteData
   - Encoded image bytes ধারণ করে।

6. Uint8List
   - PNG byte array।

7. Image.memory
   - Memory bytes থেকে image display করে।

8. Picture
   - Recorded drawing commands; raster Image নয়।

9. PictureRecorder
   - Canvas drawing commands record করে।

10. Canvas
    - Drawing surface।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Capture at device pixel ratio

final image = await boundary.toImage(
  pixelRatio: MediaQuery.devicePixelRatioOf(context),
);

📌 B. Capture as PNG

final image = await boundary.toImage(pixelRatio: 2);
final byteData = await image.toByteData(
  format: ui.ImageByteFormat.png,
);
final pngBytes = byteData!.buffer.asUint8List();
image.dispose();

📌 C. Capture a widget
   - RepaintBoundary-এ GlobalKey দাও।
   - CurrentContext থেকে RenderRepaintBoundary access করো।
   - Paint complete হওয়ার পর toImage() call করো।

📌 D. Resource lifecycle
   - ui.Image ব্যবহার শেষে dispose() করো।
   - ByteData/Uint8List Dart-managed memory; native Image resource-এর সঙ্গে এক নয়।

📌 E. Pixel ratio
   - pixelRatio 1.0: logical size-এর সমান pixel dimension।
   - pixelRatio 2.0: width/height দ্বিগুণ, total pixels প্রায় চারগুণ।
   - pixelRatio খুব বেশি হলে memory cost দ্রুত বাড়ে।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- RepaintBoundary
- RenderRepaintBoundary
- ui.Image
- ImageByteFormat
- ByteData
- Uint8List
- Image.memory
- Picture
- PictureRecorder
- Canvas
- GlobalKey

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and capture the widget as PNG.
2. Change pixelRatio to 1.0, 2.0 and 3.0.
3. Compare output width/height and memory size.
4. Display captured bytes using Image.memory().
5. Save PNG bytes to a file in a separate application example.
6. Capture a widget after an animation completes.
7. Compare toImage() and toImageSync().
8. Dispose ui.Image after converting to bytes.
9. Explain rasterization versus raster caching.
10. Build a reusable widget snapshot utility.

================================================================================
*/
