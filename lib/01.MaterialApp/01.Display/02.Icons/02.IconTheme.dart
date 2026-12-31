import 'package:flutter/material.dart';
// import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const IconThemePracticeApp());
}

class IconThemePracticeApp extends StatelessWidget {
  const IconThemePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('IconTheme Practice')),
        body: Center(
          child: IconTheme(
            data: const IconThemeData(
              size: 50,
              color: Colors.teal,
              opacity: 0.9,
              shadows: [
                Shadow(
                  color: Colors.black26,
                  blurRadius: 5,
                  offset: Offset(2, 2),
                ),
              ],
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.home),
                SizedBox(width: 15),
                Icon(Icons.favorite),
                SizedBox(width: 15),
                Icon(Icons.settings),
              ],
            ),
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
3. Center-এর child হিসেবে IconTheme ব্যবহার করা হয়েছে।
4. IconTheme-এর required data parameter-এ IconThemeData দেওয়া হয়েছে।
5. IconThemeData-এর size, color, opacity এবং shadows descendant Icon-গুলোর
   default appearance নির্ধারণ করে।
6. Row-এর প্রতিটি Icon আলাদাভাবে size বা color না দিলেও inherited theme পায়।
7. IconTheme-এর child হিসেবে একটি Row দেওয়া হয়েছে; Row-এর মধ্যে একাধিক Icon
   রাখা হয়েছে।

================================================================================
*/

/*

================================================================================
🇧🇩 3. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: IconTheme)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ IconTheme ➔ Row ➔ Icon

📌 IconTheme-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - একাধিক Descendant Icon-এর জন্য Default Style নির্ধারণ করা।
   - Icon-এর Size, Color, Opacity এবং Shadow নিয়ন্ত্রণ করা।
   - প্রতিটি Icon-এ আলাদাভাবে একই Style লেখার প্রয়োজন কমানো।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - data (required): IconThemeData - ডিফল্ট আইকন স্টাইল।
   - child (required): সিঙ্গেল চাইল্ড উইজেট (সাধারণত Row/Column containing Icons)।
   - IconThemeData.size / color / opacity / shadows: থিম প্যারামিটার।
   - IconTheme.of(context): বর্তমান effective IconThemeData পুনরুদ্ধার করে; অনুপস্থিত মানগুলো fallback values দিয়ে পূরণ হতে পারে।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Icon Style Inheritance
   - Default Icon Size
   - Default Icon Color
   - Icon Opacity
   - Icon Shadows

4. Child Relationship:
   - IconTheme একটি Single-child Widget।
   - child Property-তে একটি Widget গ্রহণ করে।
   - Descendant Icon Widgets IconThemeData থেকে Style পায়।

5. Widget Type and Updates:
   - IconTheme হলো InheritedTheme (InheritedWidget-এর একটি ধরন)।
   - এটি descendant Icon Widgets-এ IconThemeData সরবরাহ করে।
   - Theme data পরিবর্তিত হলে depend করা descendant Widgets-কে notify করে।

6. গুরুত্বপূর্ণ বিষয়:
   - data Property Required।
   - data-এর Type হলো IconThemeData।
   - Icon-এর নিজস্ব Property থাকলে তা সংশ্লিষ্ট inherited value-কে অগ্রাধিকার দেয়।
   - IconTheme.of(context) effective theme data ফেরত দেয়; raw input data-ই সবসময় ফেরত দেয় না।
   - IconTheme.of(context) দিয়ে বর্তমান IconThemeData পাওয়া যায়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - IconTheme ব্যবহার করা।
   - IconThemeData বোঝা।
   - একাধিক Icon-এ Default Style প্রয়োগ করা।
   - Icon Style Override করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – ICONTHEME
================================================================================

IconTheme(
  // 1. data
  // Type: IconThemeData
  // Required: Yes
  // Default: No default value
  data: const IconThemeData(),

  // 2. child
  // Type: Widget
  // Required: Yes
  // Default: No default value
  child: const Icon(Icons.home),
);


================================================================================
🇧🇩 4.1 ICONTHEMEDATA – MAIN PROPERTIES
================================================================================

IconThemeData(
  // 1. size
  // Type: double?
  // Default: null
  size: null,

  // 2. fill
  // Type: double?
  // Default: null
  fill: null,

  // 3. weight
  // Type: double?
  // Default: null
  weight: null,

  // 4. grade
  // Type: double?
  // Default: null
  grade: null,

  // 5. opticalSize
  // Type: double?
  // Default: null
  opticalSize: null,

  // 6. color
  // Type: Color?
  // Default: null
  color: null,

  // 7. opacity
  // Type: double?
  // Default: null
  // Values: 0.0 to 1.0
  opacity: null,

  // 8. shadows
  // Type: List<Shadow>?
  // Default: null
  shadows: null,

  // 9. applyTextScaling
  // Type: bool?
  // Default: null
  // Icon-এর text scaling আচরণের default নির্ধারণ করে।
  applyTextScaling: null,
);


================================================================================
/*
================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Icon
   - IconTheme থেকে effective default size, color, fill, weight, grade,
     opticalSize, shadows এবং text-scaling configuration পেতে পারে।

2. IconTheme.of(context)
   - নিকটতম IconTheme-এর effective IconThemeData ফেরত দেয়।

3. IconTheme.merge(...)
   - নিকটবর্তী IconTheme-এর সঙ্গে নতুন IconThemeData merge করে।

4. IconThemeData
   - IconTheme-এর style configuration ধারণ করে।
   - copyWith(), merge(), lerp() এবং == এর মতো API সরবরাহ করে।

5. InheritedTheme
   - IconTheme যে inherited theme mechanism ব্যবহার করে তার base class।

================================================================================
*/

/*
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic IconTheme

IconTheme(
  data: const IconThemeData(
    size: 40,
    color: const Color(0xFF00897B),
  ),
  child: const Icon(Icons.home),
);

📌 B. Multiple Icons

IconTheme(
  data: const IconThemeData(
    size: 35,
    color: const Color(0xFF80CBC4),
  ),
  child: const Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(Icons.home),
      Icon(Icons.person),
      Icon(Icons.settings),
    ],
  ),
);

📌 C. Override IconTheme

IconTheme(
  data: const IconThemeData(
    size: 40,
    color: Colors.teal,
  ),
  child: const Icon(
    Icons.favorite,
    color: const Color(0xFF00695C), // Overrides inherited color
    size: 60,          // Overrides inherited size
  ),
);

📌 D. Retrieve IconThemeData

Builder(
  builder: (context) {
    final iconTheme = IconTheme.of(context);
    return Icon(
      Icons.home,
      size: iconTheme.size,
      color: iconTheme.color,
    );
  },
);

📌 E. IconTheme with Opacity

IconTheme(
  data: const IconThemeData(
    size: 40,
    color: Colors.teal,
    opacity: 0.5,
  ),
  child: const Icon(Icons.star),
);



================================================================================
*/
/*
================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- IconTheme
- IconThemeData
- Icon
- IconData
- IconButton
- ImageIcon
- InheritedTheme
- Shadow
- BuildContext

================================================================================
*/

/*
================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Apply IconTheme to five Icons.
2. Change default Icon size and color.
3. Apply opacity and shadows.
4. Override inherited Icon color.
5. Retrieve IconThemeData using IconTheme.of(context).
6. Nest two IconThemes and verify inner overrides outer.
7. Use IconTheme inside AppBar leading.

================================================================================
*/
