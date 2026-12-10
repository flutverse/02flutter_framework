// File: 01.ShaderMask.dart
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ShaderMaskPracticeApp());

class ShaderMaskPracticeApp extends StatelessWidget {
  const ShaderMaskPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('01.ShaderMask Practice'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Colors.deepPurple, Colors.orange],
            ).createShader(bounds),
            blendMode: BlendMode.srcIn,
            child: const Text(
              "Shader Mask",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ShaderMask)
================================================================================

📌 উইজেটটির অবস্থান:
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ShaderMask ]

📌 ShaderMask-এর মূল কাজ ও ভূমিকা:

1. উদ্দেশ্য:
   - child widget-এর উপর shader প্রয়োগ করা।
   - gradient/color shader দিয়ে text/icon/image কে stylize করা।

2. প্যারামিটার ম্যাপিং:
   - shaderCallback: ShaderCallback (required) - bounds থেকে Shader তৈরি।
   - blendMode: BlendMode - কিভাবে shader ও child blend হবে।
   - child: Widget? - যে widget-এ shader প্রয়োগ হবে।

3. প্রধান বৈশিষ্ট্য:
   - Shader application on child
   - BlendMode control
   - Bounds-based shader creation

4. Child Relationship:
   - Single child widget।

5. State Management:
   - StatelessWidget।

6. গুরুত্বপূর্ণ বিষয়:
   - srcIn blendMode সাধারণত text gradient-এ ব্যবহার হয়।
   - shaderCallback bounds পায় যাতে responsive shader তৈরি করা যায়।

📌 শেখার লক্ষ্য:
   - ShaderCallback ব্যবহার।
   - LinearGradient.createShader।
   - BlendMode বোঝা।

================================================================================
🇧🇩 3. SHADERMASK – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================


Widget shaderMaskPropertiesExample() => ShaderMask(
  // 1. shaderCallback
  // Type: ShaderCallback (required)
  // Values: (Rect bounds) => Shader
  shaderCallback: (bounds) => const LinearGradient(
    colors: [Colors.deepPurple, Colors.orange],
  ).createShader(bounds),

  // 2. blendMode
  // Type: BlendMode
  // Values: BlendMode.values (srcIn, dstIn, srcOver, etc.)
  blendMode: BlendMode.srcIn,

  // 3. child
  // Type: Widget?
  child: const Text('ShaderMask example'),
);

/*
================================================================================
🇧🇩 4. SHADER – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================
*/

// Shader is an abstract class from dart:ui; concrete: LinearGradient.createShader,
// RadialGradient.createShader, SweepGradient.createShader, ImageShader, etc.

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================
*/

// 📌 A. Text with gradient
// ShaderMask(
//   shaderCallback: (b) => const LinearGradient(colors: [Colors.red, Colors.blue]).createShader(b),
//   blendMode: BlendMode.srcIn,
//   child: const Text("Gradient Text", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
// );

// 📌 B. Icon gradient
// ShaderMask(
//   shaderCallback: (b) => const LinearGradient(colors: [Colors.purple, Colors.pink]).createShader(b),
//   blendMode: BlendMode.srcIn,
//   child: const Icon(Icons.favorite, size: 80),
// );

// 📌 G. Important Related Widgets:
//   - ShaderMask, ColorFiltered, BackdropFilter, ImageFilter

// 📌 H. Practice Tasks:
//   1. Apply gradient to Text.
//   2. Apply gradient to Icon.
//   3. Try different BlendMode values.
//   4. Use RadialGradient shader.
//   5. Animate gradient colors.
//   6. Apply to Image.
//   7. Combine with ClipRRect.

================================================================================
*/
