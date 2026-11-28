/* SECTION 1: COMPLETE RUNNABLE EXAMPLE */

import 'package:flutter/material.dart';

void main() {
  runApp(const SelectableTextPracticeApp());
}

class SelectableTextPracticeApp extends StatelessWidget {
  const SelectableTextPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('SelectableText Practice')),
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(20),

            child: SelectableText.rich(
              const TextSpan(
                text:
                    'Welcome to Flutter Learning! You can select and copy this text.',
              ),

              // Text alignment
              textAlign: TextAlign.center,

              // Text direction
              textDirection: TextDirection.ltr,

              // Maximum lines
              maxLines: 3,

              // Text styling
              style: const TextStyle(
                fontSize: 22,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),

              // Selection cursor color
              cursorColor: Colors.red,

              // Selection handles color
              selectionControls: materialTextSelectionControls,

              // Selection background color
              selectionColor: Colors.yellow,
            ),
          ),
        ),
      ),
    );
  }
}

/* SECTION 2: LEARNING WIDGET FOCUSED EXPLANATION

🇧🇩 লার্নিং উইজেট ফোকাসড ব্যাখ্যা
(Learning Widget: SelectableText)

📌 উইজেটটির অবস্থান (Widget Hierarchy):

   MaterialApp
      ➔ Scaffold
         ➔ Center
            ➔ Padding
               ➔ [ 🎯 SelectableText ]

📌 SelectableText-এর মূল কাজ ও ভূমিকা:

1. উদ্দেশ্য (Purpose):
   - স্ক্রিনে Text প্রদর্শন করা।
   - ব্যবহারকারীকে Text Select করার সুযোগ দেওয়া।
   - Select করা Text Copy করার সুযোগ দেওয়া।
   - Long Text থেকে নির্দিষ্ট অংশ Select করা।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - Text Content নির্ধারণ করা।
   - Text Alignment নিয়ন্ত্রণ করা।
   - Text Style নির্ধারণ করা।
   - Maximum Lines নিয়ন্ত্রণ করা।
   - Selection Color নির্ধারণ করা।
   - Cursor এবং Selection Handles নিয়ন্ত্রণ করা।

3. প্রধান বৈশিষ্ট্য (Key Features):

   - Text Selection
   - Text Copy
   - Text Styling
   - Text Alignment
   - Text Overflow
   - Text Scaling
   - Accessibility
   - Selection Controls

4. Child Relationship:
   - SelectableText একটি Leaf Widget।
   - এর নিজস্ব কোনো child parameter নেই।
   - এটি Widget Tree-তে অন্য Widget-এর child হিসেবে ব্যবহার করা যায়।

5. State Management:
   - এটি StatefulWidget।
   - নিজস্ব Selection State পরিচালনা করে।
   - Parent State পরিবর্তনের মাধ্যমে Text পরিবর্তন করা যায়।

6. Selection Process:
   - ব্যবহারকারী Text-এর উপর Long Press করেন।
   - Selection Handles প্রদর্শিত হয়।
   - প্রয়োজনীয় Text Select করেন।
   - Copy Option ব্যবহার করতে পারেন।

7. গুরুত্বপূর্ণ বিষয়:
   - সাধারণ Text Widget-এ সরাসরি Text Selection করা যায় না।
   - SelectableText দিয়ে সাধারণ Text Select ও Copy করা যায়।
   - Rich Text Selection-এর জন্য SelectableText.rich() ব্যবহার করা যায়।

📌 শেখার লক্ষ্য:
   - SelectableText Constructor বুঝতে পারা।
   - Selection Controls বুঝতে পারা।
   - Selection Color নিয়ন্ত্রণ করা।
   - Long Text Select ও Copy করা।
   - SelectableText.rich() ব্যবহার করতে পারা।

*/

/* SECTION 3: SELECTABLETEXT – PROPERTIES WITH DEFAULT VALUES */
/*
SelectableText(
  // 1. data
  // Type: String
  // Required: Yes
  // Text content.
  'Hello Flutter',

  // 2. focusNode
  // Type: FocusNode?
  // Default: null
  focusNode: null,

  // 3. style
  // Type: TextStyle?
  // Default: null
  style: null,

  // 4. strutStyle
  // Type: StrutStyle?
  // Default: null
  strutStyle: null,

  // 5. textAlign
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

  // 6. textDirection
  // Type: TextDirection?
  // Default: null
  // Values:
  // TextDirection.ltr
  // TextDirection.rtl
  textDirection: null,

  // 7. showCursor
  // Type: bool?
  // Default: null
  // Values: true, false
  showCursor: null,

  // 8. autofocus
  // Type: bool
  // Default: false
  // Values: true, false
  autofocus: false,

  // 9. obscuringCharacter
  // Type: String
  // Default: '•'
  obscuringCharacter: '•',

  // 10. obscureText
  // Type: bool
  // Default: false
  // Values: true, false
  obscureText: false,

  // 11. autocorrect
  // Type: bool
  // Default: true
  // Values: true, false
  autocorrect: true,

  // 12. enableSuggestions
  // Type: bool
  // Default: true
  // Values: true, false
  enableSuggestions: true,

  // 13. maxLines
  // Type: int?
  // Default: null
  maxLines: null,

  // 14. minLines
  // Type: int?
  // Default: null
  minLines: null,

  // 15. expands
  // Type: bool
  // Default: false
  // Values: true, false
  expands: false,

  // 16. maxLength
  // Type: int?
  // Default: null
  maxLength: null,

  // 17. cursorWidth
  // Type: double
  // Default: 2.0
  cursorWidth: 2.0,

  // 18. cursorHeight
  // Type: double?
  // Default: null
  cursorHeight: null,

  // 19. cursorRadius
  // Type: Radius?
  // Default: null
  cursorRadius: null,

  // 20. cursorColor
  // Type: Color?
  // Default: null
  cursorColor: null,

  // 21. selectionHeightStyle
  // Type: BoxHeightStyle
  // Default: BoxHeightStyle.tight
  // Values:
  // BoxHeightStyle.tight
  // BoxHeightStyle.max
  selectionHeightStyle: BoxHeightStyle.tight,

  // 22. selectionWidthStyle
  // Type: BoxWidthStyle
  // Default: BoxWidthStyle.tight
  // Values:
  // BoxWidthStyle.tight
  // BoxWidthStyle.max
  selectionWidthStyle: BoxWidthStyle.tight,

  // 23. keyboardType
  // Type: TextInputType
  // Default: TextInputType.text
  // Values include:
  // TextInputType.text
  // TextInputType.multiline
  // TextInputType.number
  // TextInputType.phone
  // TextInputType.datetime
  // TextInputType.emailAddress
  // TextInputType.url
  keyboardType: TextInputType.text,

  // 24. textInputAction
  // Type: TextInputAction?
  // Default: null
  textInputAction: null,

  // 25. textCapitalization
  // Type: TextCapitalization
  // Default: TextCapitalization.none
  // Values:
  // TextCapitalization.none
  // TextCapitalization.characters
  // TextCapitalization.words
  // TextCapitalization.sentences
  textCapitalization: TextCapitalization.none,

  // 26. onTap
  // Type: GestureTapCallback?
  // Default: null
  onTap: null,

  // 27. onEditingComplete
  // Type: VoidCallback?
  // Default: null
  onEditingComplete: null,

  // 28. onSubmitted
  // Type: ValueChanged<String>?
  // Default: null
  onSubmitted: null,

  // 29. inputFormatters
  // Type: List<TextInputFormatter>?
  // Default: null
  inputFormatters: null,

  // 30. enabled
  // Type: bool?
  // Default: true
  // Values: true, false
  enabled: true,

  // 31. cursorOpacityAnimates
  // Type: bool?
  // Default: null
  cursorOpacityAnimates: null,

  // 32. selectionControls
  // Type: TextSelectionControls?
  // Default: null
  selectionControls: null,

  // 33. buildCounter
  // Type: InputCounterWidgetBuilder?
  // Default: null
  buildCounter: null,

  // 34. scrollPhysics
  // Type: ScrollPhysics?
  // Default: null
  scrollPhysics: null,

  // 35. autofillHints
  // Type: Iterable<String>?
  // Default: null
  autofillHints: null,

  // 36. scrollController
  // Type: ScrollController?
  // Default: null
  scrollController: null,

  // 37. restorationId
  // Type: String?
  // Default: null
  restorationId: null,

  // 38. enableInteractiveSelection
  // Type: bool?
  // Default: null
  // Values: true, false
  enableInteractiveSelection: null,

  // 39. selectionColor
  // Type: Color?
  // Default: null
  selectionColor: null,

  // 40. dragStartBehavior
  // Type: DragStartBehavior
  // Default: DragStartBehavior.start
  // Values:
  // DragStartBehavior.start
  // DragStartBehavior.down
  dragStartBehavior: DragStartBehavior.start,

  // 41. magnifierConfiguration
  // Type: TextMagnifierConfiguration?
  // Default: null
  magnifierConfiguration: null,

  // 42. contentInsertionConfiguration
  // Type: ContentInsertionConfiguration?
  // Default: null
  contentInsertionConfiguration: null,

  // 43. contextMenuBuilder
  // Type: EditableTextContextMenuBuilder?
  // Default: null
  contextMenuBuilder: null,

  // 44. spellCheckConfiguration
  // Type: SpellCheckConfiguration?
  // Default: null
  spellCheckConfiguration: null,

  // 45. smartDashesType
  // Type: SmartDashesType?
  // Default: null
  smartDashesType: null,

  // 46. smartQuotesType
  // Type: SmartQuotesType?
  // Default: null
  smartQuotesType: null,

  // 47. onAppPrivateCommand
  // Type: AppPrivateCommandCallback?
  // Default: null
  onAppPrivateCommand: null,

  // 48. cursorHeight
  // Already documented above.
);


/* SECTION 4: TEXTSTYLE – ALL MAIN PROPERTIES */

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

/* SECTION 5: EXTRA LEARNING – ADDITIONAL PRACTICE */

/*
📌 A. SelectableText.rich()

SelectableText.rich(
  TextSpan(
    text: 'Welcome to ',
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

📌 B. Selection Color

SelectableText(
  'Select this text.',
  selectionColor: Colors.yellow,
);

📌 C. Disable Text Selection

SelectableText(
  'Text selection disabled.',
  enableInteractiveSelection: false,
);

📌 D. Custom Selection Controls

SelectableText(
  'Custom selection controls.',
  selectionControls: materialTextSelectionControls,
);

📌 E. Long Text Selection

SelectableText(
  'Flutter is a cross-platform UI toolkit. '
  'It allows developers to create applications '
  'for Android, iOS, Web, Windows, macOS and Linux.',
  maxLines: null,
);

📌 F. SelectableText with onTap

SelectableText(
  'Tap this text.',
  onTap: () {
    // Handle tap.
  },
);

📌 G. Related Widgets and Classes

- Text
- RichText
- TextSpan
- InlineSpan
- WidgetSpan
- SelectableText.rich()
- SelectionArea
- SelectionContainer

*/

/* SECTION 6: PRACTICE TASKS */

/*
Task 01:
Display a normal SelectableText.

Task 02:
Apply different TextAlign values.

Task 03:
Create a long paragraph and select a specific portion.

Task 04:
Change the selection background color.

Task 05:
Use SelectableText.rich() with multiple colors.

Task 06:
Disable interactive selection.

Task 07:
Create selectable Bangla and English mixed text.

Task 08:
Use SelectableText inside a Card.

Task 09:
Create a selectable report containing patient information.

Task 10:
Create a selectable product description with different styles.

================================================================================
END OF SELECTABLETEXT LESSON
================================================================================
*/
