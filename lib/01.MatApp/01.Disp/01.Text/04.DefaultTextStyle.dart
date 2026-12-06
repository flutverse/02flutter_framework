import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const DefaultTextStylePracticeApp());
}

class DefaultTextStylePracticeApp extends StatelessWidget {
  const DefaultTextStylePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('DefaultTextStyle Practice')),
        body: Center(
          child: DefaultTextStyle(
            style: const TextStyle(
              fontSize: 22,
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('First Text'), // Inherits default style
                const Text('Second Text'), // Inherits default style
                const Text(
                  'Custom Text',
                  style: TextStyle(color: Colors.red), // Overrides color
                ),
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
   MaterialApp ➔ Scaffold ➔ Center ➔ DefaultTextStyle ➔ Column ➔ Text

📌 Purpose & Role:

1. Purpose:
   - Child Text Widgets-এর জন্য Default TextStyle নির্ধারণ করা।
   - একাধিক Text Widget-এ একই Style প্রয়োগ করা।
   - প্রতিটি Text Widget-এ আলাদাভাবে Style লেখার প্রয়োজন কমানো।
   - Child Text-এর নিজস্ব Style থাকলে সেটি Default Style Override করতে পারে।

2. Key Features:
   - Default Text Styling
   - Style Inheritance
   - Text Style Merging
   - Custom Text Style Override
   - Descendant Text Styling

3. Child Relationship:
   - DefaultTextStyle একটি Single-child Widget।
   - এর child Property-তে একটি Widget গ্রহণ করে।
   - সেই Child-এর Descendant Text Widgets Default Style পেতে পারে।

4. State Management:
   - DefaultTextStyle একটি StatelessWidget।
   - DefaultTextStyle নিজে StatefulWidget নয়।
   - Parent Widget rebuild হলে নতুন Style প্রয়োগ হতে পারে।

5. Important:
   - style Property Required।
   - child Property Required।
   - Text Widget-এর নিজস্ব Style Default Style Override করতে পারে।
   - DefaultTextStyle.merge() দিয়ে বিদ্যমান Default Style-এর সঙ্গে নতুন Style Merge করা যায়।

📌 Learning Objectives:
   - Default TextStyle প্রয়োগ করা।
   - Text Style Inheritance বোঝা।
   - Custom Style Override করা।
   - DefaultTextStyle.merge() ব্যবহার করা।

================================================================================
🇧🇩 3. DEFAULTTEXTSTYLE – PROPERTIES WITH DEFAULT VALUES
================================================================================

DefaultTextStyle(

  // 1. style
  // Type: TextStyle
  // Required: Yes
  // Default: No default value
  style: const TextStyle(),

  // 2. textAlign
  // Type: TextAlign?
  // Default: TextAlign.start
  // Values:
  // TextAlign.left
  // TextAlign.right
  // TextAlign.center
  // TextAlign.justify
  // TextAlign.start
  // TextAlign.end
  textAlign: TextAlign.start,

  // 3. softWrap
  // Type: bool
  // Default: true
  // Values: true, false
  softWrap: true,

  // 4. overflow
  // Type: TextOverflow
  // Default: TextOverflow.clip
  // Values:
  // TextOverflow.clip
  // TextOverflow.fade
  // TextOverflow.ellipsis
  // TextOverflow.visible
  overflow: TextOverflow.clip,

  // 5. maxLines
  // Type: int?
  // Default: null (unlimited)
  maxLines: null,

  // 6. textWidthBasis
  // Type: TextWidthBasis
  // Default: TextWidthBasis.parent
  // Values:
  // TextWidthBasis.parent
  // TextWidthBasis.longestLine
  textWidthBasis: TextWidthBasis.parent,

  // 7. textHeightBehavior
  // Type: TextHeightBehavior?
  // Default: null
  textHeightBehavior: null,

  // 8. child
  // Type: Widget
  // Required: Yes
  child: const Text('Hello Flutter'),
);
*/
/*
================================================================================
🇧🇩 4. DEFAULTTEXTSTYLE – CONSTRUCTOR & METHODS
================================================================================

1. DefaultTextStyle()
   - Creates a DefaultTextStyle Widget.

2. DefaultTextStyle.fallback()
   - Provides a fallback DefaultTextStyle.

3. DefaultTextStyle.merge()
   - Merges a new TextStyle with the existing DefaultTextStyle.

4. DefaultTextStyle.of(context)
   - Retrieves the nearest DefaultTextStyle from the Widget Tree.

5. DefaultTextStyle.maybeOf(context)
   - Retrieves the nearest DefaultTextStyle or returns null.

================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic Style Inheritance

DefaultTextStyle(
  style: const TextStyle(
    fontSize: 20,
    color: Colors.blue,
  ),
  child: const Text('Inherited Style'),
);

📌 B. Custom Style Override

DefaultTextStyle(
  style: const TextStyle(color: Colors.blue),
  child: const Text(
    'Custom Red Text',
    style: TextStyle(color: Colors.red),
  ),
);

📌 C. DefaultTextStyle.merge()

DefaultTextStyle.merge(
  style: const TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  ),
  child: const Text('Merged Style'),
);

📌 D. Get DefaultTextStyle

Builder(
  builder: (context) {
    final defaultStyle = DefaultTextStyle.of(context).style;

    return Text(
      'Inherited Style',
      style: defaultStyle,
    );
  },
);

📌 E. DefaultTextStyle.fallback()

DefaultTextStyle.fallback(
  child: const Text('Fallback Text'),
);

📌 F. Important Related Widgets:
   - Text
   - RichText
   - Text.rich()
   - SelectableText
   - TextField
   - TextFormField

📌 G. Practice Tasks:
   1. Apply one DefaultTextStyle to multiple Text Widgets.
   2. Change fontSize and fontWeight.
   3. Override inherited Text color.
   4. Practice DefaultTextStyle.merge().
   5. Retrieve Style using DefaultTextStyle.of(context).
   6. Practice DefaultTextStyle.fallback().

================================================================================
*/
