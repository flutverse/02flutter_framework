// File: 02.ImageFilter.dart
import 'dart:ui';

import 'package:flutter/material.dart';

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
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('02.ImageFilter Practice'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
            child: Container(
              width: 240,
              height: 140,
              color: Colors.white24,
              child: const Center(child: Text("Blur effect")),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ImageFilter)
================================================================================

📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ BackdropFilter(filter: ImageFilter.blur(...))

📌 ImageFilter-এর মূল কাজ ও ভূমিকা:

1. উদ্দেশ্য:
   - Image/Backdrop-এ blur, dilate, erode, matrix transform প্রয়োগ করা।

2. Factory methods:
   - ImageFilter.blur(sigmaX, sigmaY, tileMode)
   - ImageFilter.dilate(radiusX, radiusY)
   - ImageFilter.erode(radiusX, radiusY)
   - ImageFilter.matrix (Matrix4)
   - ImageFilter.compose (outer, inner)

3. প্রধান বৈশিষ্ট্য:
   - Blur, dilate, erode
   - Matrix transform
   - Composition

4. Child Relationship:
   - ImageFilter একটি filter object, widget নয়; BackdropFilter/ColorFiltered-এ ব্যবহার হয়।

5. State Management:
   - StatelessWidget নয়; immutable filter value।

6. গুরুত্বপূর্ণ বিষয়:
   - dart:ui import প্রয়োজন।
   - BackdropFilter-এ filter param required।

📌 শেখার লক্ষ্য:
   - ImageFilter.blur ব্যবহার।
   - BackdropFilter integration।
   - TileMode বোঝা।

================================================================================
🇧🇩 3. IMAGEFILTER – FACTORY METHODS WITH DEFAULT VALUES
================================================================================


// ImageFilter.blur({
//   double sigmaX = 0.0,
//   double sigmaY = 0.0,
//   TileMode tileMode = TileMode.clamp,
// })
ImageFilter.blur(sigmaX: 4, sigmaY: 4, tileMode: TileMode.clamp);

// ImageFilter.dilate({double radiusX = 0.0, double radiusY = 0.0})
ImageFilter.dilate(radiusX: 2, radiusY: 2);

// ImageFilter.erode({double radiusX = 0.0, double radiusY = 0.0})
ImageFilter.erode(radiusX: 2, radiusY: 2);

// ImageFilter.matrix(Matrix4 matrix, {FilterQuality filterQuality = FilterQuality.low})
// ImageFilter.compose({required ImageFilter outer, required ImageFilter inner})

/*
================================================================================
🇧🇩 4. BACKDROPFILTER – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
*/

BackdropFilter(
  // 1. filter (required)
  // Type: ImageFilter
  filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),

  // 2. blendMode
  // Type: BlendMode
  // Default: BlendMode.srcOver (Flutter 3.22+)
  blendMode: BlendMode.srcOver,

  // 3. child
  // Type: Widget?
  child: null,
);

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
*/

// 📌 A. Blur background
// BackdropFilter(filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), child: ...)

// 📌 B. Matrix transform filter
// ImageFilter.matrix(Matrix4.rotationZ(0.5))

// 📌 C. Compose filters
// ImageFilter.compose(outer: ImageFilter.blur(sigmaX: 4, sigmaY: 4), inner: ImageFilter.dilate(radiusX: 2, radiusY: 2))

// 📌 G. Important Related Widgets:
//   - BackdropFilter, ColorFiltered, ShaderMask, ImageFilter

// 📌 H. Practice Tasks:
//   1. Apply blur to a container.
//   2. Use dilate/erode.
//   3. Compose two filters.
//   4. Use matrix transform.
//   5. Apply to an image.
//   6. Adjust tileMode.
//   7. Animate blur sigma.

================================================================================
*/
