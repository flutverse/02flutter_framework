import 'package:flutter/material.dart';
import 'dart:typed_data';
import 'dart:ui' as ui;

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
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('RawImage Practice')),
        body: const Center(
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
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. MaterialApp অ্যাপের root widget হিসেবে কাজ করছে।
2. Scaffold একটি Material page structure তৈরি করছে।
3. Center RawImage widget-টিকে page-এর কেন্দ্রে রাখছে।
4. RawImage-এর image parameter-এ null দেওয়া হয়েছে; তাই কোনো image paint হবে না।
5. width ও height RawImage-এর layout dimensions নির্ধারণ করে।
6. scale এবং filterQuality image-এর rendering ও sampling behavior নিয়ন্ত্রণ করে।

📌 এই runnable example-টি RawImage-এর empty state দেখায়। বাস্তব image
   প্রদর্শনের জন্য আগে dart:ui Image decode করে image parameter-এ দিতে হবে।

================================================================================
*/

/*

================================================================================
🇧🇩 3. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: RawImage)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 RawImage ]

📌 RawImage-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - low-level raw image rendering-এর parameter শেখানো।
   - dart:ui Image থেকে সরাসরি পিক্সেল প্রদর্শন করা।
   - ImageProvider ছাড়াই সরাসরি ইমেজ রেন্ডার করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - image: ui.Image? - ডিকোড করা ইমেজ; এটি optional এবং default null।
   - width / height: ডিসপ্লে সাইজ।
   - scale: double - পিক্সেল স্কেল (default 1.0)।
   - alignment: AlignmentGeometry - ছবির অবস্থান।
   - repeat: ImageRepeat - বারবার টাইল।
   - filterQuality: FilterQuality - স্কেলিং কোয়ালিটি।
   - fit: BoxFit? - ফিটিং মোড (default null)।
   - color / colorBlendMode: টিন্ট।
   - isAntiAlias: অ্যান্টি-অ্যালিয়াস।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - dart:ui Image সরাসরি রেন্ডার করে।
   - ImageProvider-এর প্রয়োজন নেই।
   - লো-লেভেল রেন্ডারিং কন্ট্রোল।

4. Child Relationship:
   - RawImage একটি LeafRenderObjectWidget।
   - এর নিজস্ব কোনো child parameter নেই।
   - অন্য Widget-এর child হিসেবে ব্যবহার করা যায়।

5. State Management:
   - RawImage নিজে কোনো Flutter State সংরক্ষণ করে না।
   - এটি দেওয়া ui.Image আঁকে; image তৈরি বা dispose করে না।

6. গুরুত্বপূর্ণ বিষয়:
   - ui.Image হলো dart:ui-এর decoded image object।
   - ImageDescriptor/instantiateImageCodec-এর মতো API দিয়ে bytes decode করা যায়।
   - RawImage-এ দেওয়া image আর ব্যবহার না হলে creator-কে dispose করতে হয়।
   - সাধারণ অ্যাপে Image widget ব্যবহার করাই সহজ ও বেশি প্রচলিত।

📌 শেখার লক্ষ্য (Learning Objectives):
   - RawImage কনস্ট্রাক্টরের প্যারামিটার শিখা।
   - ui.Image বনাম ImageProvider পার্থক্য বোঝা।
   - scale ও filterQuality প্রয়োগ করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – RAWIMAGE
================================================================================

RawImage(
  // 1. key
  // Type: Key?
  // Default: null
  key: null,

  // 2. image
  // Type: ui.Image?
  // Default: null (optional)
  image: null,

  // 3. debugImageLabel
  // Type: String?
  // Default: null
  debugImageLabel: null,

  // 4. width
  // Type: double?
  // Default: null
  width: null,

  // 5. height
  // Type: double?
  // Default: null
  height: null,

  // 6. scale
  // Type: double
  // Default: 1.0
  scale: 1.0,

  // 7. color
  // Type: Color?
  // Default: null
  color: null,

  // 8. opacity
  // Type: Animation<double>?
  // Default: null
  opacity: null,

  // 9. colorBlendMode
  // Type: BlendMode?
  // Default: null
  colorBlendMode: null,

  // 10. fit
  // Type: BoxFit?
  // Default: null
  fit: null,

  // 11. alignment
  // Type: AlignmentGeometry
  // Default: Alignment.center
  alignment: Alignment.center,

  // 12. repeat
  // Type: ImageRepeat
  // Default: ImageRepeat.noRepeat
  repeat: ImageRepeat.noRepeat,

  // 13. centerSlice
  // Type: Rect?
  // Default: null
  centerSlice: null,

  // 14. matchTextDirection
  // Type: bool
  // Default: false
  matchTextDirection: false,

  // 15. invertColors
  // Type: bool
  // Default: false
  invertColors: false,

  // 16. filterQuality
  // Type: FilterQuality
  // Default: FilterQuality.medium
  filterQuality: FilterQuality.medium,

  // 17. isAntiAlias
  // Type: bool
  // Default: false
  isAntiAlias: false,

  // 18. blendMode
  // Type: BlendMode
  // Default: BlendMode.srcOver
  blendMode: BlendMode.srcOver,
);


================================================================================
🇧🇩 4.1 BOXFIT / FILTERQUALITY – ENUM VALUES
================================================================================

// BoxFit (enum)
// Values: contain, cover, fill, fitWidth, fitHeight, none, scaleDown

// FilterQuality (enum)
// Values:
//   FilterQuality.none    - no filtering (fastest, pixelated)
//   FilterQuality.low     - fast bilinear
//   FilterQuality.medium  - medium quality (default)
//   FilterQuality.high    - higher quality, more expensive


================================================================================
/*
================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. dart:ui Image
   - Decoded image object যা RawImage সরাসরি paint করে।

2. ImageProvider
   - Image এবং ImageIcon-এর মতো high-level widget-এ image source সরবরাহ করে।
   - RawImage সরাসরি ImageProvider গ্রহণ করে না।

3. ui.instantiateImageCodec()
   - Encoded image bytes থেকে Codec তৈরি করে।

4. Codec / FrameInfo
   - Codec থেকে frame পাওয়া যায়; FrameInfo-এর image হলো decoded ui.Image।

5. BoxFit / FilterQuality
   - Image-এর fitting এবং sampling quality নিয়ন্ত্রণ করে।

6. RawImage.dispose ownership note
   - RawImage নিজে দেওয়া ui.Image-এর ownership নেয় না; creator/caller-কে
     image আর ব্যবহার না হলে dispose করতে হয়।

================================================================================
*/

/*
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic RawImage with no image

RawImage(
  image: null,
  width: 200,
  height: 120,
);

// 📌 B. Display an already decoded dart:ui Image
// uiImage must be created elsewhere from image bytes.
RawImage(
  image: uiImage,
  width: 200,
  height: 120,
);

// Example decoder helper (call this from a StatefulWidget or service):
Future<ui.Image> decodeImageFromBytes(Uint8List bytes) async {
  final codec = await ui.instantiateImageCodec(bytes);
  try {
    final frame = await codec.getNextFrame();
    return frame.image;
  } finally {
    codec.dispose();
  }
}

// IMPORTANT:
// The caller owns the returned ui.Image and must call uiImage.dispose()
// when the RawImage no longer needs it. Do not dispose it while still displayed.

📌 C. RawImage with high FilterQuality

RawImage(
  image: uiImage,
  filterQuality: FilterQuality.high,
  isAntiAlias: true,
);



================================================================================
*/
/*
================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- RawImage
- Image
- dart:ui Image
- ImageProvider
- Codec
- FrameInfo
- ImageDescriptor
- BoxFit
- FilterQuality
- ImageRepeat

================================================================================
*/

/*
================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a RawImage with null image and size.
2. Decode a dart:ui Image from bytes and display it with RawImage.
3. Dispose the decoded image when it is no longer used.
4. Change scale from 1.0 to 2.0.
5. Test each FilterQuality value.
6. Apply fit: BoxFit.cover to RawImage.
7. Compare RawImage vs Image widget behavior.
8. Tint a RawImage with color and colorBlendMode.

================================================================================
*/