import 'package:material_ui/material_ui.dart';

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
      theme: ThemeData(colorSchemeSeed: Colors.teal),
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
                      color: Colors.teal,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  TextSpan(
                    text: ' Learning!',
                    style: TextStyle(
                      color: Colors.teal,
                      fontStyle: FontStyle.italic,
                    ),
                  ),

                  TextSpan(text: '\n\nLearn '),

                  TextSpan(
                    text: 'RichText',
                    style: TextStyle(
                      color: Colors.teal,
                      decoration: TextDecoration.underline,
                    ),
                  ),

                  TextSpan(text: ' and '),

                  TextSpan(
                    text: 'TextSpan',
                    style: TextStyle(
                      color: Colors.teal,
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
🇧🇩 2. CODE BREAKDOWN
================================================================================

📌 Complete Runnable Example-এর গুরুত্বপূর্ণ অংশ:

1. main()
   - runApp() দিয়ে Flutter Application চালু করে।

2. RichTextPracticeApp
   - StatelessWidget হিসেবে MaterialApp তৈরি করে।
   - Scaffold-এর মাধ্যমে AppBar ও Body নির্ধারণ করে।

3. Padding ও Center
   - Text-এর চারপাশে spacing এবং screen-এর মাঝখানে অবস্থান নিয়ন্ত্রণ করে।

4. RichText
   - text parameter-এ একটি InlineSpan গ্রহণ করে।
   - textAlign দিয়ে Text-এর Alignment নিয়ন্ত্রণ করে।

5. Root TextSpan
   - মূল Text Content এবং Default TextStyle নির্ধারণ করে।

6. Nested TextSpan
   - children List-এর মাধ্যমে একাধিক TextSpan যুক্ত করে।
   - প্রতিটি Child নিজের আলাদা TextStyle দিতে পারে।
   - Child-এর Style না দেওয়া বৈশিষ্ট্য Parent থেকে inherit হয়।

📌 মনে রাখবে:
RichText হলো Widget; TextSpan হলো InlineSpan-এর একটি ধরন, Widget নয়।
================================================================================
*/
/*
================================================================================
🇧🇩 3. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: RichText & TextSpan)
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
   - এটি একটি Leaf Widget (নিজে অন্য Widget-কে child হিসেবে ধারণ করে না)।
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
   - Parent Widget-এর State পরিবর্তনের মাধ্যমে Text এবং Style পরিবর্তন করা যায়।

6. Style Inheritance:
   - Parent TextSpan-এর Style child TextSpan-এ inherit হয়; child-এর নিজস্ব style parent-এর সংশ্লিষ্ট বৈশিষ্ট্য override করে।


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
*/
/*
================================================================================
🇧🇩 4. RICHTEXT – ALL PROPERTIES WITH DEFAULT VALUES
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
  // Values:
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
  // Values: TextDirection.ltr, TextDirection.rtl
  textDirection: null,

  // 4. softWrap
  // Type: bool
  // Default: true
  // Values: true, false
  softWrap: true,

  // 5. overflow
  // Type: TextOverflow
  // Default: TextOverflow.clip
  // Values:
  // TextOverflow.clip
  // TextOverflow.fade
  // TextOverflow.ellipsis
  // TextOverflow.visible
  overflow: TextOverflow.clip,

  // 6. textScaler
  // Type: TextScaler?
  // Default: null (Ambient text scaler)
  // Examples: TextScaler.noScaling, TextScaler.linear(1.0), TextScaler.linear(1.5)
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
  // Values: TextWidthBasis.parent, TextWidthBasis.longestLine
  textWidthBasis: TextWidthBasis.parent,

  // 11. textHeightBehavior
  // Type: TextHeightBehavior?
  // Default: null
  textHeightBehavior: null,

  // 12. selectionColor
  // Type: Color?
  // Default: null
  selectionColor: null,

  // 13. selectionRegistrar
  // Type: SelectionRegistrar?
  // Default: null
  // Registers this RichText with a selection container when provided.
  selectionRegistrar: null,
);
*/
/*
================================================================================
🇧🇩 4.1 TEXTSPAN – ALL MAIN PROPERTIES WITH DEFAULT VALUES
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
  // Examples: SystemMouseCursors.basic, .click, .text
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
🇧🇩 4.2 TEXTSTYLE – ALL MAIN PROPERTIES WITH DEFAULT VALUES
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
  // Values: FontStyle.normal, FontStyle.italic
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
  // Values: TextBaseline.alphabetic, TextBaseline.ideographic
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
*/

/*
================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. InlineSpan
   - TextSpan ও WidgetSpan-এর Base Class।
   - Text-এর Inline Content ও Span Structure নির্ধারণ করে।

2. WidgetSpan
   - RichText-এর মধ্যে Widget যুক্ত করতে ব্যবহৃত হয়।
   - alignment, baseline ও child গুরুত্বপূর্ণ বৈশিষ্ট্য।

3. Text.rich()
   - Text Widget-এর মাধ্যমে InlineSpan প্রদর্শন করে।
   - সাধারণ RichText ব্যবহারের বিকল্প হতে পারে।

4. SelectableText.rich()
   - Rich Text-কে Selectable করে প্রদর্শন করে।

5. TextAlign
   - Text Alignment নির্ধারণ করে।

6. TextOverflow
   - Text সীমা অতিক্রম করলে কীভাবে প্রদর্শিত হবে তা নির্ধারণ করে।

7. TextScaler
   - Text Scaling নিয়ন্ত্রণ করে।

8. TextStyle
   - Text-এর Font, Color, Decoration ও অন্যান্য Style নির্ধারণ করে।

9. GestureRecognizer / TapGestureRecognizer
   - TextSpan-এর নির্দিষ্ট অংশে Gesture Interaction যোগ করে।
   - তৈরি করা Recognizer-এর dispose() অবশ্যই owner Widget-এ call করতে হবে।
================================================================================
*/
/*
================================================================================
🇧🇩 6. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Parent and Child Style Inheritance

RichText(
  text: TextSpan(
    text: 'Parent ',
    style: const TextStyle(fontSize: 24, color: Colors.teal),
    children: [
      TextSpan(text: 'Child 1 ', style: const TextStyle()),
      TextSpan(
        text: 'Child 2',
        style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.bold),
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
            style: TextStyle(color: Colors.teal),
          ),
        ],
      ),
    ],
  ),
);

📌 C. TextSpan with Tap Interaction

// A GestureRecognizer must be disposed by the widget that creates it.
class ClickableRichText extends StatefulWidget {
  const ClickableRichText({super.key});

  @override
  State<ClickableRichText> createState() => _ClickableRichTextState();
}

class _ClickableRichTextState extends State<ClickableRichText> {
  late final TapGestureRecognizer _recognizer;

  @override
  void initState() {
    super.initState();
    _recognizer = TapGestureRecognizer()..onTap = _handleTap;
  }

  void _handleTap() {
    // Handle the tap.
  }

  @override
  void dispose() {
    _recognizer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          const TextSpan(text: 'Visit '),
          TextSpan(
            text: 'Google',
            style: const TextStyle(
              color: Colors.teal,
              decoration: TextDecoration.underline,
            ),
            recognizer: _recognizer,
          ),
        ],
      ),
    );
  }
}

📌 D. WidgetSpan (embed Icon in RichText)

RichText(
  text: TextSpan(
    children: [
      const TextSpan(text: 'Flutter '),
      WidgetSpan(
        alignment: PlaceholderAlignment.middle,
        child: Icon(Icons.favorite, color: Colors.teal, size: 22),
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
        style: TextStyle(color: Colors.teal, fontWeight: FontWeight.bold),
      ),
    ],
  ),
);



================================================================================
*/
/*
================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- InlineSpan
- TextSpan
- WidgetSpan
- RichText
- Text
- DefaultTextStyle
- SelectableText
- TextStyle
- TextScaler
- StrutStyle
- TextHeightBehavior
- GestureRecognizer
- TapGestureRecognizer
================================================================================
*/
/*
================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create RichText with five different colors.
2. Create Parent TextSpan with fontSize 24.
3. Create three Child TextSpan with different font weights.
4. Use TextDecoration.underline, overline and lineThrough.
5. Create nested TextSpan with three levels.
6. Create a clickable TextSpan using GestureRecognizer.
7. Insert an Icon between two TextSpan using WidgetSpan.
8. Create the same design using Text.rich().
9. Create selectable rich text using SelectableText.rich().
10. Create a Bangla and English mixed RichText example.
================================================================================
*/
