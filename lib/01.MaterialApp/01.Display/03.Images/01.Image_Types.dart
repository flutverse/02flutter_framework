import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const ImageTypesPracticeApp());
}

class ImageTypesPracticeApp extends StatelessWidget {
  const ImageTypesPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Image Types Practice')),
        body: Center(
          child: Image(
            image: const NetworkImage('https://picsum.photos/240'),
            width: 240,
            height: 160,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stack) =>
                const Icon(Icons.broken_image),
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
3. Center Image widget-টিকে page-এর কেন্দ্রে রাখছে।
4. Image-এর required named parameter image-এ NetworkImage দেওয়া হয়েছে।
5. width ও height image-এর logical display dimensions নির্ধারণ করে।
6. fit: BoxFit.cover নির্ধারিত জায়গা পূরণ করতে image crop করতে পারে।
7. errorBuilder image load ব্যর্থ হলে fallback widget দেখায়।

================================================================================
*/

/*

================================================================================
🇧🇩 3. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Image)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Image ]

📌 Image-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - ImageProvider-এর বিভিন্ন source ধারণা দেখানো (Asset, Network, Memory, File)।
   - বিভিন্ন ImageProvider থেকে ইমেজ লোড করা।
   - fit, filterQuality, repeat ইত্যাদি নিয়ন্ত্রণ করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - image (required): ImageProvider - ছবির উৎস।
   - width / height: ডিসপ্লে সাইজ (logical pixels)।
   - fit: BoxFit - কনটেইনারে ছবির ফিটিং মোড।
   - alignment: AlignmentGeometry - ছবির অবস্থান।
   - repeat: ImageRepeat - বারবার টাইল।
   - errorBuilder: ImageErrorWidgetBuilder.
   - loadingBuilder: ImageLoadingBuilder.
   - frameBuilder: FrameBuilder.
   - color / colorBlendMode: টিন্ট ও ব্লেন্ড।
   - filterQuality: FilterQuality - স্কেলিং কোয়ালিটি।
   - gaplessPlayback: সোর্স পরিবর্তনে পুরানো ফ্রেম রাখা।
   - isAntiAlias / semanticLabel / excludeFromSemantics: অ্যান্টি-অ্যালিয়াস ও অ্যাক্সেসিবিলিটি।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - AssetImage, NetworkImage, MemoryImage, FileImage থেকে সোর্স লোড হয়।
   - BoxFit দিয়ে ছবি কীভাবে কনটেইনারের ভেতরে ফিট হয় তা নিয়ন্ত্রণ করা হয়।
   - errorBuilder দিয়ে ছবি লোড ব্যর্থ হলে তার বদলে কাস্টম UI দেখানো যায়।

4. Child Relationship:
   - Image একটি Leaf Widget।
   - এর নিজস্ব কোনো child parameter নেই।
   - অন্য Widget-এর child হিসেবে ব্যবহার করা যায়।

5. State Management:
   - Image একটি StatefulWidget।
   - এটি image loading ও frame updates পরিচালনার জন্য State ব্যবহার করে।
   - Parent rebuild হলে নতুন configuration অনুযায়ী আপডেট হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - AssetImage('assets/...') ব্যবহারে pubspec.yaml-এ asset যোগ করতে হয়।
   - NetworkImage-এর জন্য URL required।
   - Image.asset() হলো named constructor; এটি AssetImage ব্যবহারের সংক্ষিপ্ত পদ্ধতি।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Image কনস্ট্রাক্টরের প্যারামিটার শিখা।
   - AssetImage, NetworkImage, MemoryImage-এর ব্যবহার শিখা।
   - BoxFit-এর বিভিন্ন মান শিখা।
   - errorBuilder ও loadingBuilder ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – IMAGE
================================================================================

Image(
  // image (Required named parameter)
  // Type: ImageProvider<Object>
  // Default: No default value
  // Values: AssetImage(...), NetworkImage(...), MemoryImage(...), FileImage(...)
  image: const NetworkImage('https://picsum.photos/240'),

  // 2. key
  // Type: Key?
  // Default: null
  key: null,

  // 3. width
  // Type: double?
  // Default: null (natural image width)
  // Values: Any positive double
  width: null,

  // 4. height
  // Type: double?
  // Default: null (natural image height)
  // Values: Any positive double
  height: null,

  // 5. color
  // Type: Color?
  // Default: null
  // Values: Any Color (tint applied)
  color: null,

  // 6. colorBlendMode
  // Type: BlendMode?
  // Default: null
  // Values: BlendMode.srcOver, BlendMode.srcIn, BlendMode.dstIn, BlendMode.multiply, etc.
  colorBlendMode: null,

  // 7. fit
  // Type: BoxFit?
  // Default: null; effective behavior depends on layout and centerSlice (see paintImage).
  // Values:
  // BoxFit.contain
  // BoxFit.cover
  // BoxFit.fill
  // BoxFit.fitWidth
  // BoxFit.fitHeight
  // BoxFit.none
  // BoxFit.scaleDown
  fit: null,

  // 8. alignment
  // Type: AlignmentGeometry
  // Default: Alignment.center
  // Values: Alignment.center, Alignment.topLeft, Alignment.bottomRight, etc.
  alignment: Alignment.center,

  // 9. repeat
  // Type: ImageRepeat
  // Default: ImageRepeat.noRepeat
  // Values: ImageRepeat.noRepeat, .repeat, .repeatX, .repeatY
  repeat: ImageRepeat.noRepeat,

  // 10. centerSlice
  // Type: Rect?
  // Default: null
  centerSlice: null,

  // 11. matchTextDirection
  // Type: bool
  // Default: false
  // Values: true, false
  matchTextDirection: false,

  // 12. gaplessPlayback
  // Type: bool
  // Default: false
  // Values: true, false
  gaplessPlayback: false,

  // 13. isAntiAlias
  // Type: bool
  // Default: false
  // Values: true, false
  isAntiAlias: false,

  // 14. filterQuality
  // Type: FilterQuality
  // Default: FilterQuality.medium
  // Values: FilterQuality.none, .low, .medium, .high
  filterQuality: FilterQuality.medium,

  // 15. opacity
  // Type: Animation<double>?
  // Default: null
  // Image pixel opacity-এর সঙ্গে এই animation value multiply হয়।
  opacity: null,

  // 16. semanticLabel
  // Type: String?
  // Default: null
  semanticLabel: null,

  // 17. excludeFromSemantics
  // Type: bool
  // Default: false
  // Values: true, false
  excludeFromSemantics: false,

  // 18. frameBuilder
  // Type: FrameBuilder?
  // Default: null
  frameBuilder: null,

  // 19. loadingBuilder
  // Type: ImageLoadingBuilder?
  // Default: null
  loadingBuilder: null,

  // 20. errorBuilder
  // Type: ImageErrorWidgetBuilder?
  // Default: null
  errorBuilder: null,
);


================================================================================
🇧🇩 4.1 BOXFIT – ENUM VALUES
================================================================================

// BoxFit (enum)
// Values:
//   BoxFit.contain (Default) - contain the image within bounds while preserving aspect ratio
//   BoxFit.cover           - fill the bounds, cropping as needed
//   BoxFit.fill            - fill bounds ignoring aspect ratio (stretches)
//   BoxFit.fitWidth        - fit width, may overflow vertically
//   BoxFit.fitHeight       - fit height, may overflow horizontally
//   BoxFit.none            - no scaling, image at natural size
//   BoxFit.scaleDown       - like contain but never enlarges beyond natural size


================================================================================

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ImageProvider
   - Image widget-এর image source abstraction।

2. AssetImage
   - Application asset bundle থেকে image load করে।

3. NetworkImage
   - Network URL থেকে image load করে।

4. MemoryImage
   - Uint8List-এর encoded image bytes থেকে image load করে।

5. FileImage
   - Local file থেকে image load করে; dart:io প্রয়োজন এবং Flutter Web-এ
     ব্যবহারযোগ্য নয়।

6. BoxFit
   - Image-কে নির্ধারিত layout bounds-এর মধ্যে কীভাবে আঁকা হবে তা নির্ধারণ করে।

7. ImageFrameBuilder / ImageLoadingBuilder / ImageErrorWidgetBuilder
   - Image frame, loading progress এবং loading error-এর UI customize করে।

================================================================================
*/

/*
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Asset Image

Image.asset(
  'assets/images/photo.jpg',
  width: 200,
  height: 150,
  fit: BoxFit.cover,
);

📌 B. Network Image

Image.network(
  'https://picsum.photos/240',
  width: 240,
  height: 160,
  fit: BoxFit.cover,
);

📌 C. Memory Image

Image.memory(
  imageBytes,
  width: 200,
  height: 150,
);

📌 D. Image with errorBuilder

Image.network(
  'https://invalid-url.com/image.jpg',
  errorBuilder: (context, error, stack) => const Icon(Icons.error),
);

📌 E. Image with loadingBuilder

Image.network(
  'https://picsum.photos/240',
  loadingBuilder: (context, child, progress) {
    if (progress == null) return child;
    return const Center(child: CircularProgressIndicator());
  },
);



================================================================================
*/
/*
================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Image
- ImageProvider
- AssetImage
- NetworkImage
- MemoryImage
- FileImage
- ResizeImage
- BoxFit
- ImageRepeat
- FilterQuality
- FadeInImage
- RawImage
- ImageIcon

================================================================================
*/

/*
================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Display an image from AssetImage.
2. Display an image from NetworkImage with width/height/fit.
3. Apply all BoxFit values and observe differences.
4. Use color tint and colorBlendMode on an Image.
5. Add errorBuilder to handle load failure.
6. Add loadingBuilder with progress indicator.
7. Change filterQuality and gaplessPlayback.
8. Try cacheWidth/cacheHeight with Image.asset or Image.network and observe
   decoded image memory usage.

================================================================================
*/