import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const RichTextPracticeApp());
}

class RichTextPracticeApp extends StatelessWidget {
  const RichTextPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('RichText & TextSpan Practice')),
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(20),

            // RichText Widget
            child: RichText(
              textAlign: TextAlign.center,

              // Root TextSpan
              text: TextSpan(
                text: 'Welcome to ',
                style: TextStyle(fontSize: 22, color: Colors.black),

                // Nested TextSpan
                children: [
                  TextSpan(
                    text: 'Flutter',
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  TextSpan(
                    text: ' Learning!',
                    style: TextStyle(
                      color: Colors.green,
                      fontStyle: FontStyle.italic,
                    ),
                  ),

                  TextSpan(text: '\n\nLearn '),

                  TextSpan(
                    text: 'RichText',
                    style: TextStyle(
                      color: Colors.red,
                      decoration: TextDecoration.underline,
                    ),
                  ),

                  TextSpan(text: ' and '),

                  TextSpan(
                    text: 'TextSpan',
                    style: TextStyle(
                      color: Colors.purple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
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
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা
(Learning Widget: RichText & TextSpan)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):

   MaterialApp
      ➔ Scaffold
         ➔ Center
            ➔ Padding
               ➔ [ 🎯 RichText ]
                    ➔ TextSpan
                         ➔ TextSpan
                         ➔ TextSpan
                         ➔ TextSpan

📌 RichText-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - একই Text-এর মধ্যে একাধিক Style প্রদর্শন করা।
   - একই লাইনে বিভিন্ন Color ব্যবহার করা।
   - বিভিন্ন Font Size এবং Font Weight ব্যবহার করা।
   - Nested TextSpan তৈরি করা।
   - Text-এর নির্দিষ্ট অংশে আলাদা Decoration প্রয়োগ করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):

   RichText:
   - Text-এর Layout ও Alignment নিয়ন্ত্রণ করে।
   - TextSpan গ্রহণ করে।
   - Maximum Lines এবং Overflow নিয়ন্ত্রণ করে।
   - Text Scaling এবং Text Direction নিয়ন্ত্রণ করে।

   TextSpan:
   - Text Content নির্ধারণ করে।
   - Text Style নির্ধারণ করে।
   - Children-এর মাধ্যমে Nested Span তৈরি করে।
   - Parent থেকে Style Inherit করতে পারে।

3. প্রধান বৈশিষ্ট্য (Key Features):

   RichText:
   - Text Alignment
   - Text Direction
   - Text Scaling
   - Maximum Lines
   - Text Overflow
   - Text Width Basis

   TextSpan:
   - Text Content
   - Text Style
   - Nested Children
   - Gesture Recognizer
   - Semantics Label
   - Locale

4. Widget Relationship:

   RichText:
   - এটি একটি Widget।
   - এটি একটি Leaf Widget।
   - এর নিজস্ব child parameter নেই।
   - এর text parameter-এর মাধ্যমে InlineSpan গ্রহণ করে।

   TextSpan:
   - এটি Widget নয়।
   - এটি InlineSpan-এর Subclass।
   - এর children parameter আছে।
   - একাধিক Nested TextSpan গ্রহণ করতে পারে।

5. State Management:
   - RichText নিজে StatefulWidget নয়।
   - TextSpan নিজে Stateful নয়।
   - Parent Widget-এর State পরিবর্তনের মাধ্যমে Text
     এবং Style পরিবর্তন করা যায়।

6. Style Inheritance:
   - Parent TextSpan-এর Style Child TextSpan-এ Inherit হয়।
   - Child-এর নিজস্ব Style থাকলে সেটি Parent Style-এর
     সংশ্লিষ্ট বৈশিষ্ট্য Override করে।

7. গুরুত্বপূর্ণ পার্থক্য:

   Text:
   - সাধারণ Text প্রদর্শন করে।

   RichText:
   - Advanced Styled Text প্রদর্শন করে।

   TextSpan:
   - Text Content এবং Style নির্ধারণ করে।

   Text.rich():
   - Text Widget-এর Rich Text Constructor।

📌 শেখার লক্ষ্য (Learning Objectives):

   - RichText Constructor বুঝতে পারা।
   - TextSpan Constructor বুঝতে পারা।
   - Parent ও Child TextSpan বুঝতে পারা।
   - Style Inheritance বুঝতে পারা।
   - একাধিক Text Style প্রয়োগ করতে পারা।
   - Rich Text-এর মাধ্যমে Advanced UI তৈরি করতে পারা।

================================================================================
🇧🇩 3. RICHTEXT – PROPERTIES WITH DEFAULT VALUES
================================================================================

RichText(
  // 1. text
  // Type: InlineSpan
  // Default: No default value (Required)
  // Receives TextSpan or another InlineSpan.
  text: const TextSpan(text: 'Hello'),

  // 2. textAlign
  // Type: TextAlign
  // Default: TextAlign.start
  // Available values:
  // TextAlign.left
  // TextAlign.right
  // TextAlign.center
  // TextAlign.justify
  // TextAlign.start
  // TextAlign.end
  textAlign: TextAlign.start,

  // 3. textDirection
  // Type: TextDirection?
  // Default: null (Ambient Directionality)
  // Available values:
  // TextDirection.ltr
  // TextDirection.rtl
  textDirection: null,

  // 4. softWrap
  // Type: bool
  // Default: true
  // Values: true, false
  softWrap: true,

  // 5. overflow
  // Type: TextOverflow
  // Default: TextOverflow.clip
  // Available values:
  // TextOverflow.clip
  // TextOverflow.fade
  // TextOverflow.ellipsis
  // TextOverflow.visible
  overflow: TextOverflow.clip,

  // 6. textScaler
  // Type: TextScaler?
  // Default: null (Ambient text scaler)
  // Examples:
  // TextScaler.noScaling
  // TextScaler.linear(1.0)
  // TextScaler.linear(1.5)
  // TextScaler.linear(2.0)
  textScaler: null,

  // 7. maxLines
  // Type: int?
  // Default: null (Unlimited)
  maxLines: null,

  // 8. locale
  // Type: Locale?
  // Default: null
  locale: null,

  // 9. strutStyle
  // Type: StrutStyle?
  // Default: null
  // Controls line height and vertical text metrics.
  strutStyle: null,

  // 10. textWidthBasis
  // Type: TextWidthBasis
  // Default: TextWidthBasis.parent
  // Available values:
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
🇧🇩 4. TEXTSPAN – PROPERTIES WITH DEFAULT VALUES
================================================================================

TextSpan(

  // 1. text
  // Type: String?
  // Default: null
  // Actual text content.
  text: 'Hello',

  // 2. children
  // Type: List<InlineSpan>?
  // Default: null
  // Can contain:
  // TextSpan
  // WidgetSpan
  children: null,

  // 3. style
  // Type: TextStyle?
  // Default: null
  style: null,

  // 4. recognizer
  // Type: GestureRecognizer?
  // Default: null
  // Used for tap and other gesture interactions.
  recognizer: null,

  // 5. mouseCursor
  // Type: MouseCursor?
  // Default: null
  // Available examples:
  // SystemMouseCursors.basic
  // SystemMouseCursors.click
  // SystemMouseCursors.text
  mouseCursor: null,

  // 6. onEnter
  // Type: PointerEnterEventListener?
  // Default: null
  onEnter: null,

  // 7. onExit
  // Type: PointerExitEventListener?
  // Default: null
  onExit: null,

  // 8. semanticsLabel
  // Type: String?
  // Default: null
  semanticsLabel: null,

  // 9. locale
  // Type: Locale?
  // Default: null
  locale: null,

  // 10. spellOut
  // Type: bool?
  // Default: null
  // Values: true, false
  spellOut: null,

  // 11. semanticsIdentifier
  // Type: String?
  // Default: null
  semanticsIdentifier: null,
);
*/
/*
================================================================================
🇧🇩 5. TEXTSTYLE – ALL MAIN PROPERTIES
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
  // Values:
  // FontStyle.normal
  // FontStyle.italic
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
🇧🇩 6. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Parent and Child Style Inheritance

RichText(
  text: TextSpan(
    text: 'Parent ',
    style: const TextStyle(
      fontSize: 24,
      color: Colors.blue,
    ),
    children: [
      TextSpan(
        text: 'Child 1 ',
        // Inherits parent style.
      ),
      TextSpan(
        text: 'Child 2',
        style: const TextStyle(
          color: Colors.red,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  ),
);

📌 B. Nested TextSpan

RichText(
  text: TextSpan(
    text: 'Flutter ',
    children: [
      TextSpan(
        text: 'Learning ',
        children: [
          TextSpan(
            text: 'Advanced',
            style: TextStyle(color: Colors.green),
          ),
        ],
      ),
    ],
  ),
);

📌 C. TextSpan with Tap Interaction

// Requires:
// import 'package:flutter/gestures.dart';

RichText(
  text: TextSpan(
    children: [
      const TextSpan(text: 'Visit '),
      TextSpan(
        text: 'Google',
        style: const TextStyle(
          color: Colors.blue,
          decoration: TextDecoration.underline,
        ),
        recognizer: TapGestureRecognizer()
          ..onTap = () {
            // Handle tap.
          },
      ),
    ],
  ),
);

// Remember:
// Dispose GestureRecognizer when it is manually managed.
// For navigation or URL launching, use an appropriate handler.

📌 D. WidgetSpan

RichText(
  text: TextSpan(
    children: [
      const TextSpan(text: 'Flutter '),
      WidgetSpan(
        alignment: PlaceholderAlignment.middle,
        child: Icon(
          Icons.favorite,
          color: Colors.red,
          size: 22,
        ),
      ),
      const TextSpan(text: ' Learning'),
    ],
  ),
);

📌 E. Text.rich()

const Text.rich(
  TextSpan(
    text: 'Hello ',
    children: [
      TextSpan(
        text: 'Flutter',
        style: TextStyle(
          color: Colors.blue,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  ),
);

📌 F. SelectableText.rich()

SelectableText.rich(
  TextSpan(
    text: 'Hello ',
    children: [
      TextSpan(
        text: 'Flutter',
        style: TextStyle(color: Colors.blue),
      ),
    ],
  ),
);

📌 G. Related Classes and Widgets

- InlineSpan
- TextSpan
- WidgetSpan
- RichText
- Text
- Text.rich()
- SelectableText
- SelectableText.rich()

================================================================================
🇧🇩 7. PRACTICE TASKS
================================================================================

Task 01:
Create RichText with five different colors.

Task 02:
Create Parent TextSpan with fontSize 24.

Task 03:
Create three Child TextSpan with different font weights.

Task 04:
Use TextDecoration.underline, overline and lineThrough.

Task 05:
Create nested TextSpan with three levels.

Task 06:
Create a clickable TextSpan using GestureRecognizer.

Task 07:
Insert an Icon between two TextSpan using WidgetSpan.

Task 08:
Create the same design using Text.rich().

Task 09:
Create selectable rich text using SelectableText.rich().

Task 10:
Create a Bangla and English mixed RichText example.

================================================================================
🇧🇩 END OF RICHTEXT & TEXTSPAN LESSON
================================================================================
*/
