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
              color: Colors.teal,
              fontWeight: FontWeight.bold,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('First Text'),
                const Text('Second Text'),
                const Text(
                  'Custom Dark Teal Text',
                  style: TextStyle(color: Colors.teal.shade900),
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
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. MaterialApp অ্যাপের root application widget হিসেবে কাজ করছে।
2. Scaffold অ্যাপের সাধারণ Material page structure তৈরি করছে।
3. DefaultTextStyle-এর style property-তে একটি default TextStyle দেওয়া হয়েছে।
4. DefaultTextStyle-এর child হিসেবে Column দেওয়া হয়েছে।
5. Column-এর প্রথম ও দ্বিতীয় Text নিজস্ব style না দেওয়ায় inherited style গ্রহণ
   করছে।
6. তৃতীয় Text নিজস্ব গাঢ় teal color নির্ধারণ করেছে। Text-এর নিজস্ব style inherited
   DefaultTextStyle-এর সংশ্লিষ্ট style value-কে override করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION
================================================================================

📌 Widget Hierarchy:
   MaterialApp ➔ Scaffold ➔ Center ➔ DefaultTextStyle ➔ Column ➔ Text

📌 DefaultTextStyle-এর উদ্দেশ্য:
   - Descendant Text widgets-এর জন্য default text style সরবরাহ করা।
   - একাধিক Text widget-এ একই style বারবার লেখার প্রয়োজন কমানো।
   - Descendant Text-এর নিজস্ব style থাকলে সেই style default style-এর সঙ্গে
     merge হয়; নির্দিষ্ট property-তে child-এর দেওয়া value অগ্রাধিকার পায়।
   - Text widget ছাড়াও কিছু widget তাদের text rendering-এর জন্য inherited
     DefaultTextStyle ব্যবহার করতে পারে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. DefaultTextStyle একটি InheritedTheme; এটি descendant widget-এ style
      সরবরাহ করে।
   2. এটি একটি single-child widget; child হিসেবে একটি Widget নেয়।
   3. style এবং child required parameter।
   4. DefaultTextStyle.merge() নিকটবর্তী DefaultTextStyle-এর সঙ্গে নতুন style
      merge করার সুবিধা দেয়।
   5. DefaultTextStyle.of(context) নিকটতম DefaultTextStyle পড়তে ব্যবহার হয়।
   6. DefaultTextStyle.fallback() হলো fallback instance; এটি সাধারণত নিজে
      widget tree-তে বসানোর জন্য নয়।

📌 Text Style Inheritance:
   - Text widget-এর style null হলে DefaultTextStyle-এর style ব্যবহার করে।
   - Text widget-এর style দেওয়া থাকলে তা inherited style-এর সঙ্গে merge হয়।
   - TextStyle-এর inherit property false হলে inherited style merge করা হয় না।

📌 শেখার লক্ষ্য:
   - DefaultTextStyle দিয়ে একাধিক Text widget style করা।
   - inherited style এবং custom style override বোঝা।
   - DefaultTextStyle.merge() ব্যবহার করা।
   - DefaultTextStyle.of(context) দিয়ে বর্তমান default style পাওয়া।

================================================================================
🇧🇩 4. MAIN API REFERENCE – DEFAULTTEXTSTYLE
================================================================================

DefaultTextStyle({
  Key? key,
  required TextStyle style,
  TextAlign? textAlign,
  bool softWrap = true,
  TextOverflow overflow = TextOverflow.clip,
  int? maxLines,
  TextWidthBasis textWidthBasis = TextWidthBasis.parent,
  TextHeightBehavior? textHeightBehavior,
  required Widget child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Widget-এর identity নির্ধারণে ব্যবহৃত হয়।

2. style
   - Type: TextStyle
   - Required: Yes
   - Descendant text-এর default TextStyle।

3. textAlign
   - Type: TextAlign?
   - Default: null
   - Descendant text-এর default alignment।

4. softWrap
   - Type: bool
   - Default: true
   - Text প্রয়োজন অনুযায়ী পরবর্তী লাইনে wrap হবে কি না।

5. overflow
   - Type: TextOverflow
   - Default: TextOverflow.clip
   - Text overflow হলে কীভাবে দেখানো হবে।

6. maxLines
   - Type: int?
   - Default: null
   - Text-এর সর্বোচ্চ line সংখ্যা; null হলে এই property থেকে সীমা নির্ধারিত হয় না।

7. textWidthBasis
   - Type: TextWidthBasis
   - Default: TextWidthBasis.parent
   - Text-এর width কীভাবে নির্ধারিত হবে।

8. textHeightBehavior
   - Type: TextHeightBehavior?
   - Default: null
   - প্রথম ও শেষ লাইনের font leading কীভাবে প্রয়োগ হবে তা নিয়ন্ত্রণ করে।

9. child
   - Type: Widget
   - Required: Yes
   - যে descendant widget subtree-তে default style সরবরাহ করা হবে।

📌 Constructor / Static Members:

- DefaultTextStyle(...): নতুন default text style scope তৈরি করে।
- DefaultTextStyle.merge(...): নিকটবর্তী DefaultTextStyle-এর সঙ্গে style merge করে।
- DefaultTextStyle.of(context): context-এর নিকটতম DefaultTextStyle ফেরত দেয়।
- DefaultTextStyle.maybeOf(context): পাওয়া গেলে নিকটতম DefaultTextStyle দেয়;
  না থাকলে null ফেরত দেয়।
- DefaultTextStyle.fallback(): fallback DefaultTextStyle instance দেয়।

================================================================================
🇧🇩 4.1 TEXTSTYLE – RELEVANT PROPERTIES
================================================================================

TextStyle(
  // Inheritance
  inherit: true, // bool; inherited text style merge হবে কি না।

  // Text appearance
  color: null, // Color?
  backgroundColor: null, // Color?
  fontSize: null, // double?
  fontWeight: null, // FontWeight?
  fontStyle: null, // FontStyle?
  letterSpacing: null, // double?
  wordSpacing: null, // double?
  textBaseline: null, // TextBaseline?
  height: null, // double?
  leadingDistribution: null, // TextLeadingDistribution?

  // Decoration
  decoration: null, // TextDecoration?
  decorationColor: null, // Color?
  decorationStyle: null, // TextDecorationStyle?
  decorationThickness: null, // double?

  // Font
  fontFamily: null, // String?
  fontFamilyFallback: null, // List<String>?
  fontFeatures: null, // List<FontFeature>?
  fontVariations: null, // List<FontVariation>?

  // Paint and effects
  foreground: null, // Paint?
  background: null, // Paint?
  shadows: null, // List<Shadow>?
  overflow: null, // TextOverflow?

  // Other
  locale: null, // Locale?
  package: null, // String?
  debugLabel: null, // String?
)

📌 মনে রাখবে:
- TextStyle-এর অধিকাংশ visual property nullable; null হলে merge-এর সময়
  inherited style-এর value বজায় থাকতে পারে।
- foreground এবং color একসঙ্গে নির্দিষ্ট করা উচিত নয়।
- background এবং backgroundColor-ও একই সঙ্গে নির্দিষ্ট করা উচিত নয়।
- TextStyle-এর property-গুলোর সম্পূর্ণ ব্যাখ্যা TextStyle-এর নিজস্ব lesson-এ
  বিস্তারিতভাবে শেখা উচিত।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Text
   - সাধারণ text প্রদর্শন করে এবং DefaultTextStyle থেকে default style নেয়।

2. RichText
   - TextSpan-এর মাধ্যমে rich text তৈরি করে।
   - RichText সাধারণ Text-এর মতো স্বয়ংক্রিয়ভাবে DefaultTextStyle গ্রহণ করে না;
     প্রয়োজন হলে style স্পষ্টভাবে দিতে হয়।

3. TextSpan
   - RichText-এর text এবং nested span-এর style নির্ধারণ করে।

4. DefaultTextStyle.of(context)
   - নিকটতম DefaultTextStyle instance access করে।

5. DefaultTextStyle.maybeOf(context)
   - DefaultTextStyle ancestor না থাকলে null ফেরত দিতে পারে।

6. DefaultTextStyle.merge(...)
   - বিদ্যমান default style-এর সঙ্গে অতিরিক্ত style merge করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic Style Inheritance

DefaultTextStyle(
  style: const TextStyle(fontSize: 20, color: Colors.teal),
  child: const Text('Inherited Style'),
);

📌 B. Custom Style Override

DefaultTextStyle(
  style: const TextStyle(color: Colors.teal),
  child: const Text(
    'Custom Red Text',
    style: TextStyle(color: Colors.teal),
  ),
);

📌 C. DefaultTextStyle.merge()

DefaultTextStyle.merge(
  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
  child: const Text('Merged Style'),
);

📌 D. Read the Current Default Style

Builder(
  builder: (context) {
    final defaultStyle = DefaultTextStyle.of(context);
    return Text('Current Default Style', style: defaultStyle.style);
  },
);

📌 E. Check Whether a DefaultTextStyle Exists

Builder(
  builder: (context) {
    final defaultStyle = DefaultTextStyle.maybeOf(context);

    return Text(
      defaultStyle == null
          ? 'No DefaultTextStyle ancestor'
          : 'DefaultTextStyle found',
    );
  },
);

📌 F. Nested DefaultTextStyle

DefaultTextStyle(
  style: const TextStyle(color: Colors.teal),
  child: DefaultTextStyle(
    style: const TextStyle(fontSize: 24),
    child: const Text('Nested Default Style'),
  ),
);

📌 Nested style note:
   DefaultTextStyle.merge() ব্যবহার করলে parent style-এর সঙ্গে নতুন style
   merge হয়। সাধারণ DefaultTextStyle ব্যবহার করলে child scope-এর style
   আলাদাভাবে নির্ধারিত হয়; merge প্রয়োজন হলে merge constructor ব্যবহার করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Text
- RichText
- TextSpan
- TextStyle
- InheritedTheme
- BuildContext
- TextAlign
- TextOverflow
- TextWidthBasis
- TextHeightBehavior
- Builder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. একটি DefaultTextStyle দিয়ে একাধিক Text widget-এর fontSize এবং color
   নির্ধারণ করো।
2. একটি child Text-এর color নিজস্ব style দিয়ে override করো।
3. DefaultTextStyle.merge() ব্যবহার করে parent style-এর সঙ্গে fontWeight
   যোগ করো।
4. DefaultTextStyle.of(context) দিয়ে বর্তমান style পড়ো।
5. DefaultTextStyle.maybeOf(context) ব্যবহার করে ancestor আছে কি না পরীক্ষা
   করো।
6. Nested DefaultTextStyle তৈরি করে style inheritance এবং merge-এর পার্থক্য
   পর্যবেক্ষণ করো।
7. softWrap, maxLines এবং overflow-এর আচরণ পরীক্ষা করো।

================================================================================
*/
