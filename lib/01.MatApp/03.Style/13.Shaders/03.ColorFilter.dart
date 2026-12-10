// File: 03.ColorFilter.dart
import 'dart:ui';

import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ColorFilterPracticeApp());

class ColorFilterPracticeApp extends StatelessWidget {
  const ColorFilterPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('03.ColorFilter Practice'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: ColorFiltered(
            colorFilter: const ColorFilter.mode(Colors.blue, BlendMode.srcIn),
            child: Container(
              width: 200,
              height: 150,
              color: Colors.amber,
              child: const Center(child: Text("Color Filter", style: TextStyle(fontSize: 20, color: Colors.white))),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ColorFilter)
================================================================================

📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ ColorFiltered(colorFilter: ColorFilter.mode(...))

📌 ColorFilter-এর মূল কাজ ও ভূমিকা:

1. উদ्दেশ্য:
   - ColorFilter.mode() এবং ColorFilter.matrix() দিয়ে color transform তৈরি করা।

2. Constructor/Factory methods:
   - ColorFilter.mode(Color color, BlendMode blendMode)
   - ColorFilter.matrix(Float64List matrix)
   - ColorFilter.linearToSrgbGamma()
   - ColorFilter.srgbToLinearGamma()

3. প্রধান বৈশিষ্ট্য:
   - Blend-mode color filter
   - Matrix color filter
   - Gamma correction

4. Child Relationship:
   - ColorFilter কোনো widget নয়; ColorFiltered/BackdropFilter/Shader-এ ব্যবহার করা হয়।

5. State Management:
   - Immutable value, কোনো state নেই।

6. গুরুত্বপূর্ণ বিষয়:
   - dart:ui import প্রয়োজন।
   - BlendMode.srcIn সাধারণত child কে রঙিন করতে ব্যবহৃত হয়।

📌 শেখার লক্ষ্য:
   - ColorFilter.mode ব্যবহার।
   - ColorFilter.matrix বোঝা।
   - ColorFiltered-এ প্রয়োগ করা।

================================================================================
🇧🇩 3. COLORFILTER – ALL CONSTRUCTORS WITH DEFAULT VALUES
================================================================================


// 1. ColorFilter.mode(Color color, BlendMode blendMode)
const ColorFilter.mode(Colors.blue, BlendMode.srcIn);

// 2. ColorFilter.matrix(Float64List matrix)
ColorFilter.matrix(Float64List.fromList([
  1, 0, 0, 0, 0,
  0, 1, 0, 0, 0,
  0, 0, 1, 0, 0,
  0, 0, 0, 1, 0,
]));

// 3. ColorFilter.linearToSrgbGamma()
const ColorFilter.linearToSrgbGamma();

// 4. ColorFilter.srgbToLinearGamma()
const ColorFilter.srgbToLinearGamma();

/*
================================================================================
🇧🇩 4. COLORIZED / IMAGE FILTERED COMPANION CLASS – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
*/

ColorFiltered(
  // 1. colorFilter
  // Type: ColorFilter (required)
  colorFilter: const ColorFilter.mode(Colors.blue, BlendMode.srcIn),

  // 2. child
  // Type: Widget?
  // Default: null
  child: null,
);

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
*/

// 📌 A. Blend mode filter
// ColorFilter(colorFilter: const ColorFilter.mode(Colors.red, BlendMode.srcIn), child: ...)

// 📌 B. Matrix filter (grayscale)
// ColorFilter.matrix(Float64List.fromList([0.2126,0.7152,0.0722,0,0, ...]))

// 📌 C. Gamma filters
// ColorFilter.linearToSrgbGamma()
// ColorFilter.srgbToLinearGamma()

// 📌 G. Important Related Widgets:
//   - ColorFilter, ColorFiltered, BackdropFilter, ImageFilter

// 📌 H. Practice Tasks:
//   1. Apply blend-mode tint to an image.
//   2. Grayscale using matrix.
//   3. Invert colors using matrix.
//   4. Use linearToSrgbGamma.
//   5. Use srgbToLinearGamma.
//   6. Apply to Text via ColorFiltered.
//   7. Combine multiple color filters.

================================================================================
*/
