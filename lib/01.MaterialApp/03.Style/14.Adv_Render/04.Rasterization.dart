import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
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
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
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

  Future<void> _captureBoundary() async {
    final renderObject = _boundaryKey.currentContext?.findRenderObject();

    if (renderObject is! RenderRepaintBoundary) return;

    final image = await renderObject.toImage(pixelRatio: 2);

    try {
      final byteData = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );

      if (!mounted || byteData == null) return;

      setState(() {
        _pngBytes = byteData.buffer.asUint8List(
          byteData.offsetInBytes,
          byteData.lengthInBytes,
        );
      });
    } finally {
      image.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rasterization Practice')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          RepaintBoundary(
            key: _boundaryKey,
            child: Container(
              height: 160,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.teal.shade200, Colors.teal.shade900],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Capture this widget',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _captureBoundary,
            child: const Text('Capture as PNG'),
          ),
          if (_pngBytes != null) ...[
            const SizedBox(height: 20),
            const Text('Captured raster image:'),
            const SizedBox(height: 8),
            Image.memory(_pngBytes!),
          ],
        ],
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. GlobalKey RepaintBoundary-এর Element/BuildContext identify করে।
2. findRenderObject() থেকে RenderRepaintBoundary পাওয়া হয়।
3. toImage(pixelRatio: 2) current painted boundary raster image হিসেবে capture করে।
4. ui.Image.toByteData(format: ImageByteFormat.png) PNG bytes তৈরি করে।
5. ByteData থেকে Uint8List তৈরি করে Image.memory() preview দেখায়।
6. ui.Image.dispose() native image resource release করে।
7. Captured Uint8List state-এ রাখা হয়; এটি ui.Image resource নয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – RASTERIZATION
================================================================================

📌 Rasterization কী?
   - Vector-like drawing operations ও composited scene pixels-এ convert হওয়ার process।
   - Flutter engine scene render করে raster image/frame তৈরি করে।
   - RepaintBoundary.toImage() নির্দিষ্ট subtree-এর painted output offscreen image-এ capture করে।

📌 Capture workflow:
   1. RepaintBoundary child wrap করে।
   2. GlobalKey দিয়ে boundary context identify করে।
   3. RenderRepaintBoundary পাওয়া হয়।
   4. toImage(pixelRatio) call করা হয়।
   5. ui.Image পাওয়া যায়।
   6. toByteData() দিয়ে PNG/raw bytes পাওয়া যায়।
   7. ui.Image.dispose() দিয়ে native resource release করা হয়।

📌 Important:
   1. Boundary-এর paint সম্পন্ন হওয়ার পর capture করো।
   2. pixelRatio 1.0-এর বেশি হলে output pixel dimensions বাড়ে।
   3. বেশি pixelRatio memory ও processing cost বাড়ায়।
   4. toImage() asynchronous; UI thread block করে না।
   5. toImageSync() synchronous; UI thread-এ expensive হতে পারে।
   6. Capture করা ui.Image dispose করতে হবে।
   7. RepaintBoundary rebuild/layout বন্ধ করে না।
   8. Capture output current painted state-এর snapshot।

📌 শেখার লক্ষ্য:
   - RenderRepaintBoundary পাওয়া।
   - toImage() ব্যবহার করা।
   - PNG bytes তৈরি করা।
   - Image resource lifecycle manage করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – RENDERREPAINTBOUNDARY
================================================================================

📌 RenderRepaintBoundary:
   - RepaintBoundary-এর RenderObject implementation।
   - RenderProxyBox-এর subclass।
   - isRepaintBoundary true।
   - RepaintBoundary-এর layer framework manage করে।

1. toImage({
     double pixelRatio = 1.0,
   }) → Future<ui.Image>
   - Boundary-এর current painted output capture করে।
   - pixelRatio output resolution নির্ধারণ করে।

2. toImageSync({
     double pixelRatio = 1.0,
   }) → ui.Image
   - Synchronous snapshot capture।
   - UI thread-এ expensive হতে পারে।

3. isRepaintBoundary → bool
   - Always true।

4. layer → OffsetLayer?
   - Boundary-এর compositing layer; protected RenderObject API।

5. debugNeedsPaint → bool
   - Debug mode-এ paint pending কি না।

================================================================================
🇧🇩 4.1 UI.IMAGE – IMPORTANT METHODS
================================================================================

1. toByteData({
     ui.ImageByteFormat format = ui.ImageByteFormat.rawRgba,
   }) → Future<ByteData?>

   - Image pixel data ByteData হিসেবে ফেরত দেয়।
   - PNG format চাইলে ImageByteFormat.png ব্যবহার করো।

2. dispose() → void
   - Native image resource release করে।
   - Dispose-এর পরে Image reuse করা যাবে না।

3. width → int
   - Image pixel width।

4. height → int
   - Image pixel height।

5. debugDisposed → bool
   - Debug mode-এ image dispose হয়েছে কি না।

================================================================================
🇧🇩 4.2 RELATED BYTE/IMAGE TYPES
================================================================================

1. ImageByteFormat
   - rawRgba
   - rawStraightRgba
   - rawUnmodified
   - png

2. ByteData
   - Binary data container।

3. Uint8List
   - Unsigned 8-bit byte list।

4. Image.memory(Uint8List bytes)
   - Encoded image bytes থেকে Flutter Image widget তৈরি করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. RepaintBoundary
   - Widget subtree repaint boundary তৈরি করে।

2. RenderRepaintBoundary
   - toImage()/toImageSync() capture methods দেয়।

3. GlobalKey
   - Boundary-এর BuildContext/State identify করে।

4. RenderObject
   - findRenderObject() ও rendering lifecycle।

5. ui.Image
   - Captured raster image।

6. ImageByteFormat
   - Image encoding/byte format enum।

7. ByteData
   - Binary data representation।

8. Uint8List
   - PNG bytes store করে।

9. Image.memory
   - Captured PNG preview দেখায়।

10. PictureRecorder
    - Canvas operations Picture-এ record করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Higher resolution

final image = await boundary.toImage(pixelRatio: 3.0);

📌 B. PNG conversion

final data = await image.toByteData(
  format: ui.ImageByteFormat.png,
);

📌 C. Capture after frame

WidgetsBinding.instance.addPostFrameCallback((_) async {
  // Find RenderRepaintBoundary and capture after painting.
});

📌 D. Resource cleanup

try {
  // Convert or use ui.Image.
} finally {
  image.dispose();
}

📌 E. Snapshot limitations
   - Boundary-এর বাইরে থাকা sibling capture হবে না।
   - Capture-এর সময় current visual output-ই পাওয়া যাবে।
   - Platform view/texture capture support platform অনুযায়ী ভিন্ন হতে পারে।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- RepaintBoundary
- RenderRepaintBoundary
- RenderObject
- GlobalKey
- ui.Image
- ImageByteFormat
- ByteData
- Uint8List
- Image.memory
- PictureRecorder
- Canvas
- PaintingContext

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and capture the card.
2. Change pixelRatio to 1, 2 and 3.
3. Compare PNG dimensions and file size.
4. Capture a Text widget inside RepaintBoundary.
5. Capture a CustomPaint drawing.
6. Use addPostFrameCallback before capture.
7. Convert captured image to rawRgba bytes.
8. Dispose ui.Image after conversion.
9. Display captured bytes with Image.memory().
10. Explain why high pixelRatio increases memory use.

================================================================================
*/
