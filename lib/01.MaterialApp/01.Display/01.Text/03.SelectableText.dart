import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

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
              textAlign: TextAlign.center,
              textDirection: TextDirection.ltr,
              maxLines: 3,
              style: const TextStyle(
                fontSize: 22,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
              cursorColor: Colors.red,
              selectionControls: materialTextSelectionControls,
              selectionColor: Colors.yellow,
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: SelectableText)
================================================================================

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
   - data (required): প্রদর্শনের String কনটেন্ট।
   - style: টেক্সট স্টাইল।
   - textAlign: টেক্সট এলাইনমেন্ট।
   - textDirection: লেখার দিক।
   - maxLines: সর্বোচ্চ লাইন সংখ্যা।
   - cursorColor: কার্সার রঙ।
   - selectionColor: সিলেকশন ব্যাকগ্রাউন্ড রঙ।
   - selectionControls: সিলেকশন হ্যান্ডেল কন্ট্রোল।
   - enableInteractiveSelection: ইন্টারেক্টিভ সিলেকশন সক্রিয়/নিষ্ক্রিয়।
   - showCursor: selection cursor দেখাবে কি না।
   - onTap: ট্যাপ ইভেন্ট হ্যান্ডলার।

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
   - Touch device-এ long press, আর mouse/trackpad-এ platform অনুযায়ী drag বা selection gesture ব্যবহার করা যায়।
   - Selection Handles প্রদর্শিত হয়।
   - প্রয়োজনীয় Text Select করেন।
   - Copy Option ব্যবহার করতে পারেন।

7. গুরুত্বপূর্ণ বিষয়:
   - সাধারণ Text Widget নিজে selection support করে না; একাধিক Text widget selectable করতে SelectionArea ব্যবহার করা যায়।
   - SelectableText দিয়ে সাধারণ Text Select ও Copy করা যায়।
   - Rich Text Selection-এর জন্য SelectableText.rich() ব্যবহার করা যায়।

📌 শেখার লক্ষ্য:
   - SelectableText Constructor বুঝতে পারা।
   - Selection Controls বুঝতে পারা।
   - Selection Color নিয়ন্ত্রণ করা।
   - Long Text Select ও Copy করা।
   - SelectableText.rich() ব্যবহার করতে পারা।
*/
/*
================================================================================
🇧🇩 3. SELECTABLETEXT – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================

SelectableText(
  // 1. data
  // Type: String
  // Required positional parameter.
  'Hello Flutter',

  // 2. key
  // Type: Key?
  // Default: null
  key: null,

  // 3. focusNode
  // Type: FocusNode?
  // Default: null
  focusNode: null,

  // 4. style
  // Type: TextStyle?
  // Default: null (uses the closest DefaultTextStyle)
  style: null,

  // 5. strutStyle
  // Type: StrutStyle?
  // Default: null
  strutStyle: null,

  // 6. textAlign
  // Type: TextAlign?
  // Default: null
  // Values: left, right, center, justify, start, end
  textAlign: null,

  // 7. textDirection
  // Type: TextDirection?
  // Default: null (uses ambient Directionality)
  // Values: ltr, rtl
  textDirection: null,

  // 8. textScaleFactor (Deprecated)
  // Type: double?
  // Default: null
  // Prefer textScaler.
  textScaleFactor: null,

  // 9. textScaler
  // Type: TextScaler?
  // Default: null (uses ambient text scaling)
  textScaler: null,

  // 10. showCursor
  // Type: bool
  // Default: false
  showCursor: false,

  // 11. autofocus
  // Type: bool
  // Default: false
  autofocus: false,

  // 12. toolbarOptions (Deprecated)
  // Type: ToolbarOptions?
  // Default: null
  // Prefer contextMenuBuilder.
  toolbarOptions: null,

  // 13. minLines
  // Type: int?
  // Default: null
  minLines: null,

  // 14. maxLines
  // Type: int?
  // Default: null
  maxLines: null,

  // 15. cursorWidth
  // Type: double
  // Default: 2.0
  cursorWidth: 2.0,

  // 16. cursorHeight
  // Type: double?
  // Default: null
  cursorHeight: null,

  // 17. cursorRadius
  // Type: Radius?
  // Default: null
  cursorRadius: null,

  // 18. cursorColor
  // Type: Color?
  // Default: null
  cursorColor: null,

  // 19. selectionColor
  // Type: Color?
  // Default: null
  selectionColor: null,

  // 20. selectionHeightStyle
  // Type: BoxHeightStyle?
  // Default: null
  selectionHeightStyle: null,

  // 21. selectionWidthStyle
  // Type: BoxWidthStyle?
  // Default: null
  selectionWidthStyle: null,

  // 22. dragStartBehavior
  // Type: DragStartBehavior
  // Default: DragStartBehavior.start
  // Values: start, down
  dragStartBehavior: DragStartBehavior.start,

  // 23. enableInteractiveSelection
  // Type: bool
  // Default: true
  enableInteractiveSelection: true,

  // 24. selectionControls
  // Type: TextSelectionControls?
  // Default: null (uses platform-appropriate controls)
  selectionControls: null,

  // 25. onTap
  // Type: GestureTapCallback?
  // Default: null
  onTap: null,

  // 26. scrollPhysics
  // Type: ScrollPhysics?
  // Default: null
  scrollPhysics: null,

  // 27. scrollBehavior
  // Type: ScrollBehavior?
  // Default: null
  scrollBehavior: null,

  // 28. semanticsLabel
  // Type: String?
  // Default: null
  semanticsLabel: null,

  // 29. textHeightBehavior
  // Type: TextHeightBehavior?
  // Default: null
  textHeightBehavior: null,

  // 30. textWidthBasis
  // Type: TextWidthBasis?
  // Default: null
  textWidthBasis: null,

  // 31. onSelectionChanged
  // Type: SelectionChangedCallback?
  // Default: null
  onSelectionChanged: null,

  // 32. contextMenuBuilder
  // Type: EditableTextContextMenuBuilder?
  // Default: Flutter's built-in selection menu builder.
  // Omit this argument to keep the default menu.

  // 33. magnifierConfiguration
  // Type: TextMagnifierConfiguration?
  // Default: null
  magnifierConfiguration: null,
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
*/
/*
================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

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

📌 G. Important Related Widgets:
   - Text
   - RichText
   - TextSpan
   - InlineSpan
   - WidgetSpan
   - SelectableText.rich()
   - SelectionArea
   - SelectionContainer

📌 H. Practice Tasks:
   1. Display a normal SelectableText.
   2. Apply different TextAlign values.
   3. Create a long paragraph and select a specific portion.
   4. Change the selection background color.
   5. Use SelectableText.rich() with multiple colors.
   6. Disable interactive selection.
   7. Create selectable Bangla and English mixed text.
   8. Use SelectableText inside a Card.
   9. Create a selectable report containing patient information.
   10. Create a selectable product description with different styles.

================================================================================
*/