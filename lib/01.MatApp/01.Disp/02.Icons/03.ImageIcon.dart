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
🇧🇩 2. LEARNING WIDGET FOCUSED EXPLANATION
================================================================================

📌 Widget Hierarchy:
   MaterialApp ➔ Scaffold ➔ Center ➔ [🎯 ImageIcon]

📌 Purpose & Role:

1. Purpose:
   - Image-based Icon প্রদর্শন করা।
   - Asset অথবা Network Image Provider থেকে Icon Load করা।
   - Icon-এর Size এবং Color নিয়ন্ত্রণ করা।
   - Monochrome Icon Image-এ Color Tint প্রয়োগ করা।

2. Key Features:
   - Asset Image Icon
   - Network Image Icon
   - Image Provider Support
   - Icon Size
   - Icon Color
   - Accessibility Label

3. Child Relationship:
   - ImageIcon একটি Leaf Widget।
   - এর নিজস্ব কোনো child Property নেই।

4. State Management:
   - ImageIcon একটি StatelessWidget।
   - নিজে কোনো State Management পরিচালনা করে না।

5. Important:
   - image Property Required।
   - image-এর Type হলো ImageProvider。
   - AssetImage এবং NetworkImage ব্যবহার করা যায়।
   - color Property Image Icon-এ Tint প্রয়োগ করে।
   - সাধারণত Monochrome/Alpha-based Icon Image-এর জন্য উপযুক্ত।

📌 Learning Objectives:
   - ImageIcon ব্যবহার করা।
   - ImageProvider বোঝা।
   - AssetImage এবং NetworkImage ব্যবহার করা।
   - Image Icon-এ Color ও Size প্রয়োগ করা।

================================================================================
🇧🇩 3. IMAGEICON – PROPERTIES WITH DEFAULT VALUES
================================================================================

ImageIcon(

  // 1. image
  // Type: ImageProvider<Object>
  // Required: Yes
  // Default: No default value
  image: const AssetImage('assets/icons/home.png'),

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

);
*/
/*
================================================================================
🇧🇩 4. IMAGEICON – IMPORTANT RELATED CLASSES
================================================================================

1. ImageProvider
   - Provides image data to ImageIcon.

2. AssetImage
   - Loads images from application assets.

3. NetworkImage
   - Loads images from a network URL.

4. FileImage
   - Loads images from a local file.

5. MemoryImage
   - Loads images from memory bytes.

6. IconTheme
   - Provides default styling for ImageIcon.

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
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

📌 G. Important Related Widgets:
   - Icon
   - IconTheme
   - Image
   - ImageIcon
   - IconButton

📌 H. Practice Tasks:
   1. Display an Asset ImageIcon.
   2. Display a Network ImageIcon.
   3. Change ImageIcon size and color.
   4. Apply IconTheme to ImageIcon.
   5. Add semanticLabel.
   6. Compare Icon and ImageIcon.

================================================================================
*/
