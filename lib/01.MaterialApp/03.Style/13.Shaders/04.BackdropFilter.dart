// File: 04.BackdropFilter.dart
import 'dart:ui';

import 'package:flutter/material.dart';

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
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('04.BackdropFilter Practice'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                Container(width: 260, height: 200, color: Colors.purple),
                BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                  child: Container(
                    width: 260,
                    height: 200,
                    color: Colors.white24,
                    alignment: Alignment.center,
                    child: const Text("Frosted glass", style: TextStyle(fontSize: 20, color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: BackdropFilter)
================================================================================

📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ ClipRRect ➔ Stack ➔ [ 🎯 BackdropFilter ]

📌 BackdropFilter-এর মূল কাজ ও ভূমিকা:

1. উদ্দেশ্য:
   - পেছনের content-এ ImageFilter প্রয়োগ করা (blur frosted glass effect)।

2. প্যারামিটার ম্যাপিং:
   - filter: ImageFilter (required)
   - blendMode: BlendMode (Flutter 3.22+)
   - enabled: bool (Flutter 3.22+)
   - child: Widget?

3. প্রধান বৈশিষ্ট্য:
   - Backdrop blur
   - Frosted glass effect
   - BlendMode control
   - Enabled toggle

4. Child Relationship:
   - Single child widget।

5. State Management:
   - StatelessWidget।

6. গুরুত্বপূর্ণ বিষয়:
   - filter param required।
   - Flutter 3.22+ থেকে blendMode এবং enabled param যোগ করা হয়েছে।
   - dart:ui import প্রয়োজন।

📌 শেখার লক্ষ্য:
   - BackdropFilter বোঝা।
   - ImageFilter.blur ব্যবহার।
   - Frosted glass তৈরি করা।

================================================================================
🇧🇩 3. BACKDROPFILTER – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================


BackdropFilter(
  // 1. filter (required)
  // Type: ImageFilter
  // Default: required, no default
  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),

  // 2. blendMode
  // Type: BlendMode
  // Default: BlendMode.srcOver
  // Values: BlendMode.values
  blendMode: BlendMode.srcOver,

  // 3. enabled
  // Type: bool
  // Default: true
  enabled: true,

  // 4. child
  // Type: Widget?
  // Default: null
  child: null,
);

/*
================================================================================
🇧🇩 4. IMAGEFILTER – ALL MAIN FACTORY METHODS WITH DEFAULT VALUES
================================================================================
*/

// 1. ImageFilter.blur({
//   double sigmaX = 0.0,
//   double sigmaY = 0.0,
//   TileMode tileMode = TileMode.clamp,
// })
ImageFilter.blur(sigmaX: 4, sigmaY: 4, tileMode: TileMode.clamp);

// 2. ImageFilter.dilate({double radiusX = 0.0, double radiusY = 0.0})
ImageFilter.dilate(radiusX: 2, radiusY: 2);

// 3. ImageFilter.erode({double radiusX = 0.0, double radiusY = 0.0})
ImageFilter.erode(radiusX: 2, radiusY: 2);

// 4. ImageFilter.matrix(Matrix4 matrix, {FilterQuality filterQuality = FilterQuality.low})
// 5. ImageFilter.compose({required ImageFilter outer, required ImageFilter inner})

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
*/

// 📌 A. Frosted glass blur
// BackdropFilter(filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), child: ...)

// 📌 B. Rounded frosted glass
// ClipRRect(child: BackdropFilter(...))

// 📌 C. Toggle with enabled
// BackdropFilter(filter: ..., enabled: true/false)

// 📌 D. BlendMode customization
// BackdropFilter(filter: ..., blendMode: BlendMode.color)

// 📌 G. Important Related Widgets:
//   - BackdropFilter, ImageFilter, ColorFiltered, ShaderMask

// 📌 H. Practice Tasks:
//   1. Apply blur to a background.
//   2. Create frosted glass card.
//   3. Toggle enabled.
//   4. Change blendMode.
//   5. Combine with ClipRRect.
//   6. Use dilate/erode.
//   7. Animate blur.

================================================================================
*/
