import 'package:material_ui/material_ui.dart';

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
      theme: ThemeData(colorSchemeSeed: Colors.teal),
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
                color: Colors.teal,
                fontWeight: FontWeight.bold,
                fontStyle: null,
                letterSpacing: 1.5,
                wordSpacing: 3,
                height: 1.5,
                decoration: TextDecoration.underline,
                decorationColor: Colors.teal,
                decorationStyle: null,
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
🇧🇩 2. CODE BREAKDOWN (কোডের ধাপে ধাপে ব্যাখ্যা)
================================================================================

📌 কোডের ধাপে ধাপে ব্যাখ্যা (Code Breakdown):

1. Import:
   - material.dart ইমপোর্টের মাধ্যমে Material Design-এর Widget ও API ব্যবহার করা হয়েছে।

2. Entry Point:
   - main() থেকে runApp() কল করে TextPracticeApp চালু করা হয়েছে।

3. Root Widget:
   - TextPracticeApp একটি StatelessWidget।
   - build() method একটি MaterialApp return করে।

4. Application Structure:
   - MaterialApp অ্যাপের Material ভিত্তিক কাঠামো তৈরি করে।
   - Scaffold একটি সাধারণ page structure দেয়।
   - AppBar পেজের শিরোনাম দেখায়।
   - Center child-কে উপলব্ধ জায়গার মাঝখানে রাখে।
   - Padding child-এর চারপাশে 20 logical pixels ফাঁকা জায়গা দেয়।

5. Learning Widget:
   - Text প্রদত্ত String দেখায়।
   - textAlign, maxLines, overflow ও softWrap দিয়ে প্রদর্শন নিয়ন্ত্রণ করা হয়েছে।
   - TextStyle দিয়ে font size, color, weight, spacing এবং decoration নির্ধারণ করা হয়েছে।

6. Const Usage:
   - অপরিবর্তিত Widget ও value-তে const ব্যবহার করা হয়েছে, যাতে অপ্রয়োজনীয় rebuild object তৈরি কমে।
*/

/*
================================================================================
🇧🇩 3. LEARNING TOPIC / WIDGET FOCUSED EXPLANATION (Text)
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
   - data (required): প্রদর্শনের String কনটেন্ট।
   - style: টেক্সটের মূল ভিজ্যুয়াল ডেকোরেশন (TextStyle)।
   - strutStyle: লাইনের text metrics ও উচ্চতা নির্ধারণে অতিরিক্ত নিয়ম দেয়।
   - textAlign: অনুভূমিক টেক্সট সারিবদ্ধকরণ।
   - textDirection: লেখার প্রবাহের দিক।
   - locale: রিজিওনাল ফন্ট গ্লিফ সেটিং।
   - softWrap: প্রয়োজন হলে পরের লাইনে wrap করবে কি না।
   - overflow: নির্ধারিত জায়গায় Text না ধরলে কীভাবে দেখাবে।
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
🇧🇩 4. MAIN API REFERENCE – TEXT CONSTRUCTOR & PROPERTIES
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
  // Default: null (rendering behavior defaults to clipping)
  // Values:
  // TextOverflow.clip
  // TextOverflow.fade
  // TextOverflow.ellipsis
  // TextOverflow.visible
  overflow: null,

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
  // Default: null (rendering behavior uses TextWidthBasis.parent)
  // Values:
  // TextWidthBasis.parent
  // TextWidthBasis.longestLine
  textWidthBasis: null,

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
🇧🇩 5. RELATED API REFERENCE – TEXTSTYLE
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
  // Default: null (inherits from the surrounding text style)
  // Values:
  // FontWeight.w100, w200, w300, w400, w500, w600, w700, w800, w900
  // FontWeight.normal, FontWeight.bold
  fontWeight: null,

  // 5. fontStyle
  // Type: FontStyle?
  // Default: null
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
  // Default: null
  // Values:
  // TextDecoration.none, .underline, .overline, .lineThrough, .combine([...])
  decoration: null,

  // 11. decorationColor
  // Type: Color?
  // Default: null
  decorationColor: null,

  // 12. decorationStyle
  // Type: TextDecorationStyle?
  // Default: null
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
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic Text

const Text('Hello Flutter');

📌 B. Text with style

Text(
  'Styled Text',
  style: const TextStyle(
    fontSize: 20,
    color: Colors.teal,
    fontWeight: FontWeight.bold,
  ),
);

📌 C. Text.rich() - Multiple styles in one Text

Text.rich(
  const TextSpan(
    text: 'Flutter ',
    children: [
      TextSpan(text: 'is ', style: TextStyle(color: Colors.teal)),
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
*/

/*
================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

📌 গুরুত্বপূর্ণ Related Classes ও Widgets:
   - Text
   - TextStyle
   - RichText
   - TextSpan
   - SelectableText
   - DefaultTextStyle
   - TextField
   - TextFormField
*/

/*
================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

📌 অনুশীলন (Practice Tasks):
   1. Display Text with different font sizes.
   2. Apply all TextAlign values.
   3. Test all TextOverflow values.
   4. Use maxLines with long Text.
   5. Create a Text using Text.rich().
   6. Create a selectable Text.
   7. Apply custom FontWeight and TextDecoration.

================================================================================
*/
