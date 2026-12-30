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
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: DefaultTextStyle)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ DefaultTextStyle ➔ Column ➔ Text

📌 DefaultTextStyle-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - Child Text Widgets-এর জন্য Default TextStyle নির্ধারণ করা।
   - একাধিক Text Widget-এ একই Style প্রয়োগ করা।
   - প্রতিটি Text Widget-এ আলাদাভাবে Style লেখার প্রয়োজন কমানো।
   - Child Text-এর নিজস্ব Style থাকলে সেটি Default Style Override করতে পারে।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - style (required): ডিফল্ট টেক্সট স্টাইল।
   - child (required): ডেসেনডেন্ট ウィজেট।
   - textAlign: বংশধর Text গুলির alignment।
   - softWrap: টেক্সট র্যাপিং আচরণ।
   - overflow: ওভারফ্লো হ্যান্ডলিং।
   - maxLines: সর্বোচ্চ লাইন সংখ্যা।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Default Text Styling
   - Style Inheritance
   - Text Style Merging
   - Custom Text Style Override
   - Descendant Text Styling

4. Child Relationship:
   - DefaultTextStyle একটি Single-child Widget।
   - এর child Property-তে একটি Widget গ্রহণ করে।
   - সেই Child-এর Descendant Text Widgets Default Style পেতে পারে।

5. Widget Type and Updates:
   - DefaultTextStyle হলো InheritedTheme (InheritedWidget-এর একটি ধরন)।
   - এটি descendant Text Widgets-এ default style সরবরাহ করে।
   - Style পরিবর্তিত হলে depend করা descendant Widgets-কে rebuild-এর জন্য notify করে।

6. গুরুত্বপূর্ণ বিষয়:
   - style Property Required।
   - child Property Required।
   - Text Widget-এর নিজস্ব Style Default Style Override করতে পারে।
   - DefaultTextStyle.merge() দিয়ে বিদ্যমান Default Style-এর সঙ্গে নতুন Style Merge করা যায়।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Default TextStyle প্রয়োগ করা।
   - Text Style Inheritance বোঝা।
   - Custom Style Override করা।
   - DefaultTextStyle.merge() ব্যবহার করা।

================================================================================
🇧🇩 3. DEFAULTTEXTSTYLE – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

DefaultTextStyle(
  // 1. style
  // Type: TextStyle
  // Required: Yes
  // Default: No default value
  style: const TextStyle(),

  // 2. textAlign
  // Type: TextAlign?
  // Default: null
  // Text Widget সাধারণত null হলে TextAlign.start ব্যবহার করে।
  // Values: start, end, left, right, center, justify
  textAlign: null,

  // 3. softWrap
  // Type: bool?
  // Default: true
  // Values: true, false
  softWrap: true,

  // 4. overflow
  // Type: TextOverflow?
  // Default: TextOverflow.clip
  // Values: clip, fade, ellipsis, visible
  overflow: TextOverflow.clip,

  // 5. maxLines
  // Type: int?
  // Default: null (unlimited)
  maxLines: null,

  // 6. textWidthBasis
  // Type: TextWidthBasis
  // Default: TextWidthBasis.parent
  // Values: parent, longestLine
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


================================================================================
🇧🇩 4. TEXTSTYLE – ALL MAIN PROPERTIES WITH DEFAULT VALUES
================================================================================

TextStyle(
  // 1. color
  // Type: Color?
  // Default: null
  color: null,

  // 2. backgroundColor
  // Type: Color?
  // Default: null
  backgroundColor: null,

  // 3. fontSize
  // Type: double?
  // Default: null
  fontSize: null,

  // 4. fontWeight
  // Type: FontWeight?
  // Default: null
  // Values: w100..w900, normal, bold
  fontWeight: null,

  // 5. fontStyle
  // Type: FontStyle?
  // Default: null
  // Values: normal, italic
  fontStyle: null,

  // 6. letterSpacing
  // Type: double?
  // Default: null
  letterSpacing: null,

  // 7. wordSpacing
  // Type: double?
  // Default: null
  wordSpacing: null,

  // 8. textBaseline
  // Type: TextBaseline?
  // Default: null
  // Values: alphabetic, ideographic
  textBaseline: null,

  // 9. height
  // Type: double?
  // Default: null
  height: null,

  // 10. decoration
  // Type: TextDecoration?
  // Default: null
  // Values: none, underline, overline, lineThrough, combine([...])
  decoration: null,

  // 11. decorationColor
  // Type: Color?
  // Default: null
  decorationColor: null,

  // 12. decorationStyle
  // Type: TextDecorationStyle?
  // Default: null
  // Values: solid, double, dotted, dashed, wavy
  decorationStyle: null,

  // 13. decorationThickness
  // Type: double?
  // Default: null
  decorationThickness: null,

  // 14. fontFamily
  // Type: String?
  // Default: null
  fontFamily: null,

  // 15. fontFamilyFallback
  // Type: List<String>?
  // Default: null
  fontFamilyFallback: null,

  // 16. fontFeatures
  // Type: List<FontFeature>?
  // Default: null
  fontFeatures: null,

  // 17. fontVariations
  // Type: List<FontVariation>?
  // Default: null
  fontVariations: null,

  // 18. shadows
  // Type: List<Shadow>?
  // Default: null
  shadows: null,

  // 19. foreground
  // Type: Paint?
  // Default: null
  foreground: null,

  // 20. background
  // Type: Paint?
  // Default: null
  background: null,

  // 21. leadingDistribution
  // Type: TextLeadingDistribution?
  // Default: null
  // Values: proportional, even
  leadingDistribution: null,

  // 22. package
  // Type: String?
  // Default: null
  package: null,

  // 23. overflow
  // Type: TextOverflow?
  // Default: null
  // Values: clip, fade, ellipsis, visible
  overflow: null,
);


================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic Style Inheritance

DefaultTextStyle(
  style: const TextStyle(fontSize: 20, color: Colors.blue),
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
  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
  child: const Text('Merged Style'),
);

📌 D. Get DefaultTextStyle

Builder(
  builder: (context) {
    final defaultStyle = DefaultTextStyle.of(context).style;
    return Text('Inherited Style', style: defaultStyle);
  },
);

📌 E. Read the Current Default Style

DefaultTextStyle.of(context) returns the nearest inherited DefaultTextStyle.
If no ancestor exists, it returns fallback values internally. The fallback
constructor has no child argument and must not be inserted into the widget tree.

Builder(
  builder: (context) {
    final fallbackStyle = DefaultTextStyle.of(context).style;
    return Text('Fallback Text', style: fallbackStyle);
  },
);

📌 G. Important Related Widgets:
   - Text
   - RichText
   - Text.rich()
   - SelectableText
   - TextField
   - TextFormField

📌 H. Practice Tasks:
   1. Apply one DefaultTextStyle to multiple Text Widgets.
   2. Change fontSize and fontWeight.
   3. Override inherited Text color.
   4. Practice DefaultTextStyle.merge().
   5. Retrieve Style using DefaultTextStyle.of(context).
   6. Practice DefaultTextStyle.fallback().
   7. Nested DefaultTextStyle inside another DefaultTextStyle.

================================================================================
*/
