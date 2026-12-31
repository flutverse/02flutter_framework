import 'package:material_ui/material_ui.dart';

void main() => runApp(const TextFieldPracticeApp());

class TextFieldPracticeApp extends StatelessWidget {
  const TextFieldPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: TextFieldPracticePage(),
    );
  }
}

class TextFieldPracticePage extends StatefulWidget {
  const TextFieldPracticePage({super.key});

  @override
  State<TextFieldPracticePage> createState() => _TextFieldPracticePageState();
}

class _TextFieldPracticePageState extends State<TextFieldPracticePage> {
  late final TextEditingController _controller = TextEditingController();

  String _changedValue = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TextField Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Name',
                hintText: 'আপনার নাম লিখুন',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              keyboardType: TextInputType.name,
              textInputAction: TextInputAction.done,
              textCapitalization: TextCapitalization.words,
              maxLength: 40,
              enabled: true,
              onChanged: (value) {
                setState(() => _changedValue = value);
              },
              onSubmitted: (value) {
                FocusScope.of(context).unfocus();
              },
            ),
            const SizedBox(height: 12),
            Text('Current value: $_changedValue'),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. TextField একটি StatefulWidget; user text input ও editing state manage করে।
2. TextEditingController text value read/write ও selection control করে।
3. InputDecoration label, hint, border ও prefix icon configure করে।
4. keyboardType virtual keyboard layout suggest করে।
5. textInputAction keyboard action button নির্ধারণ করে।
6. textCapitalization words অনুযায়ী capitalization suggest করে।
7. maxLength input character count limit করে এবং counter দেখায়।
8. onChanged text change হলে নতুন value দেয়।
9. onSubmitted keyboard action submit হলে callback দেয়।
10. Controller State.dispose()-এ dispose করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – TEXTFIELD
================================================================================

📌 TextField কী?
   - Material Design text input widget।
   - Hardware/onscreen keyboard দিয়ে user text input নেয়।
   - এটি StatefulWidget।
   - Underlying EditableText ও InputDecorator-এর মাধ্যমে editing/decoration render করে।

📌 Important behavior:
   1. Default maxLines = 1; তাই default single-line।
   2. maxLines null হলে unlimited lines হতে পারে।
   3. maxLines অবশ্যই null বা positive integer হতে হবে।
   4. obscureText true হলে maxLines অবশ্যই 1।
   5. expands true হলে minLines ও maxLines null হতে হবে।
   6. decoration default InputDecoration(); null দিলে decoration ও extra padding remove হয়।
   7. Decoration ব্যবহার করলে Material ancestor প্রয়োজন।
   8. TextField-এর নিজস্ব validator নেই; form validation-এর জন্য TextFormField ব্যবহার করো।
   9. controller দিলে text programmatically read/write করা যায়।
   10. Controller ও FocusNode নিজে তৈরি করলে owning State-এ dispose করো।

📌 শেখার লক্ষ্য:
   - TextField-এর purpose ও constructor বোঝা।
   - TextEditingController ও FocusNode lifecycle বোঝা।
   - InputDecoration configure করা।
   - Keyboard/input formatting/callbacks ব্যবহার করা।
   - TextField ও TextFormField-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TEXTFIELD
================================================================================

📌 Common constructor signature (frequently used parameters):

TextField({
  Key? key,
  Object groupId = EditableText,
  TextEditingController? controller,
  FocusNode? focusNode,
  UndoHistoryController? undoController,
  InputDecoration? decoration = const InputDecoration(),
  TextInputType? keyboardType,
  TextInputAction? textInputAction,
  TextCapitalization textCapitalization = TextCapitalization.none,
  TextStyle? style,
  StrutStyle? strutStyle,
  TextAlign textAlign = TextAlign.start,
  TextAlignVertical? textAlignVertical,
  TextDirection? textDirection,
  bool readOnly = false,
  bool? showCursor,
  bool autofocus = false,
  MaterialStatesController? statesController,
  String obscuringCharacter = '•',
  bool obscureText = false,
  bool? autocorrect,
  SmartDashesType? smartDashesType,
  SmartQuotesType? smartQuotesType,
  bool enableSuggestions = true,
  int? maxLines = 1,
  int? minLines,
  bool expands = false,
  int? maxLength,
  MaxLengthEnforcement? maxLengthEnforcement,
  ValueChanged<String>? onChanged,
  VoidCallback? onEditingComplete,
  ValueChanged<String>? onSubmitted,
  AppPrivateCommandCallback? onAppPrivateCommand,
  List<TextInputFormatter>? inputFormatters,
  bool? enabled,
  bool? ignorePointers,
  double cursorWidth = 2.0,
  double? cursorHeight,
  Radius? cursorRadius,
  bool? cursorOpacityAnimates,
  Color? cursorColor,
  Color? cursorErrorColor,
  Brightness? keyboardAppearance,
  EdgeInsets scrollPadding = const EdgeInsets.all(20),
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  BoxHeightStyle? selectionHeightStyle,
  BoxWidthStyle? selectionWidthStyle,
  bool? enableInteractiveSelection,
  bool? selectAllOnFocus,
  TextSelectionControls? selectionControls,
  GestureTapCallback? onTap,
  bool onTapAlwaysCalled = false,
  TapRegionCallback? onTapOutside,
  TapRegionUpCallback? onTapUpOutside,
  MouseCursor? mouseCursor,
  InputCounterWidgetBuilder? buildCounter,
  ScrollController? scrollController,
  ScrollPhysics? scrollPhysics,
  Iterable<String>? autofillHints = const <String>[],
  ContentInsertionConfiguration? contentInsertionConfiguration,
  Clip clipBehavior = Clip.hardEdge,
  String? restorationId,
  bool stylusHandwritingEnabled = EditableText.defaultStylusHandwritingEnabled,
  bool enableIMEPersonalizedLearning = true,
  bool? enableInlinePrediction,
  EditableTextContextMenuBuilder? contextMenuBuilder,
  bool canRequestFocus = true,
  SpellCheckConfiguration? spellCheckConfiguration,
  TextMagnifierConfiguration? magnifierConfiguration,
  List<Locale>? hintLocales,
})

📌 Note:
   - TextField-এর আরও parameters আছে; এখানে frequently used/current parameters দেখানো হয়েছে।
   - toolbarOptions deprecated; contextMenuBuilder ব্যবহার করো।
   - scribbleEnabled deprecated; stylusHandwritingEnabled ব্যবহার করো।
   - SDK version অনুযায়ী constructor signature update হতে পারে।

📌 Important parameter groups:

1. controller → TextEditingController?
   - Text value, selection ও composing range control করে।

2. focusNode → FocusNode?
   - Keyboard focus manage করে।

3. undoController → UndoHistoryController?
   - Undo/redo history control করে।

4. decoration → InputDecoration?
   - Label, hint, icon, border, error/helper/counter configure করে।

5. keyboardType → TextInputType?
   - Virtual keyboard type suggest করে।

6. textInputAction → TextInputAction?
   - Keyboard action button configure করে।

7. textCapitalization → TextCapitalization
   - none/characters/words/sentences।

8. style → TextStyle?
   - Editable text style।

9. textAlign → TextAlign
   - Horizontal text alignment।

10. readOnly → bool
    - Text edit করা যাবে কি না।

11. obscureText → bool
    - Password-like character masking।

12. maxLines/minLines/expands
    - Input height/line behavior।

13. maxLength → int?
    - Input character limit।

14. enabled → bool?
    - Field enabled/disabled।

15. onChanged → ValueChanged<String>?
    - Text change callback।

16. onEditingComplete → VoidCallback?
    - Editing completion callback।

17. onSubmitted → ValueChanged<String>?
    - Keyboard action submit callback।

18. inputFormatters → List<TextInputFormatter>?
    - Incoming text format/validate করে।

================================================================================
🇧🇩 4.1 TEXTFIELD – IMPORTANT PROPERTIES
================================================================================

📌 Editing:
1. controller → TextEditingController?
2. focusNode → FocusNode?
3. undoController → UndoHistoryController?
4. statesController → MaterialStatesController?
5. readOnly → bool
6. obscureText → bool
7. obscuringCharacter → String
8. autocorrect → bool?
9. smartDashesType → SmartDashesType
10. smartQuotesType → SmartQuotesType
11. showCursor → bool?
12. enabled → bool?
13. ignorePointers → bool?

📌 Layout/text:
10. decoration → InputDecoration?
11. style → TextStyle?
12. strutStyle → StrutStyle?
13. textAlign → TextAlign
14. textAlignVertical → TextAlignVertical?
15. textDirection → TextDirection?
16. maxLines → int?
17. minLines → int?
18. expands → bool
19. maxLength → int?

📌 Keyboard:
20. keyboardType → TextInputType?
21. textInputAction → TextInputAction?
22. textCapitalization → TextCapitalization
23. keyboardAppearance → Brightness?
24. autocorrect → bool?
25. enableSuggestions → bool
26. smartDashesType → SmartDashesType?
27. smartQuotesType → SmartQuotesType?

📌 Cursor/selection:
28. cursorWidth → double
29. cursorHeight → double?
30. cursorRadius → Radius?
31. cursorOpacityAnimates → bool?
32. cursorColor → Color?
33. cursorErrorColor → Color?
34. selectionHeightStyle → BoxHeightStyle?
35. selectionWidthStyle → BoxWidthStyle?
36. enableInteractiveSelection → bool?
37. selectAllOnFocus → bool?
38. selectionControls → TextSelectionControls?

📌 Scroll/interaction:
38. scrollPadding → EdgeInsets
39. scrollController → ScrollController?
40. scrollPhysics → ScrollPhysics?
41. onTap → GestureTapCallback?
42. onTapOutside → TapRegionCallback?
43. onTapUpOutside → TapRegionUpCallback?
44. mouseCursor → MouseCursor?

📌 Accessibility/system:
45. autofillHints → Iterable<String>?
46. restorationId → String?
47. contentInsertionConfiguration → ContentInsertionConfiguration?
48. contextMenuBuilder → EditableTextContextMenuBuilder?
49. spellCheckConfiguration → SpellCheckConfiguration?
50. magnifierConfiguration → TextMagnifierConfiguration?
51. stylusHandwritingEnabled → bool
52. enableIMEPersonalizedLearning → bool
53. canRequestFocus → bool
54. hintLocales → List<Locale>?

================================================================================
🇧🇩 4.2 TEXTFIELD – IMPORTANT CALLBACKS
================================================================================

1. onChanged(String value)
   - User text পরিবর্তন করলে call হয়।

2. onEditingComplete()
   - User editing complete করলে call হয়।
   - Default behavior text input action অনুযায়ী।

3. onSubmitted(String value)
   - Keyboard action button press করলে call হয়।

4. onTap()
   - First tap callback।

5. onTapAlwaysCalled
   - true হলে every tap-এর জন্য onTap call হয়।

6. onTapOutside(PointerDownEvent event)
   - Focused field-এর বাইরে pointer down হলে call হয়।

7. onTapUpOutside(PointerUpEvent event)
   - Focused field-এর বাইরে pointer up হলে call হয়।

8. buildCounter(...)
   - Custom character counter widget তৈরি করে।

================================================================================
🇧🇩 4.3 IMPORTANT RELATED CONTROLLERS AND ENUMS
================================================================================

1. TextEditingController
   - text → String
   - selection → TextSelection
   - clear()
   - clearComposing()
   - value → TextEditingValue
   - dispose()

2. FocusNode
   - requestFocus()
   - unfocus()
   - hasFocus
   - dispose()

3. UndoHistoryController
   - Undo/redo state manage করে।

4. TextInputType
   - text, multiline, number, phone, datetime, emailAddress, url, visiblePassword, name,
     streetAddress, webSearch, oneTimeCode।

5. TextInputAction
   - done, go, search, send, next, previous, continueAction, join, route, emergencyCall,
     newline, unspecified।

6. TextCapitalization
   - none, words, sentences, characters।

7. MaxLengthEnforcement
   - enforce, truncateAfterComposition, none।

8. TextInputFormatter
   - Input value formatting/validation।

9. FilteringTextInputFormatter
   - allow()/deny() দিয়ে pattern filter করে।

10. LengthLimitingTextInputFormatter
    - Maximum length limit করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. InputDecoration
   - TextField-এর label/hint/border/error/helper/counter decoration।

2. InputDecorationThemeData
   - App-wide input decoration theme।

3. TextEditingController
   - Editable text value control করে।

4. FocusNode
   - Keyboard focus control করে।

5. EditableText
   - Lower-level editable text widget।

6. TextFormField
   - FormField wrapper; validator/save/reset support করে।

7. TextInputFormatter
   - Input formatting।

8. TextSelection
   - Text selection range।

9. TextEditingValue
   - Text, selection ও composing state।

10. UndoHistoryController
    - Undo/redo history।

11. TextFieldTapRegion
    - Field-এর বাইরে related controls tap group করতে সাহায্য করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Controller-based input

final controller = TextEditingController();

TextField(controller: controller);

// Read:
final value = controller.text;

// Update:
controller.text = 'Updated value';

// Clear:
controller.clear();

// Dispose in State.dispose():
controller.dispose();

📌 B. Input formatter

TextField(
  keyboardType: TextInputType.number,
  inputFormatters: [
    FilteringTextInputFormatter.digitsOnly,
    LengthLimitingTextInputFormatter(10),
  ],
);

📌 C. Password input

TextField(
  obscureText: true,
  obscuringCharacter: '•',
  decoration: const InputDecoration(
    labelText: 'Password',
    border: OutlineInputBorder(),
  ),
);

📌 D. Multiline input

TextField(
  minLines: 3,
  maxLines: 6,
  keyboardType: TextInputType.multiline,
);

📌 E. Read-only field

TextField(
  readOnly: true,
  controller: controller,
  onTap: () {
    // Open picker/dialog.
  },
);

📌 F. TextField vs TextFormField
   - TextField: direct input control; no built-in validator/save/reset.
   - TextFormField: FormField integration with validator/onSaved/reset.

📌 G. Lifecycle
   - State-এ তৈরি controller/focusNode dispose করো।
   - Build method-এর ভিতরে controller create করো না।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- TextField
- EditableText
- TextFormField
- InputDecoration
- InputDecorationThemeData
- TextEditingController
- TextEditingValue
- TextSelection
- FocusNode
- UndoHistoryController
- TextInputFormatter
- FilteringTextInputFormatter
- LengthLimitingTextInputFormatter
- TextFieldTapRegion

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and enter your name.
2. Use TextEditingController to read and clear the input.
3. Change keyboardType and textInputAction.
4. Add inputFormatters to allow digits only.
5. Build a password field with visibility toggle.
6. Build a multiline TextField.
7. Add maxLength and custom counter.
8. Add FocusNode and request/unfocus programmatically.
9. Use onChanged, onEditingComplete and onSubmitted.
10. Convert the example into TextFormField with validation.

================================================================================
*/
