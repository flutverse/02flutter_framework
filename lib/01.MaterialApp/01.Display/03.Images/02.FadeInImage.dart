import 'package:material_ui/material_ui.dart';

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
      theme: ThemeData(colorSchemeSeed: Colors.teal),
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
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. MaterialApp অ্যাপের root widget হিসেবে কাজ করছে।
2. Scaffold একটি Material page structure তৈরি করছে।
3. Center FadeInImage widget-টিকে page-এর কেন্দ্রে রাখছে।
4. placeholder parameter-এ loading অবস্থায় দেখানোর ImageProvider দেওয়া হয়েছে।
5. image parameter-এ final image-এর ImageProvider দেওয়া হয়েছে।
6. width, height এবং fit image-এর display size ও fitting নিয়ন্ত্রণ করে।
7. Image load হলে FadeInImage placeholder ও final image-এর মধ্যে fade
   transition পরিচালনা করে।

================================================================================
*/

/*

================================================================================
🇧🇩 3. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: FadeInImage)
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
   - fadeOutDuration: placeholder fade-out সময়কাল (default: 300ms)।
   - fadeInDuration: ফাইনাল ইমেজ ফেড-ইন সময়কাল (default: 700ms).
   - fadeOutCurve: Curves.easeOut.
   - fadeInCurve: Curves.easeIn.
   - width / height: ডিসপ্লে সাইজ।
   - fit: BoxFit.
   - alignment: AlignmentGeometry.
   - placeholderErrorBuilder / imageErrorBuilder: placeholder বা final image লোডে error হলে replacement UI.
   - placeholderFit / placeholderFilterQuality: placeholder image-এর fit ও quality.
   - placeholderColor / placeholderColorBlendMode: placeholder image-এর tint.
   - repeat / matchTextDirection / excludeFromSemantics: image display ও accessibility settings.

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Placeholder + fade transition।
   - ফাইনাল ইমেজ ধীরে ধীরে আবির্ভূত হয়.
   - লোডিং placeholder সেট করা যায় (asset/network/memory).

4. Child Relationship:
   - FadeInImage একটি Leaf Widget।
   - এর নিজস্ব কোনো child parameter নেই।
   - অন্য Widget-এর child হিসেবে ব্যবহার করা যায়।

5. State Management:
   - FadeInImage একটি StatefulWidget।
   - এটি image stream ও fade animation পরিচালনার জন্য State ব্যবহার করে।
   - Parent rebuild হলে নতুন configuration অনুযায়ী আপডেট হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - fadeOutDuration ডিফল্ট 300ms এবং fadeOutCurve হলো Curves.easeOut।
   - fadeInDuration ডিফল্ট 700ms এবং fadeInCurve হলো Curves.easeIn।
   - Placeholder এবং final image-এর জন্য আলাদা error builder ব্যবহার করা যায়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - FadeInImage কনস্ট্রাক্টরের প্যারামিটার শিখা।
   - placeholder থেকে final image-এর fade ট্রানজিশন শিখা।
   - fadeInDuration, fadeOutDuration ও তাদের curve কাস্টমাইজ করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – FADEINIMAGE
================================================================================

FadeInImage(
  // 1. placeholder (Required named parameter)
  // Type: ImageProvider<Object>
  // Default: No default value
  placeholder: const NetworkImage('https://picsum.photos/20'),

  // 2. image (Required)
  // Type: ImageProvider<Object>
  // Default: No default value
  image: const NetworkImage('https://picsum.photos/240'),

  // 3. key
  // Type: Key?
  // Default: null
  key: null,

  // 4. placeholderErrorBuilder
  // Type: ImageErrorWidgetBuilder?
  // Default: null
  placeholderErrorBuilder: null,

  // 5. imageErrorBuilder
  // Type: ImageErrorWidgetBuilder?
  // Default: null
  imageErrorBuilder: null,

  // 6. excludeFromSemantics
  // Type: bool
  // Default: false
  excludeFromSemantics: false,

  // 7. imageSemanticLabel
  // Type: String?
  // Default: null
  imageSemanticLabel: null,

  // 8. fadeOutDuration
  // Type: Duration
  // Default: Duration(milliseconds: 300)
  fadeOutDuration: const Duration(milliseconds: 300),

  // 9. fadeOutCurve
  // Type: Curve
  // Default: Curves.easeOut
  fadeOutCurve: Curves.easeOut,

  // 10. fadeInDuration
  // Type: Duration
  // Default: Duration(milliseconds: 700)
  fadeInDuration: const Duration(milliseconds: 700),

  // 11. fadeInCurve
  // Type: Curve
  // Default: Curves.easeIn
  fadeInCurve: Curves.easeIn,

  // 12. color
  // Type: Color?
  // Default: null
  color: null,

  // 13. colorBlendMode
  // Type: BlendMode?
  // Default: null
  colorBlendMode: null,

  // 14. placeholderColor
  // Type: Color?
  // Default: null
  placeholderColor: null,

  // 15. placeholderColorBlendMode
  // Type: BlendMode?
  // Default: null
  placeholderColorBlendMode: null,

  // 16. width
  // Type: double?
  // Default: null
  width: null,

  // 17. height
  // Type: double?
  // Default: null
  height: null,

  // 18. fit
  // Type: BoxFit?
  // Default: null
  fit: null,

  // 19. placeholderFit
  // Type: BoxFit?
  // Default: null
  placeholderFit: null,

  // 20. filterQuality
  // Type: FilterQuality
  // Default: FilterQuality.medium
  filterQuality: FilterQuality.medium,

  // 21. placeholderFilterQuality
  // Type: FilterQuality?
  // Default: null
  placeholderFilterQuality: null,

  // 22. alignment
  // Type: AlignmentGeometry
  // Default: Alignment.center
  alignment: Alignment.center,

  // 23. repeat
  // Type: ImageRepeat
  // Default: ImageRepeat.noRepeat
  repeat: ImageRepeat.noRepeat,

  // 24. matchTextDirection
  // Type: bool
  // Default: false
  matchTextDirection: false,
);


================================================================================
🇧🇩 4.1 IMAGEPROVIDER / BOXFIT – RELEVANT API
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
================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ImageProvider
   - Placeholder এবং final image-এর source সরবরাহ করে।

2. AssetImage
   - Application asset bundle থেকে placeholder বা image load করে।

3. NetworkImage
   - Network URL থেকে placeholder বা final image load করে।

4. MemoryImage
   - Memory-তে থাকা encoded image bytes থেকে image load করে।

5. BoxFit
   - Placeholder এবং final image কীভাবে available bounds-এ fit হবে তা নির্ধারণ করে।

6. ImageErrorWidgetBuilder
   - Placeholder বা final image load ব্যর্থ হলে fallback widget তৈরি করে।

7. FadeInImage.assetNetwork()
   - Asset placeholder এবং network final image ব্যবহারের convenience constructor।

8. FadeInImage.memoryNetwork()
   - Memory placeholder এবং network final image ব্যবহারের convenience constructor।

================================================================================
*/

/*
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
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
  fit: BoxFit.cover,
);

📌 C. FadeInImage.assetNetwork Constructor

FadeInImage.assetNetwork(
  placeholder: 'assets/placeholder.jpg',
  image: 'https://picsum.photos/240',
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



================================================================================
*/
/*
================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- FadeInImage
- Image
- ImageProvider
- AssetImage
- NetworkImage
- MemoryImage
- BoxFit
- ImageErrorWidgetBuilder
- FadeTransition
- Curve
- Duration

================================================================================
*/

/*
================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Display a FadeInImage with placeholder and final image.
2. Change fadeInDuration to 1 second.
3. Set fadeOutDuration to 200ms.
4. Use AssetImage placeholder + NetworkImage final.
5. Use imageErrorBuilder to show error icon.
6. Change fadeInCurve to Curves.easeOut.
7. Compare FadeInImage with Image and its loadingBuilder/frameBuilder.

================================================================================
*/