import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const RawImagePracticeApp());
}

class RawImagePracticeApp extends StatelessWidget {
  const RawImagePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('RawImage Practice')),
        body: Center(
          child: RawImage(
            image: null,
            width: 200,
            height: 120,
            scale: 1.0,
            filterQuality: FilterQuality.medium,
          ),
        ),
      ),
    );
  }
}
/*

================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: RawImage)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 RawImage ]

📌 RawImage-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - low-level raw image rendering-এর parameter শেখানো।
   - dart:ui Image থেকে সরাসরি পিক্সেল প্রদর্শন করা।
   - ImageProvider ছাড়াই সরাসরি ইমেজ রেন্ডার করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - image (required): dart:ui Image - ডিকোড করা ইমেজ অবজেক্ট।
   - width / height: ডিসপ্লে সাইজ।
   - scale: double - পিক্সেল স্কেল (default 1.0).
   - alignment: AlignmentGeometry - ছবির অবস্থান।
   - repeat: ImageRepeat - বারবার টাইল।
   - filterQuality: FilterQuality - স্কেলিং কোয়ালিটি।
   - fit: BoxFit? - ফিটিং মোড (nullable).
   - color / colorBlendMode: টিন্ট।
   - isAntiAlias: অ্যান্টি-অ্যালিয়াস।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - dart:ui Image সরাসরি রেন্ডার করে।
   - ImageProvider-এর প্রয়োজন নেই।
   - লো-লেভেল রেন্ডারিং কন্ট্রোল।

4. Child Relationship:
   - RawImage একটি Leaf Widget।
   - এর নিজস্ব কোনো child parameter নেই।
   - অন্য Widget-এর child হিসেবে ব্যবহার করা যায়।

5. State Management:
   - RawImage একটি StatelessWidget।
   - নিজে কোনো স্টেট রক্ষণাবেক্ষণ করে না।
   - Parent rebuild হলে ইমেজ আপডেট হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - ImageProvider-এর বদলে dart:ui.dart থেকে Image ব্যবহার করতে হয়।
   - decodeImageFromList (dart:ui) দিয়ে ইমেজ তৈরি করা হয়।
   - সাধারণ অ্যাপে Image widget-এর বদলে ব্যবহার করা হয় খুবই বিরল।

📌 শেখার লক্ষ্য (Learning Objectives):
   - RawImage কনস্ট্রাক্টরের প্যারামিটার শিখা।
   - dart:ui Image বনাম ImageProvider পার্থক্য বোঝা।
   - scale ও filterQuality প্রয়োগ করা।

================================================================================
🇧🇩 3. RAWIMAGE – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

RawImage(
  // 1. image (Required)
  // Type: Image? (dart:ui Image)
  // Required: Yes
  // Default: No default value
  image: null,

  // 2. key
  // Type: Key?
  // Default: null
  key: null,

  // 3. width
  // Type: double?
  // Default: null
  width: null,

  // 4. height
  // Type: double?
  // Default: null
  height: null,

  // 5. scale
  // Type: double
  // Default: 1.0
  // Values: Any positive double
  scale: 1.0,

  // 6. alignment
  // Type: AlignmentGeometry
  // Default: Alignment.center
  // Values: Alignment.center, .topLeft, .bottomRight, etc.
  alignment: Alignment.center,

  // 7. repeat
  // Type: ImageRepeat
  // Default: ImageRepeat.noRepeat
  repeat: ImageRepeat.noRepeat,

  // 8. centerSlice
  // Type: Rect?
  // Default: null
  centerSlice: null,

  // 9. fit
  // Type: BoxFit?
  // Default: null
  fit: null,

  // 10. filterQuality
  // Type: FilterQuality
  // Default: FilterQuality.medium
  // Values: none, low, medium, high
  filterQuality: FilterQuality.medium,

  // 11. color
  // Type: Color?
  // Default: null
  color: null,

  // 12. colorBlendMode
  // Type: BlendMode?
  // Default: null
  colorBlendMode: null,

  // 13. isAntiAlias
  // Type: bool
  // Default: false
  isAntiAlias: false,

  // 14. opacity
  // Type: Animation<double>?
  // Default: null
  opacity: null,
);


================================================================================
🇧🇩 4. BOXFIT / FILTERQUALITY – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

// BoxFit (enum)
// Values:
//   BoxFit.contain
//   BoxFit.cover
//   BoxFit.fill
//   BoxFit.fitWidth
//   BoxFit.fitHeight
//   BoxFit.none
//   BoxFit.scaleDown

// FilterQuality (enum)
// Values:
//   FilterQuality.none    - no filtering (fastest, pixelated)
//   FilterQuality.low     - fast bilinear
//   FilterQuality.medium  - medium (default)
//   FilterQuality.high    - slow, high quality bicubic


================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic RawImage with null image

RawImage(
  image: null,
  width: 200,
  height: 120,
  scale: 1.0,
);

📌 B. RawImage with decoded dart:ui Image

FutureBuilder<Image>(
  future: _decodeImageFromList(bytes),
  builder: (context, snapshot) {
    if (!snapshot.hasData) return const SizedBox.shrink();
    return RawImage(
      image: snapshot.data!,
      width: 200,
      height: 120,
    );
  },
);

📌 C. RawImage with FilterQuality.change

RawImage(
  image: uiImage,
  filterQuality: FilterQuality.high,
  isAntiAlias: true,
);

📌 G. Important Related Widgets:
   - RawImage
   - Image
   - FadeInImage
   - ImageIcon
   - BoxFit
   - FilterQuality

📌 H. Practice Tasks:
   1. Create a RawImage with null image and size.
   2. Decode a dart:ui Image from bytes and display with RawImage.
   3. Change scale from 1.0 to 2.0.
   4. Test each FilterQuality value.
   5. Apply fit: BoxFit.cover to RawImage.
   6. Compare RawImage vs Image widget behavior.
   7. Tint a RawImage with color and colorBlendMode.

================================================================================
*/