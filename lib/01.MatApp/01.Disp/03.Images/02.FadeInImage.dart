import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const FadeInImagePracticeApp());
}

class FadeInImagePracticeApp extends StatelessWidget {
  const FadeInImagePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('FadeInImage Practice')),
        body: Center(
          child: FadeInImage(
            placeholder: const NetworkImage('https://picsum.photos/20'),
            image: const NetworkImage('https://picsum.photos/240'),
            width: 240,
            height: 160,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
/*

================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: FadeInImage)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 FadeInImage ]

📌 FadeInImage-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - placeholder থেকে final image-এ fade transition দেখানো।
   - লোডিং সময়ে একটি placeholder প্রদর্শন করা।
   - ছবি লোড সম্পূর্ণ হলে মসৃণ ফেড-ইন অ্যানিমেশন করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - placeholder (required): লোডিং সময়ে প্রদর্শিত ইমেজ।
   - image (required): ফাইনাল ইমেজ সোর্স।
   - placeholderFadeInDuration: fade অ্যানিমেশনের সময়কাল (default: 0ms, no delay).
   - fadeInDuration: ফাইনাল ইমেজ ফেড-ইন সময়কাল (default: 700ms).
   - fadeInCurve: Curves.easeIn.
   - width / height: ডিসপ্লে সাইজ।
   - fit: BoxFit.
   - alignment: AlignmentGeometry.
   - matchTextDirection / excludeFromSemantics / filterQuality / color / colorBlendMode.

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Placeholder + fade transition।
   - ফাইনাল ইমেজ ধীরে ধীরে আবির্ভূত হয়.
   - লোডিং placeholder সেট করা যায় (asset/network/memory).

4. Child Relationship:
   - FadeInImage একটি Leaf Widget।
   - এর নিজস্ব কোনো child parameter নেই।
   - অন্য Widget-এর child হিসেবে ব্যবহার করা যায়।

5. State Management:
   - FadeInImage একটি StatelessWidget।
   - নিজে কোনো স্টেট রক্ষণাবেক্ষণ করে না।
   - Parent rebuild হলে ইমেজ আপডেট হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - placeholderFadeInDuration ডিফল্ট 0ms - অর্থাৎ placeholder সাথে সাথে দেখায়।
   - fadeInDuration ডিফল্ট 700ms - ফাইনাল ইমেজ 700 মিলিসেকেন্ডে ফেড হয়।
   - fadeInCurve ইজিng কার্ভ পরিবর্তন করা যায়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - FadeInImage কনস্ট্রাক্টরের প্যারামিটার শিখা।
   - placeholder থেকে final image-এর fade ট্রানজিশন শিখা।
   - fadeInDuration ও fadeInCurve কাস্টমাইজ করা।

================================================================================
🇧🇩 3. FADEINIMAGE – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

FadeInImage(
  // 1. placeholder (Required)
  // Type: ImageProvider<Object>
  // Required: Yes
  // Default: No default value
  const NetworkImage('https://picsum.photos/20'),

  // 2. image (Required)
  // Type: ImageProvider<Object>
  // Required: Yes
  // Default: No default value
  image: const NetworkImage('https://picsum.photos/240'),

  // 3. key
  // Type: Key?
  // Default: null
  key: null,

  // 4. placeholderFadeInDuration
  // Type: Duration
  // Default: Duration.zero (0ms)
  // Values: Duration(seconds: 1), Duration(milliseconds: 500)
  placeholderFadeInDuration: Duration.zero,

  // 5. fadeInDuration
  // Type: Duration
  // Default: Duration(milliseconds: 700)
  // Values: Duration(seconds: 1), Duration(milliseconds: 300)
  fadeInDuration: const Duration(milliseconds: 700),

  // 6. fadeInCurve
  // Type: Curve
  // Default: Curves.easeIn
  // Values: Curves.easeIn, Curves.linear, Curves.easeOut, etc.
  fadeInCurve: Curves.easeIn,

  // 7. placeholderFadeOutDuration
  // Type: Duration?
  // Default: null (falls back to fadeInDuration)
  placeholderFadeOutDuration: null,

  // 8. fadeInCurvePlaceholderFadeOutCurve
  // Type: Curve?
  // Default: null
  fadeInCurvePlaceholderFadeOutCurve: null,

  // 9. placeholderFadeOutCurve
  // Type: Curve?
  // Default: null
  placeholderFadeOutCurve: null,

  // 10. width
  // Type: double?
  // Default: null
  width: null,

  // 11. height
  // Type: double?
  // Default: null
  height: null,

  // 12. color
  // Type: Color?
  // Default: null
  color: null,

  // 13. colorBlendMode
  // Type: BlendMode?
  // Default: null
  colorBlendMode: null,

  // 14. fit
  // Type: BoxFit?
  // Default: null (BoxFit.contain)
  fit: null,

  // 15. alignment
  // Type: AlignmentGeometry
  // Default: Alignment.center
  alignment: Alignment.center,

  // 16. matchTextDirection
  // Type: bool
  // Default: false
  matchTextDirection: false,

  // 17. filterQuality
  // Type: FilterQuality
  // Default: FilterQuality.low
  filterQuality: FilterQuality.low,

  // 18. excludeFromSemantics
  // Type: bool
  // Default: false
  excludeFromSemantics: false,

  // 19. semanticLabel
  // Type: String?
  // Default: null
  semanticLabel: null,

  // 20. imageErrorBuilder
  // Type: ImageErrorWidgetBuilder?
  // Default: null
  imageErrorBuilder: null,

  // 21. placeholderColor
  // Type: Color?
  // Default: null
  placeholderColor: null,
);


================================================================================
🇧🇩 4. IMAGEPROVIDER / BOXFIT – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

// ImageProvider implementations:
//
// 1. AssetImage
//    - Loads from application assets.
//    AssetImage('assets/images/placeholder.jpg')
//
// 2. NetworkImage
//    - Loads from network URL.
//    NetworkImage('https://picsum.photos/240')
//
// 3. MemoryImage
//    - Loads from bytes.
//    MemoryImage(uint8List)
//
// BoxFit (enum)
// Values:
//   BoxFit.contain
//   BoxFit.cover
//   BoxFit.fill
//   BoxFit.fitWidth
//   BoxFit.fitHeight
//   BoxFit.none
//   BoxFit.scaleDown


================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic FadeInImage

FadeInImage(
  placeholder: const AssetImage('assets/placeholder.jpg'),
  image: const NetworkImage('https://picsum.photos/240'),
  fit: BoxFit.cover,
);

📌 B. FadeInImage with Custom Duration

FadeInImage(
  placeholder: const NetworkImage('https://picsum.photos/20'),
  image: const NetworkImage('https://picsum.photos/400'),
  fadeInDuration: const Duration(seconds: 1),
  placeholderFadeInDuration: const Duration(milliseconds: 100),
  fit: BoxFit.cover,
);

📌 C. FadeInImage.network Constructor

FadeInImage.assetNetwork(
  'assets/placeholder.jpg',
  'https://picsum.photos/240',
  width: 240,
  height: 160,
  fit: BoxFit.cover,
);

📌 D. FadeInImage with errorBuilder

FadeInImage(
  placeholder: const NetworkImage('https://picsum.photos/20'),
  image: const NetworkImage('https://invalid-url.com/img.jpg'),
  imageErrorBuilder: (context, error, stack) => const Icon(Icons.error),
);

📌 G. Important Related Widgets:
   - Image
   - FadeInImage
   - RawImage
   - ImageIcon
   - BoxFit
   - ImageProvider

📌 H. Practice Tasks:
   1. Display a FadeInImage with placeholder and final image.
   2. Change fadeInDuration to 1 second.
   3. Set placeholderFadeInDuration to 200ms.
   4. Use AssetImage placeholder + NetworkImage final.
   5. Use imageErrorBuilder to show error icon.
   6. Change fadeInCurve to Curves.easeOut.
   7. Compare FadeInImage vs Image loading behavior.

================================================================================
*/