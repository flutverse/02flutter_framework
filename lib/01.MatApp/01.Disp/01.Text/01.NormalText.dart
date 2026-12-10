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
   - Text-এর রঙ, আকার, ফন্ট ও স্টাইল নির্ধারণ করা।
   - একাধিক লাইনে Text প্রদর্শন করা।
   - Text Alignment নিয়ন্ত্রণ করা।
   - অতিরিক্ত Text কীভাবে প্রদর্শিত হবে তা নিয়ন্ত্রণ করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - data (required): টেক্সট কনটেন্ট।
   - style: টেক্সটের মূল ভিজ্যুয়াল ডেকোরেশন (TextStyle)।
   - strutStyle: লাইনের সর্বনিম্ন উল্লম্ব উচ্চতা নিশ্চিত করে।
   - textAlign: অনুভূমিক টেক্সট সারিবদ্ধকরণ।
   - textDirection: লেখার প্রবাহের দিক।
   - locale: রিজিওনাল ফন্ট গ্লিফ সেটিং।
   - softWrap: লাইনের শেষে ভেঙে নিচে নামবে কি না।
   - overflow: সীমানা ছাড়ালে কীভাবে হ্যান্ডেল হবে।
   - textScaler: এক্সেসিবিলিটি ফন্ট স্কেলিং।
   - maxLines: সর্বোচ্চ প্রদর্শিত লাইনের সীমা।
   - semanticsLabel: স্ক্রিন রিডারের জন্য বিকল্প বর্ণনা।
   - textWidthBasis: প্রস্থ মাপার ভিত্তি।
   - textHeightBehavior: লাইনের উচ্চতার আচরণ।
   - selectionColor: সিলেকশনের রঙ।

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
   - পরিবর্তনশীল Text প্রদর্শনের জন্য setState অথবা অন্য State Management ব্যবহার করা যায়।

6. গুরুত্বপূর্ণ বিষয়:
   - style Property-এর মাধ্যমে TextStyle ব্যবহার করা হয়।
   - Text.rich() দিয়ে একই Text-এর মধ্যে একাধিক Style প্রয়োগ করা যায়।
   - maxLines এবং overflow একসাথে ব্যবহার করা যায়।
   - textAlign এবং textDirection আলাদা Property।

📌 শেখার লক্ষ্য (Learning Objectives):
   - Text Constructor বুঝতে পারা।
   - প্রতিটি Property-এর কাজ ও Default Value জানা।
   - Enum Property-এর Value চেনা।
   - TextStyle-এর মাধ্যমে Text Design করতে পারা।
   - বাস্তব Application-এ Text Widget ব্যবহার করতে পারা।
*/
/*
================================================================================
🇧🇩 3. TEXT WIDGET – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

Text(
  'Hello Flutter', // 0. data (Required Positional Parameter)
  // Type: String
  // Default: None (Required)
  // Values: Any valid String

  // 1. style
  // Type: TextStyle?
  // Default: null (inherits ambient DefaultTextStyle)
  style: null,

  // 2. strutStyle
  // Type: StrutStyle?
  // Default: null
  strutStyle: null,

  // 3. textAlign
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

  // 4. textDirection
  // Type: TextDirection?
  // Default: null
  // Values:
  // TextDirection.ltr
  // TextDirection.rtl
  textDirection: null,

  // 5. locale
  // Type: Locale?
  // Default: null
  locale: null,

  // 6. softWrap
  // Type: bool?
  // Default: null (effectively true)
  // Values: true, false
  softWrap: null,

  // 7. overflow
  // Type: TextOverflow?
  // Default: TextOverflow.clip
  // Values:
  // TextOverflow.clip
  // TextOverflow.fade
  // TextOverflow.ellipsis
  // TextOverflow.visible
  overflow: TextOverflow.clip,

  // 8. textScaler
  // Type: TextScaler?
  // Default: null (inherits ambient text scaler)
  // Examples:
  // TextScaler.noScaling
  // TextScaler.linear(1.0)
  // TextScaler.linear(1.5)
  // TextScaler.linear(2.0)
  textScaler: null,

  // 9. maxLines
  // Type: int?
  // Default: null (unlimited)
  maxLines: null,

  // 10. semanticsLabel
  // Type: String?
  // Default: null
  semanticsLabel: null,

  // 11. textWidthBasis
  // Type: TextWidthBasis?
  // Default: TextWidthBasis.parent
  // Values:
  // TextWidthBasis.parent
  // TextWidthBasis.longestLine
  textWidthBasis: TextWidthBasis.parent,

  // 12. textHeightBehavior
  // Type: TextHeightBehavior?
  // Default: null
  textHeightBehavior: null,

  // 13. selectionColor
  // Type: Color?
  // Default: null
  selectionColor: null,
);
*/
/*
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
  // Default: FontWeight.w400
  // Values:
  // FontWeight.w100, w200, w300, w400, w500, w600, w700, w800, w900
  // FontWeight.normal, FontWeight.bold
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
  // Values: TextBaseline.alphabetic, TextBaseline.ideographic
  textBaseline: null,

  // 9. height
  // Type: double?
  // Default: null
  height: null,

  // 10. decoration
  // Type: TextDecoration?
  // Default: TextDecoration.none
  // Values:
  // TextDecoration.none, .underline, .overline, .lineThrough, .combine([...])
  decoration: TextDecoration.none,

  // 11. decorationColor
  // Type: Color?
  // Default: null
  decorationColor: null,

  // 12. decorationStyle
  // Type: TextDecorationStyle?
  // Default: TextDecorationStyle.solid
  // Values:
  // TextDecorationStyle.solid, .double, .dotted, .dashed, .wavy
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
  // Values: TextLeadingDistribution.proportional, TextLeadingDistribution.even
  leadingDistribution: null,

  // 22. package
  // Type: String?
  // Default: null
  package: null,

  // 23. overflow
  // Type: TextOverflow?
  // Default: null
  // Values: TextOverflow.clip, .fade, .ellipsis, .visible
  overflow: null,
);
*/
/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic Text

const Text('Hello Flutter');

📌 B. Text with style

Text(
  'Styled Text',
  style: const TextStyle(
    fontSize: 20,
    color: Colors.blue,
    fontWeight: FontWeight.bold,
  ),
);

📌 C. Text.rich() - Multiple styles in one Text

Text.rich(
  const TextSpan(
    text: 'Flutter ',
    children: [
      TextSpan(text: 'is ', style: TextStyle(color: Colors.green)),
      TextSpan(text: 'awesome', style: TextStyle(fontWeight: FontWeight.bold)),
    ],
  ),
);

📌 D. Text with maxLines and overflow

Text(
  'This is a very long text that should be truncated.',
  maxLines: 1,
  overflow: TextOverflow.ellipsis,
);

📌 E. Text with textAlign and textDirection

Text(
  'বাংলা টেক্সট',
  textAlign: TextAlign.center,
  textDirection: TextDirection.ltr,
);

📌 G. Important Related Widgets:
   - Text
   - TextStyle
   - RichText
   - TextSpan
   - SelectableText
   - DefaultTextStyle
   - TextField
   - TextFormField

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