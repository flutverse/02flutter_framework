import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const TextPracticeApp());
}

class TextPracticeApp extends StatelessWidget {
  const TextPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Text Widget Practice')),
        body: const Center(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Welcome to Flutter Learning!',
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              softWrap: true,
              style: TextStyle(
                fontSize: 24,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.normal,
                letterSpacing: 1.5,
                wordSpacing: 3,
                height: 1.5,
                decoration: TextDecoration.underline,
                decorationColor: Colors.red,
                decorationStyle: TextDecorationStyle.solid,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: Text)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ Padding ➔ [ 🎯 Text ]

📌 Text-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - স্ক্রিনে সাধারণ Text প্রদর্শন করা।
   - Text-এর রং, আকার, ফন্ট ও স্টাইল নির্ধারণ করা।
   - একাধিক লাইনে Text প্রদর্শন করা।
   - Text Alignment নিয়ন্ত্রণ করা।
   - অতিরিক্ত Text কীভাবে প্রদর্শিত হবে তা নিয়ন্ত্রণ করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - Constructor-এর গুরুত্বপূর্ণ Parameter বাস্তব Value দিয়ে দেখানো হয়েছে।
   - Layout, Style, Text Scaling, Overflow এবং Accessibility
     Option-গুলো প্রয়োগসহ ব্যাখ্যা করা হয়েছে।
   - প্রতিটি Property-এর Default Value এবং সম্ভাব্য Value
     পরবর্তী অংশে উল্লেখ করা হয়েছে।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Text Content
   - Text Styling
   - Text Alignment
   - Text Wrapping
   - Text Overflow
   - Text Scaling
   - Accessibility

4. Child Relationship:
   - Text একটি Leaf Widget।
   - এর নিজস্ব কোনো child parameter নেই।
   - অন্য Widget-এর child হিসেবে ব্যবহার করা যায়।

5. State Management:
   - Text নিজে StatefulWidget নয়।
   - StatelessWidget-এর মধ্যে ব্যবহার করা যায়।
   - পরিবর্তনশীল Text প্রদর্শনের জন্য setState অথবা
     অন্য State Management ব্যবহার করা যায়।

6. গুরুত্বপূর্ণ বিষয়:
   - style Property-এর মাধ্যমে TextStyle ব্যবহার করা হয়।
   - Text.rich() দিয়ে একই Text-এর মধ্যে একাধিক Style প্রয়োগ করা যায়।
   - maxLines এবং overflow একসঙ্গে ব্যবহার করা যায়।
   - textAlign এবং textDirection আলাদা Property।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Text Constructor বুঝতে পারা।
   - প্রতিটি Property-এর কাজ ও Default Value জানা।
   - Enum Property-এর Value চেনা।
   - TextStyle-এর মাধ্যমে Text Design করতে পারা।
   - বাস্তব Application-এ Text Widget ব্যবহার করতে পারা।

================================================================================
🇧🇩 3. TEXT WIDGET – PROPERTIES WITH DEFAULT VALUES
================================================================================

Text(
  'Hello Flutter', // Required: String

  // 1. style
  // Type: TextStyle?
  // Default: null
  style: null,

  // 2. textAlign
  // Type: TextAlign?
  // Default: null
  // Values:
  // TextAlign.left
  // TextAlign.right
  // TextAlign.center
  // TextAlign.justify
  // TextAlign.start
  // TextAlign.end
  textAlign: null,

  // 3. textDirection
  // Type: TextDirection?
  // Default: null
  // Values:
  // TextDirection.ltr
  // TextDirection.rtl
  textDirection: null,

  // 4. locale
  // Type: Locale?
  // Default: null
  locale: null,

  // 5. softWrap
  // Type: bool?
  // Default: null (effectively true)
  // Values: true, false
  softWrap: null,

  // 6. overflow
  // Type: TextOverflow?
  // Default: TextOverflow.clip
  // Values:
  // TextOverflow.clip
  // TextOverflow.fade
  // TextOverflow.ellipsis
  // TextOverflow.visible
  overflow: TextOverflow.clip,

  // 7. textScaler
  // Type: TextScaler?
  // Default: null (inherits ambient text scaler)
  // Examples:
  // TextScaler.noScaling
  // TextScaler.linear(1.0)
  // TextScaler.linear(1.5)
  // TextScaler.linear(2.0)
  textScaler: null,

  // 8. maxLines
  // Type: int?
  // Default: null (unlimited)
  maxLines: null,

  // 9. semanticsLabel
  // Type: String?
  // Default: null
  semanticsLabel: null,

  // 10. textWidthBasis
  // Type: TextWidthBasis?
  // Default: TextWidthBasis.parent
  // Values:
  // TextWidthBasis.parent
  // TextWidthBasis.longestLine
  textWidthBasis: TextWidthBasis.parent,

  // 11. textHeightBehavior
  // Type: TextHeightBehavior?
  // Default: null
  textHeightBehavior: null,

  // 12. selectionColor
  // Type: Color?
  // Default: null
  selectionColor: null,
);
*/

/*
================================================================================
🇧🇩 4. TEXTSTYLE – ALL MAIN PROPERTIES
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
  // Default: FontWeight.w400
  // Values:
  // FontWeight.w100
  // FontWeight.w200
  // FontWeight.w300
  // FontWeight.w400
  // FontWeight.w500
  // FontWeight.w600
  // FontWeight.w700
  // FontWeight.w800
  // FontWeight.w900
  // FontWeight.normal
  // FontWeight.bold
  fontWeight: FontWeight.normal,

  // 5. fontStyle
  // Type: FontStyle?
  // Default: FontStyle.normal
  // Values: FontStyle.normal, FontStyle.italic
  fontStyle: FontStyle.normal,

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
  // Values:
  // TextBaseline.alphabetic
  // TextBaseline.ideographic
  textBaseline: null,

  // 9. height
  // Type: double?
  // Default: null
  height: null,

  // 10. decoration
  // Type: TextDecoration?
  // Default: TextDecoration.none
  // Values:
  // TextDecoration.none
  // TextDecoration.underline
  // TextDecoration.overline
  // TextDecoration.lineThrough
  // TextDecoration.combine([...])
  decoration: TextDecoration.none,

  // 11. decorationColor
  // Type: Color?
  // Default: null
  decorationColor: null,

  // 12. decorationStyle
  // Type: TextDecorationStyle?
  // Default: TextDecorationStyle.solid
  // Values:
  // TextDecorationStyle.solid
  // TextDecorationStyle.double
  // TextDecorationStyle.dotted
  // TextDecorationStyle.dashed
  // TextDecorationStyle.wavy
  decorationStyle: TextDecorationStyle.solid,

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
  // Values:
  // TextLeadingDistribution.proportional
  // TextLeadingDistribution.even
  leadingDistribution: null,

  // 22. package
  // Type: String?
  // Default: null
  package: null,

  // 23. overflow
  // Type: TextOverflow?
  // Default: null
  // Values:
  // TextOverflow.clip
  // TextOverflow.fade
  // TextOverflow.ellipsis
  // TextOverflow.visible
  overflow: null,
);
*/

/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Text.rich()
   - একটি Text Widget-এর মধ্যে একাধিক Style ব্যবহার করা যায়।

   const Text.rich(
     TextSpan(
       children: [
         TextSpan(
           text: 'Hello ',
           style: TextStyle(color: Colors.blue),
         ),
         TextSpan(
           text: 'Flutter',
           style: TextStyle(
             color: Colors.red,
             fontWeight: FontWeight.bold,
           ),
         ),
       ],
     ),
   );

📌 B. Selectable Text
   - ব্যবহারকারী Text Select এবং Copy করতে পারবেন।

   const SelectableText('Select and Copy this Text');

📌 C. DefaultTextStyle
   - Child Widget-গুলোর জন্য Default Text Style নির্ধারণ করে।

   DefaultTextStyle(
     style: const TextStyle(
       fontSize: 20,
       color: Colors.blue,
     ),
     child: Column(
       children: const [
         Text('First Text'),
         Text('Second Text'),
       ],
     ),
   );

📌 D. Text with maxLines and Overflow

   const Text(
     'This is a very long Flutter learning text.',
     maxLines: 1,
     overflow: TextOverflow.ellipsis,
   );

📌 E. Text with TextScaler

   Text(
     'Scaled Text',
     textScaler: TextScaler.linear(1.5),
   );

📌 F. Text with RTL Direction

   const Text(
     'বাংলা ভাষা',
     textDirection: TextDirection.rtl,
   );

📌 G. Important Related Widgets:
   - RichText
   - SelectableText
   - DefaultTextStyle
   - TextField
   - TextFormField
   - AutoSizeText (external package)

📌 H. Practice Tasks:
   1. Display Text with different font sizes.
   2. Apply all TextAlign values.
   3. Test all TextOverflow values.
   4. Use maxLines with long Text.
   5. Create a Text using Text.rich().
   6. Create a selectable Text.
   7. Apply custom FontWeight and TextDecoration.

================================================================================
*/
