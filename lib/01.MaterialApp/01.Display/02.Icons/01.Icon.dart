import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const IconPracticeApp());
}

class IconPracticeApp extends StatelessWidget {
  const IconPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Icon Widget Practice')),
        body: const Center(
          child: Icon(
            Icons.home,
            size: 80,
            color: Colors.teal,
            semanticLabel: 'Home Icon',
            textDirection: TextDirection.ltr,
            shadows: [
              Shadow(
                color: Colors.black26,
                blurRadius: 5,
                offset: Offset(2, 2),
              ),
            ],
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
3. Center Icon widget-টিকে উপলব্ধ জায়গার কেন্দ্রে রাখছে।
4. Icon-এর positional argument হিসেবে Icons.home দেওয়া হয়েছে; এটি IconData।
5. size এবং color দিয়ে icon-এর আকার ও রং নির্ধারণ করা হয়েছে।
6. semanticLabel screen reader-এর জন্য icon-এর অর্থ বর্ণনা করে।
7. textDirection icon glyph-এর দিক নির্ধারণে ব্যবহৃত হয়।
8. shadows icon-এর চারপাশে shadow effect যোগ করে।

================================================================================
*/


/*
================================================================================
🇧🇩 3. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Icon)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ [ 🎯 Icon ]

📌 Icon-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Application-এ graphical icon প্রদর্শন করা।
   - Material Icons ব্যবহার করা।
   - Icon-এর Size, Color এবং Shadow নিয়ন্ত্রণ করা।
   - Visual indication এবং Symbol প্রদর্শন করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - icon: IconData (required) - কোন আইকন প্রদর্শন করবে।
   - size: double - আইকনের আকার।
   - color: Color - আইকনের রঙ।
   - fill/weight/grade/opticalSize: supported variable icon font-এর font variation প্যারামিটার।
   - applyTextScaling: TextScaler অনুযায়ী Icon-এর size scale হবে কি না।
   - blendMode: Icon আঁকার সময় foreground BlendMode নির্ধারণ করে।
   - fontWeight: Icon glyph-এর font thickness নির্ধারণ করে।
   - shadows: List<Shadow> - ছায়া ইফেক্ট।
   - semanticLabel: String - অ্যাক্সেসিবিলিটি লেবেল।
   - textDirection: TextDirection - লেখার দিক।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Icon Display
   - Icon Size
   - Icon Color
   - Icon Shadows
   - Accessibility Label
   - Text Direction

4. Child Relationship:
   - Icon একটি Leaf Widget।
   - এর নিজস্ব কোনো child Property নেই।
   - অন্য Widget-এর child হিসেবে ব্যবহার করা যায়।

5. State Management:
   - Icon একটি StatelessWidget।
   - নিজে কোনো State Management পরিচালনা করে না।
   - Parent rebuild হলে Icon পরিবর্তিত হতে পারে।

6. গুরুত্বপূর্ণ বিষয়:
   - Icons.home হলো IconData।
   - Icon() হলো Widget Constructor।
   - IconTheme থেকে Default Icon Style পেতে পারে।
   - fill, weight, grade ও opticalSize কেবল সংশ্লিষ্ট font axis সমর্থিত হলে দৃশ্যমান প্রভাব ফেলে।
   - IconButton ব্যবহার করলে Icon-এ Click Interaction যোগ করা যায়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Material Icons ব্যবহার করা।
   - IconData এবং Icon Widget বোঝা।
   - Icon-এর Properties ব্যবহার করা।
   - Custom Icon Style তৈরি করা।
   - Accessibility Label প্রয়োগ করা।
   - Variable icon font-এর supported axes বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – ICON
================================================================================

Icon(
  // 1. icon (positional argument)
  // Type: IconData?
  // Required: No
  // Default: null (an empty space is rendered)
  Icons.home,

  // 2. size
  // Type: double?
  // Default: null (inherits IconTheme size)
  size: null,

  // 3. fill
  // Type: double?
  // Default: null
  // Values: 0.0 to 1.0 (supported icon fonts)
  fill: null,

  // 4. weight
  // Type: double?
  // Default: null
  weight: null,

  // 5. grade
  // Type: double?
  // Default: null
  grade: null,

  // 6. opticalSize
  // Type: double?
  // Default: null
  opticalSize: null,

  // 7. color
  // Type: Color?
  // Default: null (inherits IconTheme color)
  color: null,

  // 8. shadows
  // Type: List<Shadow>?
  // Default: null
  shadows: null,

  // 9. semanticLabel
  // Type: String?
  // Default: null
  semanticLabel: null,

  // 10. textDirection
  // Type: TextDirection?
  // Default: null (uses ambient Directionality)
  // Values: TextDirection.ltr, TextDirection.rtl
  textDirection: null,

  // 11. applyTextScaling
  // Type: bool?
  // Default: null (uses IconThemeData.applyTextScaling; otherwise false)
  applyTextScaling: null,

  // 12. blendMode
  // Type: BlendMode?
  // Default: null (effective default: BlendMode.srcOver)
  blendMode: null,

  // 13. fontWeight
  // Type: FontWeight?
  // Default: null
  fontWeight: null,
);


================================================================================
🇧🇩 4.1 ICONTHEMEDATA – RELEVANT API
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
  // Default: null (Icon uses false if no theme value is provided)
  applyTextScaling: null,
);


================================================================================
/*
================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. IconData — icon glyph-এর পরিচয় ও font mapping ধারণ করে; যেমন Icons.home।
2. IconTheme — descendant Icon widget-গুলোর জন্য default icon style দেয়।
3. IconThemeData — IconTheme-এর style values ধারণ করে।
4. IconButton — Icon-কে interactive button হিসেবে ব্যবহার করতে দেয়।
5. ImageIcon — ImageProvider থেকে icon-এর মতো image প্রদর্শন করে।

================================================================================
*/

/*
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic Icon

const Icon(Icons.home);

📌 B. Icon with Size and Color

const Icon(
  Icons.favorite,
  size: 50,
  color: const Color(0xFF00695C),
);

📌 C. Different Material Icons

const Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    Icon(Icons.home),
    Icon(Icons.person),
    Icon(Icons.settings),
    Icon(Icons.search),
    Icon(Icons.favorite),
  ],
);

📌 D. Icon with Shadow

const Icon(
  Icons.star,
  size: 60,
  color: Colors.amber,
  shadows: [
    Shadow(
      color: Colors.black38,
      blurRadius: 5,
      offset: Offset(2, 2),
    ),
  ],
);

📌 E. Icon with Semantic Label

const Icon(
  Icons.accessibility,
  semanticLabel: 'Accessibility',
);

📌 F. Icon with IconTheme

IconTheme(
  data: const IconThemeData(
    size: 40,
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



================================================================================
/*
================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Icon
- IconData
- IconTheme
- IconThemeData
- IconButton
- ImageIcon
- Shadow
- TextDirection
- BlendMode

================================================================================
*/

/*
================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Display 10 different Material Icons.
2. Change Icon size and color.
3. Apply Icon shadows.
4. Use different IconData values.
5. Apply IconTheme to multiple Icons.
6. Add semanticLabel to an Icon.
7. Test variable icon font properties such as fill, weight and grade where
   the selected icon font supports them.

================================================================================
*/