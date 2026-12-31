import 'dart:ui';

import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const PictureRecorderPracticeApp());

class PictureRecorderPracticeApp extends StatelessWidget {
  const PictureRecorderPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('PictureRecorder Practice')),
        body: Center(
          child: CustomPaint(
            size: const Size(280, 180),
            painter: _RecordedPicturePainter(),
          ),
        ),
      ),
    );
  }
}

class _RecordedPicturePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final recorder = PictureRecorder();
    final recordingCanvas = Canvas(recorder, Offset.zero & size);

    recordingCanvas.drawRect(
      Offset.zero & size,
      Paint()..color = Colors.teal.shade50,
    );

    recordingCanvas.drawCircle(
      Offset(size.width * 0.3, size.height * 0.5),
      42,
      Paint()..color = Colors.teal,
    );

    recordingCanvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.55, 40, 100, 100),
        const Radius.circular(16),
      ),
      Paint()..color = Colors.teal,
    );

    final picture = recorder.endRecording();

    try {
      canvas.drawPicture(picture);
    } finally {
      picture.dispose();
    }
  }

  @override
  bool shouldRepaint(covariant _RecordedPicturePainter oldDelegate) => false;
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. PictureRecorder() drawing commands record করার recorder তৈরি করে।
2. Canvas(recorder, cullRect) recorder-এর সঙ্গে recording canvas তৈরি করে।
3. recordingCanvas-এ drawRect/drawCircle/drawRRect commands record করা হয়েছে।
4. endRecording() recording শেষ করে Picture ফেরত দেয়।
5. canvas.drawPicture(picture) recorded drawing বর্তমান canvas-এ আঁকে।
6. picture.dispose() Picture-এর native resources release করে।
7. isRecording দিয়ে recorder বর্তমানে recording করছে কি না জানা যায়।

================================================================================
🇧🇩 3. LEARNING TOPIC – PICTURERECORDER
================================================================================

📌 PictureRecorder কী?
   - dart:ui class, যা Canvas drawing commands একটি Picture object-এ record করে।
   - Recorded Picture পরে drawPicture() বা toImage() দিয়ে ব্যবহার করা যায়।
   - এটি Widget নয়; lower-level graphics recording API।

📌 Workflow:
   1. PictureRecorder তৈরি করো।
   2. Canvas(recorder, cullRect) তৈরি করো।
   3. Canvas drawing commands execute করো।
   4. recorder.endRecording() call করো।
   5. Picture ব্যবহার করো।
   6. কাজ শেষে Picture.dispose() call করো।

📌 Picture বনাম Image:
   - Picture: Recorded vector-like drawing commands।
   - Image: Raster pixel data।
   - Picture.toImage() দিয়ে নির্দিষ্ট dimensions-এ raster Image তৈরি করা যায়।

📌 গুরুত্বপূর্ণ নিয়ম:
   1. endRecording() একবার call করার পর recorder আর recording করে না।
   2. Recording বন্ধ হওয়ার আগে Picture পাওয়া যায় না।
   3. Picture-এর lifetime manage করতে dispose() করতে হয়।
   4. cullRect recording-এর drawing bounds/optimization-এর জন্য।
   5. Repeatedly paint()-এ PictureRecorder ব্যবহার performance-এর জন্য সবসময় উপযুক্ত নয়;
      প্রয়োজন হলে Picture আগে record করে cache করো।

📌 শেখার লক্ষ্য:
   - Canvas drawing commands record করা।
   - Picture তৈরি ও reuse করা।
   - Picture এবং Image-এর পার্থক্য বোঝা।
   - Picture resource lifecycle manage করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – PICTURERECORDER
================================================================================

📌 Constructor:

PictureRecorder()

   - New recorder তৈরি করে।
   - Named parameters নেই।

📌 Property:

1. isRecording → bool
   - Recorder বর্তমানে recording করছে কি না।

📌 Method:

2. endRecording() → Picture
   - Recording শেষ করে এবং recorded Picture ফেরত দেয়।
   - একবার call করার পর recorder আর নতুন recording গ্রহণ করে না।

================================================================================
🇧🇩 4.1 PICTURE – RELATED API
================================================================================

📌 Picture:
   - Recorded drawing commands-এর immutable object।

1. approximateBytesUsed → int
   - Picture-এর estimated memory usage in bytes।

2. approximateOpCount → int
   - Recorded drawing operations-এর approximate count।

3. toImage(int width, int height) → Future<Image>
   - Picture নির্দিষ্ট pixel dimensions-এ rasterize করে Image ফেরত দেয়।

4. toImageSync(int width, int height) → Image
   - Synchronous rasterization; UI thread-এ expensive হতে পারে।

5. dispose() → void
   - Picture-এর native resources release করে।

📌 Picture ব্যবহার শেষ হলে dispose() করো।

================================================================================
🇧🇩 4.2 PICTURE VS IMAGE
================================================================================

1. Picture
   - Vector-like recorded drawing operations।
   - drawPicture() দিয়ে Canvas-এ replay করা যায়।
   - toImage() দিয়ে raster Image তৈরি করা যায়।

2. Image
   - Raster pixel data।
   - Canvas.drawImage()/RawImage widget দিয়ে render করা যায়।
   - Image resource-ও ব্যবহার শেষে dispose() করতে হয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Canvas
   - Drawing commands execute/record করে।

2. Picture
   - Recorded drawing commands ধারণ করে।

3. Image
   - Rasterized pixel data।

4. Rect
   - Recording cull bounds।

5. CustomPainter
   - CustomPaint-এর drawing delegate।

6. CustomPaint
   - CustomPainter render করে।

7. SceneBuilder
   - Low-level compositing scene তৈরি করে।

8. Offset
   - Drawing position।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Record and replay

final recorder = PictureRecorder();
final recordingCanvas = Canvas(recorder);

recordingCanvas.drawCircle(
  const Offset(50, 50),
  30,
  Paint()..color = Colors.teal,
);

final picture = recorder.endRecording();

canvas.drawPicture(picture);
picture.dispose();

📌 B. Rasterize Picture

final recorder = PictureRecorder();
final recordingCanvas = Canvas(recorder);

recordingCanvas.drawRect(
  const Rect.fromLTWH(0, 0, 100, 100),
  Paint()..color = Colors.teal,
);

final picture = recorder.endRecording();
final image = await picture.toImage(100, 100);
picture.dispose();

// Use image with RawImage/Canvas.drawImage, then dispose image when finished.

📌 C. Check recording state

final recorder = PictureRecorder();
assert(recorder.isRecording);

final canvas = Canvas(recorder);
canvas.drawColor(Colors.white, BlendMode.src);
final picture = recorder.endRecording();

assert(!recorder.isRecording);
picture.dispose();

📌 D. Performance
   - Static drawing বারবার record না করে Picture cache করার use case বিবেচনা করো।
   - Picture.toImageSync() UI thread block করতে পারে; প্রয়োজন হলে asynchronous toImage() ব্যবহার করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- PictureRecorder
- Picture
- Canvas
- Image
- Rect
- Offset
- Paint
- CustomPainter
- CustomPaint
- RawImage
- SceneBuilder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a PictureRecorder.
2. Draw a circle and rectangle on its Canvas.
3. Check isRecording before endRecording().
4. Call endRecording() and inspect the Picture.
5. Replay the Picture using drawPicture().
6. Dispose the Picture after use.
7. Convert Picture to Image using toImage().
8. Compare Picture and Image memory/use cases.
9. Cache a static Picture and reuse it.
10. Build a custom chart using recorded drawing commands.

================================================================================
*/
