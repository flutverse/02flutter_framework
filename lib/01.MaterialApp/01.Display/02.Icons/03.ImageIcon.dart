import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const ImageIconPracticeApp());
}

class ImageIconPracticeApp extends StatelessWidget {
  const ImageIconPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('ImageIcon Practice')),
        body: const Center(
          child: ImageIcon(
            AssetImage('assets/icons/home.png'),
            size: 80,
            color: Colors.blue,
            semanticLabel: 'Home Image Icon',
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
3. Center ImageIcon widget-টিকে page-এর কেন্দ্রে রাখছে।
4. ImageIcon-এর positional argument হিসেবে AssetImage দেওয়া হয়েছে; এটি
   ImageProvider-এর একটি implementation।
5. size দিয়ে image icon-এর square display size নির্ধারণ করা হয়েছে।
6. color দিয়ে monochrome image-এ tint প্রয়োগ করা হয়েছে।
7. semanticLabel screen reader-এর জন্য icon-এর অর্থ বর্ণনা করে।

📌 Asset প্রয়োজন:
   - assets/icons/home.png ফাইলটি project-এ রাখতে হবে।
   - pubspec.yaml-এর flutter.assets section-এ assets/icons/ যোগ করতে হবে।
   - ফাইলটি না থাকলে example রান করার সময় asset loading error হবে।

================================================================================
*/


/*
================================================================================
🇧🇩 3. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: ImageIcon)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 ImageIcon ]

📌 ImageIcon-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Image-based Icon প্রদর্শন করা।
   - Asset অথবা Network Image Provider থেকে Icon Load করা।
   - Icon-এর Size এবং Color নিয়ন্ত্রণ করা।
   - Monochrome Icon Image-এ Color Tint প্রয়োগ করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - image (required): ImageProvider - Asset, Network, File, Memory.
   - size: double? - আকার (IconTheme থেকে inherit).
   - color: Color? - Tint রঙ (IconTheme থেকে inherit).
   - semanticLabel: String? - অ্যাক্সেসিবিলিটি লেবেল।
   - useOriginalColors: bool - ছবির আসল রং অপরিবর্তিত রাখে (default: false)।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Asset Image Icon
   - Network Image Icon
   - Image Provider Support
   - Icon Size
   - Icon Color
   - Accessibility Label

4. Child Relationship:
   - ImageIcon একটি Leaf Widget।
   - এর নিজস্ব কোনো child Property নেই।

5. State Management:
   - ImageIcon একটি StatelessWidget।
   - নিজে কোনো State Management পরিচালনা করে না।

6. গুরুত্বপূর্ণ বিষয়:
   - image Property Required।
   - image-এর Type হলো ImageProvider।
   - AssetImage এবং NetworkImage ব্যবহার করা যায়।
   - color Property Image Icon-এ Tint প্রয়োগ করে।
   - সাধারণত Monochrome/Alpha-based Icon Image-এর জন্য উপযুক্ত।

📌 শেখার লক্ষ্য (Learning Objectives):
   - ImageIcon ব্যবহার করা।
   - ImageProvider বোঝা।
   - AssetImage এবং NetworkImage ব্যবহার করা।
   - Image Icon-এ Color ও Size প্রয়োগ করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – IMAGEICON
================================================================================

ImageIcon(
  // 1. image (Required)
  // Type: ImageProvider<Object>
  // Required: Yes
  // Default: No default value
  const AssetImage('assets/icons/home.png'),

  // 2. size
  // Type: double?
  // Default: null (inherits IconTheme size)
  size: null,

  // 3. color
  // Type: Color?
  // Default: null (inherits IconTheme color)
  color: null,

  // 4. semanticLabel
  // Type: String?
  // Default: null
  semanticLabel: null,

  // 5. useOriginalColors
  // Type: bool
  // Default: false
  // Note: Cannot be true when color is provided.
  useOriginalColors: false,
);


================================================================================
🇧🇩 4.1 IMAGEPROVIDER – COMMON TYPES
================================================================================

// ImageProvider is an abstract class, not a widget.
// These are common ImageProvider implementations:
//
// 1. AssetImage
//    - Loads images from application assets (pubspec.yaml assets).
//    AssetImage('assets/icons/home.png')
//
// 2. NetworkImage
//    - Loads images from network URL.
//    NetworkImage('https://example.com/icon.png')
//
// 3. FileImage
//    - Loads images from local file path.
//    FileImage(File('icon.png'))
//    Requires: import 'dart:io';
//    Note: dart:io FileImage is not supported on Flutter Web.
//
// 4. MemoryImage
//    - Loads from Uint8List bytes in memory.
//    MemoryImage(imageBytes) // imageBytes is a Uint8List.
//    Requires: import 'dart:typed_data';
//
// 5. ResizeImage
//    - Resizes an ImageProvider.
//    ResizeImage(NetworkImage('...'), width: 100, height: 100)
//
// 6. ExactAssetImage
//    - Exact asset path lookup.


================================================================================
/*
================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ImageProvider
   - ImageIcon-এর image parameter-এর base type।
   - Image source সরবরাহ করে।

2. AssetImage
   - Application bundle-এর asset থেকে image load করে।

3. NetworkImage
   - Network URL থেকে image load করে।

4. FileImage
   - Local file থেকে image load করে; dart:io প্রয়োজন এবং Flutter Web-এ
     ব্যবহারযোগ্য নয়।

5. MemoryImage
   - Uint8List bytes থেকে image load করে।

6. ResizeImage
   - অন্য ImageProvider-এর image decode size নিয়ন্ত্রণে ব্যবহার করা যায়।

7. IconTheme
   - ImageIcon-এর default size ও color সরবরাহ করতে পারে।

================================================================================
*/

/*
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Asset ImageIcon

ImageIcon(
  const AssetImage('assets/icons/home.png'),
  size: 50,
);

📌 B. Network ImageIcon

ImageIcon(
  const NetworkImage('https://example.com/icon.png'),
  size: 50,
  color: Colors.blue,
);

📌 C. File ImageIcon

// Requires: import 'dart:io'; (not supported on Flutter Web)
ImageIcon(
  FileImage(File('icon.png')),
  size: 50,
);

📌 D. Memory ImageIcon

ImageIcon(
  MemoryImage(imageBytes),
  size: 50,
);

📌 E. ImageIcon with Custom Color

const ImageIcon(
  AssetImage('assets/icons/heart.png'),
  size: 60,
  color: Colors.red,
);

📌 F. ImageIcon with IconTheme

IconTheme(
  data: const IconThemeData(
    size: 45,
    color: Colors.purple,
  ),
  child: const ImageIcon(
    AssetImage('assets/icons/home.png'),
  ),
);



================================================================================
*/
/*
================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- ImageIcon
- ImageProvider
- AssetImage
- NetworkImage
- FileImage
- MemoryImage
- ResizeImage
- Icon
- IconTheme
- IconButton
- Image

================================================================================
*/

/*
================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Display an Asset ImageIcon after declaring the asset in pubspec.yaml.
2. Display a Network ImageIcon.
3. Change ImageIcon size and color.
4. Apply IconTheme to ImageIcon.
5. Add semanticLabel.
6. Compare Icon and ImageIcon.
7. Display a multicolored image using useOriginalColors: true and do not
   provide color at the same time.

================================================================================
*/