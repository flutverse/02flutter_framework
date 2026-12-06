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
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Icon Widget Practice')),
        body: const Center(
          child: Icon(
            Icons.home,
            size: 80,
            color: Colors.blue,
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
🇧🇩 2. LEARNING WIDGET FOCUSED EXPLANATION
================================================================================

📌 Widget Hierarchy:
   MaterialApp ➔ Scaffold ➔ Center ➔ [🎯 Icon]

📌 Purpose & Role:

1. Purpose:
   - Application-এ graphical icon প্রদর্শন করা।
   - Material Icons ব্যবহার করা।
   - Icon-এর Size, Color এবং Shadow নিয়ন্ত্রণ করা।
   - Visual indication এবং Symbol প্রদর্শন করা।

2. Key Features:
   - Icon Display
   - Icon Size
   - Icon Color
   - Icon Shadows
   - Accessibility Label
   - Text Direction

3. Child Relationship:
   - Icon একটি Leaf Widget।
   - এর নিজস্ব কোনো child Property নেই।
   - অন্য Widget-এর child হিসেবে ব্যবহার করা যায়।

4. State Management:
   - Icon একটি StatelessWidget।
   - নিজে কোনো State Management পরিচালনা করে না।
   - Parent rebuild হলে Icon পরিবর্তিত হতে পারে।

5. Important:
   - Icons.home হলো IconData।
   - Icon() হলো Widget Constructor।
   - IconTheme থেকে Default Icon Style পেতে পারে।
   - IconButton ব্যবহার করলে Icon-এ Click Interaction যোগ করা যায়।

📌 Learning Objectives:
   - Material Icons ব্যবহার করা।
   - IconData এবং Icon Widget বোঝা।
   - Icon-এর Properties ব্যবহার করা।
   - Custom Icon Style তৈরি করা।
   - Accessibility Label প্রয়োগ করা।

================================================================================
🇧🇩 3. ICON – PROPERTIES WITH DEFAULT VALUES
================================================================================

Icon(
  // 1. icon
  // Type: IconData?
  // Required: No
  // Default: null
  icon: Icons.home,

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
  // Default: null
  // Values: TextDirection.ltr, TextDirection.rtl
  textDirection: null,
);
*/
/*
================================================================================
🇧🇩 4. ICON – IMPORTANT RELATED CLASSES & ENUMS
================================================================================

1. IconData
   - Represents icon information.

2. Icons
   - Provides built-in Material Icon constants.

3. IconTheme
   - Provides default icon styling to descendant Icon widgets.

4. IconThemeData
   - Defines icon size, color, opacity and other styling.

5. IconButton
   - Displays an interactive icon button.

6. IconAlignment
   - Controls icon alignment in supported button widgets.

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic Icon

const Icon(Icons.home);

📌 B. Icon with Size and Color

const Icon(
  Icons.favorite,
  size: 50,
  color: Colors.red,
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

📌 G. Important Related Widgets:
   - Icon
   - IconTheme
   - IconButton
   - ImageIcon

📌 H. Practice Tasks:
   1. Display 10 different Material Icons.
   2. Change Icon size and color.
   3. Apply Icon shadows.
   4. Use different IconData values.
   5. Apply IconTheme to multiple Icons.
   6. Add semanticLabel to an Icon.

================================================================================
*/
