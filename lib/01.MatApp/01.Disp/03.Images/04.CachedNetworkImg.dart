import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const CachedNetworkImgPracticeApp());
}

class CachedNetworkImgPracticeApp extends StatelessWidget {
  const CachedNetworkImgPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('CachedNetworkImg Practice')),
        body: Center(
          child: Image(
            image: const NetworkImage('https://picsum.photos/240'),
            width: 240,
            height: 160,
            fit: BoxFit.cover,
            gaplessPlayback: true,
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
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Image / NetworkImage)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Image ]

📌 Image (NetworkImage) -এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - NetworkImage থেকে ছবি লোড করা।
   - gaplessPlayback সক্রিয় করে সোর্স পরিবর্তনে পুরানো ফ্রেম রাখা।
   - কাস্টম ক্যাশিং ব্যবহার করে নেটওয়ার্ক ইমেজ ক্যাশ করা।
   - errorBuilder দিয়ে লোড ফেইলার হ্যান্ডল করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - image: NetworkImage('https://...') - নেটওয়ার্ক সোর্স।
   - width / height: ডিসপ্লে সাইজ।
   - fit: BoxFit.
   - gaplessPlayback: সোর্স বদলে পুরনো ফ্রেম রাখে (default false).
   - errorBuilder / loadingBuilder: কাস্টম UI।
   - cacheWidth / cacheHeight: মেমোরি ক্যাশ সাইজ।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Network image loading।
   - gaplessPlayback দিয়ে ফ্লিকার কমানো।
   - errorBuilder দিয়ে ফলব্যাক UI।

4. Child Relationship:
   - Image একটি Leaf Widget।
   - এর নিজস্ব কোনো child parameter নেই।
   - অন্য Widget-এর child হিসেবে ব্যবহার করা যায়।

5. State Management:
   - Image একটি StatelessWidget।
   - নিজে কোনো স্টেট রক্ষণাবেক্ষণ করে না।
   - Parent rebuild হলে Image-ও আপডেট হয়।

6. গুরুত্বপূর্ণ বিষয়:
   - NetworkImage ডিফল্ট হিসেবে ইমেজ ক্যাশ করে (HTTP cache)।
   - gaplessPlayback true করলে সোর্স পরিবর্তনে পুরানো ছবি রাখা হয়, ফ্লিকার কমে।
   - cached_network_image package ব্যবহার করলে আরও বেশি ক্যাশিং অপশন পাওয়া যায়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - NetworkImage থেকে ইমেজ লোড করা।
   - gaplessPlayback প্রয়োগ করা।
   - errorBuilder ও loadingBuilder ব্যবহার করা।
   - cacheWidth / cacheHeight সেট করা।

================================================================================
🇧🇩 3. IMAGE – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Image(
  // 1. image (Required)
  // Type: ImageProvider<Object>
  // Default: No default value (Required)
  // Values: AssetImage, NetworkImage, MemoryImage, FileImage
  const NetworkImage('https://picsum.photos/240'),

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

  // 5. color
  // Type: Color?
  // Default: null
  color: null,

  // 6. colorBlendMode
  // Type: BlendMode?
  // Default: null
  colorBlendMode: null,

  // 7. fit
  // Type: BoxFit?
  // Default: null (BoxFit.contain)
  fit: null,

  // 8. alignment
  // Type: AlignmentGeometry
  // Default: Alignment.center
  alignment: Alignment.center,

  // 9. repeat
  // Type: ImageRepeat
  // Default: ImageRepeat.noRepeat
  repeat: ImageRepeat.noRepeat,

  // 10. matchTextDirection
  // Type: bool
  // Default: false
  matchTextDirection: false,

  // 11. gaplessPlayback
  // Type: bool
  // Default: false
  gaplessPlayback: false,

  // 12. isAntiAlias
  // Type: bool
  // Default: false
  isAntiAlias: false,

  // 13. filterQuality
  // Type: FilterQuality
  // Default: FilterQuality.medium
  filterQuality: FilterQuality.medium,

  // 14. cacheWidth
  // Type: int?
  // Default: null
  cacheWidth: null,

  // 15. cacheHeight
  // Type: int?
  // Default: null
  cacheHeight: null,

  // 16. semanticLabel
  // Type: String?
  // Default: null
  semanticLabel: null,

  // 17. excludeFromSemantics
  // Type: bool
  // Default: false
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
🇧🇩 4. NETWORKIMAGE – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

NetworkImage(
  // 1. url (Required)
  // Type: String
  // Default: No default value (Required)
  // Values: 'https://picsum.photos/240'
  'https://picsum.photos/240',

  // 2. scale
  // Type: double
  // Default: 1.0
  scale: 1.0,

  // 3. headers
  // Type: Map<String, String>?
  // Default: null
  headers: null,

  // 4. webHtmlElementStrategy (web only)
  // Type: WebHtmlElementStrategy
  // Default: WebHtmlElementStrategy.prefer (on web)
  // Values: prefer, never, always
  webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
);


================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Network Image with gaplessPlayback

Image.network(
  'https://picsum.photos/240',
  gaplessPlayback: true,
);

📌 B. Network Image with loadingBuilder

Image.network(
  'https://picsum.photos/240',
  loadingBuilder: (context, child, progress) {
    if (progress == null) return child;
    return const Center(child: CircularProgressIndicator());
  },
);

📌 C. Network Image with errorBuilder

Image.network(
  'https://invalid-url.com/image.jpg',
  errorBuilder: (context, error, stack) => const Icon(Icons.error),
);

📌 D. Network Image with headers

const NetworkImage(
  'https://example.com/image.jpg',
  headers: {'Authorization': 'Bearer token'},
);

📌 E. CachedNetworkImage package usage

// import 'package:cached_network_image/cached_network_image.dart';
CachedNetworkImage(
  imageUrl: 'https://picsum.photos/240',
  placeholder: (context, url) => const CircularProgressIndicator(),
  errorWidget: (context, url, error) => const Icon(Icons.error),
);

📌 G. Important Related Widgets:
   - Image
   - NetworkImage
   - FadeInImage
   - RawImage
   - BoxFit
   - CachedNetworkImage

📌 H. Practice Tasks:
   1. Display a NetworkImage with width/height/fit.
   2. Enable gaplessPlayback and observe flicker.
   3. Add loadingBuilder with progress indicator.
   4. Add errorBuilder for invalid URL.
   5. Set cacheWidth and cacheHeight.
   6. Use headers for authenticated image.
   7. Compare Image.network vs cached_network_image package.

================================================================================
*/