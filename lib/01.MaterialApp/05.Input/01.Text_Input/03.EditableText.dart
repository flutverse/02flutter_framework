// File: 03.EditableText.dart
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() {
  runApp(const EditableTextPracticeApp());
}

class EditableTextPracticeApp extends StatefulWidget {
  const EditableTextPracticeApp({super.key});

  @override
  State<EditableTextPracticeApp> createState() => _EditableTextPracticeAppState();
}

class _EditableTextPracticeAppState extends State<EditableTextPracticeApp> {
  final TextEditingController _controller = TextEditingController(text: 'Editable text value');
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('03.EditableText Practice'),
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: EditableText(
              controller: _controller,
              focusNode: _focusNode,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.black,
              ),
              cursorColor: Colors.deepPurple,
              backgroundCursorColor: Colors.grey,
              maxLines: 3,
              minLines: 1,
              textAlign: TextAlign.start,
              textDirection: TextDirection.ltr,
            ),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. লার্নিং উইজেট ফোকাসড ব্যাখ্যা (Learning Widget: EditableText)
================================================================================

📌 উইজেটটির অবস্থান (Widget Hierarchy):
   MaterialApp ➔ Scaffold ➔ Center ➔ Padding ➔ [ 🎯 EditableText ]

📌 EditableText-এর মূল কাজ ও ভূমিকা (Purpose & Role):

1. উদ্দেশ্য (Purpose):
   - নিম্ন-স্তরের editable text input উইজেট।
   - কীবোর্ড ইনপুট, কার্সর, সিলেকশন, কপি/পেস্ট হ্যান্ডেল করে।
   - TextField/TextFormField-এর ভিত্তি উইজেট।
   - সরাসরি স্টাইলিং, ফোকাস ও কন্ট্রোলার নিয়ন্ত্রণ দেয়।

2. প্যারামিটার ম্যাপিং (Parameter Mapping):
   - controller (required): টেক্সট কন্টেন্ট ও সিলেকশন নিয়ন্ত্রণ।
   - focusNode (required): ফোকাস নিয়ন্ত্রণ।
   - style (required): টেক্সটের ভিজ্যুয়াল স্টাইল (TextStyle)।
   - cursorColor (required): কার্সরের রঙ।
   - backgroundCursorColor: কার্সর ব্যাকগ্রাউন্ড রঙ।
   - textAlign: টেক্সট অ্যালাইনমেন্ট।
   - textDirection: লেখার দিক।
   - maxLines: সর্বোচ্চ লাইন সংখ্যা।
   - minLines: সর্বনিম্ন লাইন সংখ্যা।
   - readOnly: শুধু পড়ার জন্য।
   - obscureText: পাসওয়ার্ড ধরনের গোপন ইনপুট।
   - autocorrect: অটোকারেক্ট চালু/বন্ধ।
   - enableSuggestions: সাজেশন চালু/বন্ধ।
   - enableInteractiveSelection: ইন্টারঅ্যাকটিভ সিলেকশন।
   - showCursor: কার্সর দেখাবে কি না।
   - cursorWidth: কার্সরের প্রস্থ।
   - cursorHeight: কার্সরের উচ্চতা।
   - cursorRadius: কার্সরের ব্যাসার্ধ।
   - cursorOpacityAnimates: কার্সর অ্যানিমেশন।
   - selectionColor: সিলেকশনের রঙ।
   - textScaleFactor / textScaler: ফন্ট স্কেলিং।
   - autofocus: অটো ফোকাস।
   - inputFormatters: ইনপুট ফরম্যাটার।
   - keyboardType: কীবোর্ডের ধরন।
   - textCapitalization: ক্যাপিটালাইজেশন।
   - scrollPhysics: স্ক্রল ফিজিক্স।
   - scrollController: স্ক্রল কন্ট্রোলার।
   - enableIMEPersonalizedLearning: IME লার্নিং।
   - clipBehavior: ক্লিপিং আচরণ।
   - restorationId: স্টেট রিস্টোরেশন।
   - rendererIgnoresPointer: পয়েন্টার ইগনোর।
   - mouseCursor: মাউস কার্সর।

3. প্রধান বৈশিষ্ট্য (Key Features):
   - Low-level editable text
   - Controller & FocusNode based
   - Cursor & selection handling
   - Keyboard input support
   - Customizable styling
   - Copy/paste/select all

4. Child Relationship:
   - EditableText একটি Leaf Widget।
   - এর নিজস্ব কোনো child parameter নেই।
   - অন্য Widget-এর child হিসেবে ব্যবহার করা যায়।

5. State Management:
   - EditableText নিজে StatefulWidget।
   - TextEditingController ও FocusNode-এর মাধ্যমে স্টেট নিয়ন্ত্রণ করা হয়।
   - setState বা অন্য State Management ব্যবহার করা যায়।

6. গুরুত্বপূর্ণ বিষয়:
   - controller ও focusNode উভয়ই required।
   - style ও cursorColor উভয়ই required।
   - TextField/TextFormField-এর তুলনায় বেশি নিয়ন্ত্রণ দেয়।
   - সরাসরি decoration (InputDecoration) সাপোর্ট করে না।

📌 শেখার লক্ষ্য (Learning Objectives):
   - EditableText Constructor বুঝতে পারা।
   - প্রতিটি Property-এর কাজ ও Default Value জানা।
   - TextEditingController ও FocusNode ব্যবহার করতে পারা।
   - বাস্তব Application-এ EditableText Widget ব্যবহার করতে পারা।

================================================================================
🇧🇩 3. EDITABLETEXT – ALL PROPERTIES WITH DEFAULT VALUES
================================================================================


EditableText(
  // 0. controller (Required)
  // Type: TextEditingController
  // Default: None (Required)
  controller: TextEditingController(),

  // 1. focusNode (Required)
  // Type: FocusNode
  // Default: None (Required)
  focusNode: FocusNode(),

  // 2. style (Required)
  // Type: TextStyle
  // Default: None (Required)
  style: const TextStyle(),

  // 3. cursorColor (Required)
  // Type: Color
  // Default: None (Required)
  cursorColor: Colors.black,

  // 4. backgroundCursorColor
  // Type: Color?
  // Default: null
  backgroundCursorColor: null,

  // 5. textAlign
  // Type: TextAlign
  // Default: TextAlign.start
  // Values: TextAlign.left, .right, .center, .justify, .start, .end
  textAlign: TextAlign.start,

  // 6. textDirection
  // Type: TextDirection?
  // Default: null
  // Values: TextDirection.ltr, TextDirection.rtl
  textDirection: null,

  // 7. textScaleFactor
  // Type: double?
  // Default: null (deprecated, use textScaler)
  textScaleFactor: null,

  // 8. textScaler
  // Type: TextScaler?
  // Default: null
  textScaler: null,

  // 9. maxLines
  // Type: int?
  // Default: null (unlimited)
  maxLines: null,

  // 10. minLines
  // Type: int?
  // Default: null
  minLines: null,

  // 11. expands
  // Type: bool
  // Default: false
  expands: false,

  // 12. readOnly
  // Type: bool
  // Default: false
  readOnly: false,

  // 13. showCursor
  // Type: bool?
  // Default: null (auto)
  showCursor: null,

  // 14. showSelectionHandles
  // Type: bool
  // Default: false
  showSelectionHandles: false,

  // 15. autofocus
  // Type: bool
  // Default: false
  autofocus: false,

  // 16. obscureText
  // Type: bool
  // Default: false
  obscureText: false,

  // 17. autocorrect
  // Type: bool
  // Default: true
  autocorrect: true,

  // 18. enableSuggestions
  // Type: bool
  // Default: true
  enableSuggestions: true,

  // 19. enableInteractiveSelection
  // Type: bool
  // Default: true
  enableInteractiveSelection: true,

  // 20. selectionColor
  // Type: Color?
  // Default: null
  selectionColor: null,

  // 21. selectionControls
  // Type: TextSelectionControls?
  // Default: null
  selectionControls: null,

  // 22. cursorWidth
  // Type: double
  // Default: 2.0
  cursorWidth: 2.0,

  // 23. cursorHeight
  // Type: double?
  // Default: null
  cursorHeight: null,

  // 24. cursorRadius
  // Type: Radius?
  // Default: null
  cursorRadius: null,

  // 25. cursorOpacityAnimates
  // Type: bool?
  // Default: null
  cursorOpacityAnimates: null,

  // 26. cursorOffset
  // Type: Offset?
  // Default: null
  cursorOffset: null,

  // 27. paintCursorAboveText
  // Type: bool
  // Default: false
  paintCursorAboveText: false,

  // 28. inputFormatters
  // Type: List<TextInputFormatter>?
  // Default: null
  inputFormatters: null,

  // 29. rendererIgnoresPointer
  // Type: bool
  // Default: false
  rendererIgnoresPointer: false,

  // 30. mouseCursor
  // Type: MouseCursor?
  // Default: null
  mouseCursor: null,

  // 31. scrollPhysics
  // Type: ScrollPhysics?
  // Default: null
  scrollPhysics: null,

  // 32. scrollController
  // Type: ScrollController?
  // Default: null
  scrollController: null,

  // 33. scrollPadding
  // Type: EdgeInsets
  // Default: EdgeInsets.all(20)
  scrollPadding: const EdgeInsets.all(20),

  // 34. keyboardAppearance
  // Type: Brightness?
  // Default: null
  keyboardAppearance: null,

  // 35. textCapitalization
  // Type: TextCapitalization
  // Default: TextCapitalization.none
  // Values: TextCapitalization.none, .characters, .words, .sentences
  textCapitalization: TextCapitalization.none,

  // 36. keyboardType
  // Type: TextInputType?
  // Default: null
  keyboardType: null,

  // 37. textInputAction
  // Type: TextInputAction?
  // Default: null
  textInputAction: null,

  // 38. onEditingComplete
  // Type: VoidCallback?
  // Default: null
  onEditingComplete: null,

  // 39. onSubmitted
  // Type: ValueChanged<String>?
  // Default: null
  onSubmitted: null,

  // 40. onSelectionChanged
  // Type: SelectionChangedCallback?
  // Default: null
  onSelectionChanged: null,

  // 41. onAppPrivateCommand
  // Type: AppPrivateCommandCallback?
  // Default: null
  onAppPrivateCommand: null,

  // 42. enableIMEPersonalizedLearning
  // Type: bool
  // Default: true
  enableIMEPersonalizedLearning: true,

  // 43. enableInteractiveSelection (already listed)

  // 44. restorationId
  // Type: String?
  // Default: null
  restorationId: null,

  // 45. clipBehavior
  // Type: Clip
  // Default: Clip.hardEdge
  // Values: Clip.none, .hardEdge, .antiAlias, .antiAliasWithSaveLayer
  clipBehavior: Clip.hardEdge,

  // 46. contextMenuBuilder
  // Type: EditableTextContextMenuBuilder?
  // Default: null
  contextMenuBuilder: null,

  // 47. magnifierConfiguration
  // Type: TextMagnifierConfiguration?
  // Default: null
  magnifierConfiguration: null,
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
  // Default: FontWeight.w400
  // Values: FontWeight.w100..w900, FontWeight.normal, FontWeight.bold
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
  // Values: TextDecoration.none, .underline, .overline, .lineThrough, .combine([...])
  decoration: TextDecoration.none,

  // 11. decorationColor
  // Type: Color?
  // Default: null
  decorationColor: null,

  // 12. decorationStyle
  // Type: TextDecorationStyle?
  // Default: TextDecorationStyle.solid
  // Values: TextDecorationStyle.solid, .double, .dotted, .dashed, .wavy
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


================================================================================
🇧🇩 5. EXTRA LEARNING (ADDITIONAL PRACTICE)
================================================================================

📌 A. Basic EditableText

EditableText(
  controller: TextEditingController(text: 'Hello'),
  focusNode: FocusNode(),
  style: const TextStyle(fontSize: 16, color: Colors.black),
  cursorColor: Colors.blue,
);

📌 B. Multi-line EditableText

EditableText(
  controller: TextEditingController(text: 'Multi line'),
  focusNode: FocusNode(),
  style: const TextStyle(fontSize: 16, color: Colors.black),
  cursorColor: Colors.blue,
  maxLines: null,
  minLines: 2,
);

📌 C. Read-only EditableText

EditableText(
  controller: TextEditingController(text: 'Read only'),
  focusNode: FocusNode(),
  style: const TextStyle(fontSize: 16, color: Colors.black),
  cursorColor: Colors.blue,
  readOnly: true,
);

📌 D. Password-like EditableText

EditableText(
  controller: TextEditingController(text: 'secret'),
  focusNode: FocusNode(),
  style: const TextStyle(fontSize: 16, color: Colors.black),
  cursorColor: Colors.blue,
  obscureText: true,
);

📌 E. Styled cursor

EditableText(
  controller: TextEditingController(text: 'Styled'),
  focusNode: FocusNode(),
  style: const TextStyle(fontSize: 16, color: Colors.black),
  cursorColor: Colors.deepPurple,
  cursorWidth: 3,
  cursorRadius: const Radius.circular(2),
);

📌 G. Important Related Widgets:
   - EditableText
   - TextEditingController
   - FocusNode
   - TextField
   - TextFormField
   - RichText
   - Text

📌 H. Practice Tasks:
   1. Create an EditableText with a controller and focus node.
   2. Test maxLines and minLines behavior.
   3. Make it read-only.
   4. Obscure text for password input.
   5. Customize cursor color, width and radius.
   6. Handle onSubmitted and onEditingComplete.

================================================================================

*/