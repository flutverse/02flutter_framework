import 'package:flutter/material.dart';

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
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('IconTheme Practice')),
        body: Center(
          child: IconTheme(
            data: const IconThemeData(
              size: 50,
              color: Colors.blue,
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
🇧🇩 2. LEARNING WIDGET FOCUSED EXPLANATION
================================================================================

📌 Widget Hierarchy:
   MaterialApp ➔ Scaffold ➔ Center ➔ IconTheme ➔ Row ➔ Icon

📌 Purpose & Role:

1. Purpose:
   - একাধিক Descendant Icon-এর জন্য Default Style নির্ধারণ করা।
   - Icon-এর Size, Color, Opacity এবং Shadow নিয়ন্ত্রণ করা।
   - প্রতিটি Icon-এ আলাদাভাবে একই Style লেখার প্রয়োজন কমানো।

2. Key Features:
   - Icon Style Inheritance
   - Default Icon Size
   - Default Icon Color
   - Icon Opacity
   - Icon Shadows

3. Child Relationship:
   - IconTheme একটি Single-child Widget।
   - child Property-তে একটি Widget গ্রহণ করে।
   - Descendant Icon Widgets IconThemeData থেকে Style পায়।

4. State Management:
   - IconTheme একটি StatelessWidget।
   - নিজে StatefulWidget নয়।
   - Parent rebuild হলে Theme পরিবর্তন হতে পারে।

5. Important:
   - data Property Required।
   - data-এর Type হলো IconThemeData।
   - Icon-এর নিজস্ব Property থাকলে তা Inherited Style Override করতে পারে।
   - IconTheme.of(context) দিয়ে বর্তমান IconThemeData পাওয়া যায়।

📌 Learning Objectives:
   - IconTheme ব্যবহার করা।
   - IconThemeData বোঝা।
   - একাধিক Icon-এ Default Style প্রয়োগ করা।
   - Icon Style Override করা।

================================================================================
🇧🇩 3. ICONTHEME – PROPERTIES WITH DEFAULT VALUES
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
*/
/*
================================================================================
🇧🇩 4. ICONTHEMEDATA – MAIN PROPERTIES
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
);
*/
/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic IconTheme

IconTheme(
  data: const IconThemeData(
    size: 40,
    color: Colors.green,
  ),
  child: const Icon(Icons.home),
);

📌 B. Multiple Icons

IconTheme(
  data: const IconThemeData(
    size: 35,
    color: Colors.purple,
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
    color: Colors.blue,
  ),
  child: const Icon(
    Icons.favorite,
    color: Colors.red, // Overrides inherited color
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
    color: Colors.blue,
    opacity: 0.5,
  ),
  child: const Icon(Icons.star),
);

📌 F. Important Related Widgets & Classes:
   - Icon
   - IconButton
   - ImageIcon
   - IconTheme
   - IconThemeData
   - IconData

📌 G. Practice Tasks:
   1. Apply IconTheme to five Icons.
   2. Change default Icon size and color.
   3. Apply opacity and shadows.
   4. Override inherited Icon color.
   5. Retrieve IconThemeData using IconTheme.of(context).

================================================================================
*/
