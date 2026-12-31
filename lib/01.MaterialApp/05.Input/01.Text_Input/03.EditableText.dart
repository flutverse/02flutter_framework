import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const EditableTextPracticeApp());

class EditableTextPracticeApp extends StatelessWidget {
  const EditableTextPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: EditableTextPracticePage(),
    );
  }
}

class EditableTextPracticePage extends StatefulWidget {
  const EditableTextPracticePage({super.key});

  @override
  State<EditableTextPracticePage> createState() =>
      _EditableTextPracticePageState();
}

class _EditableTextPracticePageState extends State<EditableTextPracticePage> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  String _value = '';

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: 'Editable text value');
    _focusNode = FocusNode();
    _value = _controller.text;
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('EditableText Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.teal),
                borderRadius: BorderRadius.circular(8),
              ),
              child: EditableText(
                controller: _controller,
                focusNode: _focusNode,
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                ),
                cursorColor: Colors.teal,
                backgroundCursorColor: Colors.grey,
                selectionColor: Colors.teal.shade100,
                maxLines: 3,
                minLines: 1,
                textAlign: TextAlign.start,
                textDirection: TextDirection.ltr,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.done,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(100),
                ],
                onChanged: (value) {
                  setState(() => _value = value);
                },
                onSubmitted: (value) {
                  debugPrint('Submitted: $value');
                },
              ),
            ),
            const SizedBox(height: 16),
            Text('Current value: $_value'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => _focusNode.requestFocus(),
              child: const Text('Request focus'),
            ),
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

1. EditableText হলো low-level StatefulWidget; এটি TextField-এর underlying editing widget।
2. TextEditingController text value ও selection control করে।
3. FocusNode keyboard focus control করে।
4. style, cursorColor ও backgroundCursorColor required visual configuration।
5. EditableText নিজে InputDecoration/label/border provide করে না।
6. Container decoration এখানে manually draw করা হয়েছে।
7. inputFormatters incoming edits filter/transform করে।
8. Controller ও FocusNode State.dispose() এ dispose করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – EDITABLETEXT
================================================================================

📌 EditableText কী?
   - Flutter-এর low-level editable text input widget।
   - Keyboard input, text selection, cursor, composing region ও editing events handle করে।
   - TextField/TextFormField-এর ভিত্তি হিসেবে ব্যবহৃত হয়।

📌 EditableText বনাম TextField:
   - EditableText: low-level; decoration, padding, label/error presentation নিজে দিতে হয়।
   - TextField: Material wrapper; InputDecoration, theming ও common interaction defaults দেয়।
   - TextFormField: TextField-এর উপর FormField validation/save integration দেয়।

📌 Important:
   1. controller required।
   2. focusNode required।
   3. style required।
   4. cursorColor required।
   5. backgroundCursorColor required।
   6. EditableText নিজে decoration property দেয় না।
   7. TextEditingController ও FocusNode externally তৈরি করলে dispose করতে হবে।
   8. maxLines/minLines/expands multiline layout নির্ধারণ করে।
   9. inputFormatters user edits filter করে।
   10. selection/cursor appearance properties সরাসরি configure করা যায়।

📌 শেখার লক্ষ্য:
   - Low-level text editing architecture বোঝা।
   - Controller ও FocusNode manage করা।
   - Cursor/selection/input formatter configure করা।
   - EditableText ও TextField-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – EDITABLETEXT
================================================================================

📌 Constructor-এর গুরুত্বপূর্ণ parameters:

EditableText({
  Key? key,
  required TextEditingController controller,
  required FocusNode focusNode,
  bool readOnly = false,
  required TextStyle style,
  StrutStyle? strutStyle,
  TextAlign textAlign = TextAlign.start,
  TextDirection? textDirection,
  Locale? locale,
  TextScaler? textScaler,
  TextHeightBehavior? textHeightBehavior,
  TextWidthBasis textWidthBasis = TextWidthBasis.parent,
  bool autofocus = false,
  bool? showCursor,
  bool showSelectionHandles = false,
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
  ValueChanged<String>? onChanged,
  VoidCallback? onEditingComplete,
  ValueChanged<String>? onSubmitted,
  AppPrivateCommandCallback? onAppPrivateCommand,
  SelectionChangedCallback? onSelectionChanged,
  VoidCallback? onSelectionHandleTapped,
  Object groupId = EditableText,
  TapRegionCallback? onTapOutside,
  TapRegionUpCallback? onTapUpOutside,
  List<TextInputFormatter>? inputFormatters,
  MouseCursor? mouseCursor,
  bool rendererIgnoresPointer = false,
  required Color cursorColor,
  required Color backgroundCursorColor,
  double cursorWidth = 2.0,
  double? cursorHeight,
  Radius? cursorRadius,
  bool cursorOpacityAnimates = false,
  Offset? cursorOffset,
  bool paintCursorAboveText = false,
  Color? selectionColor,
  bool? enableInteractiveSelection,
  TextSelectionControls? selectionControls,
  GestureTapCallback? onTap,
  ScrollController? scrollController,
  ScrollPhysics? scrollPhysics,
  ScrollBehavior? scrollBehavior,
  Color? autocorrectionTextRectColor,
  EdgeInsets scrollPadding = const EdgeInsets.all(20.0),
  TextInputType? keyboardType,
  TextInputAction? textInputAction,
  TextCapitalization textCapitalization = TextCapitalization.none,
  Brightness? keyboardAppearance,
  Iterable<String>? autofillHints = const <String>[],
  AutofillClient? autofillClient,
  String? restorationId,
  Clip clipBehavior = Clip.hardEdge,
  @Deprecated('Use stylusHandwritingEnabled instead') bool scribbleEnabled = true,
  bool stylusHandwritingEnabled = EditableText.defaultStylusHandwritingEnabled,
  bool enableIMEPersonalizedLearning = true,
  ContentInsertionConfiguration? contentInsertionConfiguration,
  EditableTextContextMenuBuilder? contextMenuBuilder,
  TextMagnifierConfiguration magnifierConfiguration = TextMagnifierConfiguration.disabled,
  UndoHistoryController? undoController,
  SpellCheckConfiguration? spellCheckConfiguration,
  List<Locale>? hintLocales,
  bool? enableInlinePrediction,
})

📌 Note:
   - EditableText constructor-এ আরও advanced rendering, pointer, selection ও platform parameters থাকতে পারে।
   - এখানে core text editing API-গুলো focus করা হয়েছে।

1. controller → TextEditingController
   - Required; text ও selection state manage করে।

2. focusNode → FocusNode
   - Required; keyboard focus manage করে।

3. style → TextStyle
   - Required; input text appearance।

4. cursorColor → Color
   - Required; insertion cursor color।

5. backgroundCursorColor → Color
   - Required; background cursor color।

6. readOnly → bool
   - Default false; editing বন্ধ করে।

7. textAlign → TextAlign
   - Default TextAlign.start।

8. textDirection → TextDirection?
   - Text writing direction।

9. autofocus → bool
   - Default false।

10. showCursor → bool?
    - Cursor visibility override; null হলে automatic behavior।

11. obscureText → bool
    - Default false; password-like text obscuring।

12. obscuringCharacter → String
    - Default '•'।

13. autocorrect → bool?
    - Null হলে autofill hints অনুযায়ী platform-appropriate autocorrect behavior infer করে।

14. enableSuggestions → bool
    - Default true।

15. maxLines/minLines/expands
    - Text layout height behavior।

16. maxLength → int?
    - Maximum input length।

17. onChanged → ValueChanged<String>?
    - User edit callback।

18. onEditingComplete → VoidCallback?
    - Editing completion callback।

19. onSubmitted → ValueChanged<String>?
    - Keyboard submit callback।

20. inputFormatters → List<TextInputFormatter>?
    - Incoming user edits filter/transform করে।

21. cursorWidth/cursorHeight/cursorRadius
    - Cursor geometry।

22. selectionColor → Color?
    - Selected text highlight color।

23. enableInteractiveSelection → bool?
    - Copy/cut/paste/select interaction enable করে।

24. selectionControls → TextSelectionControls?
    - Selection toolbar/handles implementation।

25. onSelectionChanged → SelectionChangedCallback?
    - Selection/caret change callback।

26. onSelectionHandleTapped → VoidCallback?
    - Selection handle tap callback।

27. onTapOutside/onTapUpOutside
    - Focused field-এর বাইরে pointer down/up callback।

28. cursorOpacityAnimates → bool
    - Cursor blink opacity animate হবে কি না; default false।

29. stylusHandwritingEnabled → bool
    - Stylus handwriting support enable করে।

25. keyboardType/textInputAction
    - Keyboard layout/action।

26. textCapitalization → TextCapitalization
    - Default none।

27. scrollController/scrollPhysics/scrollPadding
    - Multiline text scroll behavior।

28. contextMenuBuilder → EditableTextContextMenuBuilder?
    - Custom selection context menu।

29. magnifierConfiguration → TextMagnifierConfiguration?
    - Text magnifier behavior।

30. undoController → UndoHistoryController?
    - Undo/redo history control।

31. spellCheckConfiguration → SpellCheckConfiguration?
    - Spell-check behavior।

================================================================================
🇧🇩 4.1 EDITABLETEXT – IMPORTANT PROPERTIES
================================================================================

1. controller
   - Current text/selection source।

2. focusNode
   - Focus state।

3. style
   - Text appearance।

4. cursorColor/backgroundCursorColor
   - Cursor colors।

5. maxLines/minLines/expands
   - Vertical sizing behavior।

6. obscureText/obscuringCharacter
   - Password-like display।

7. selectionColor
   - Selection highlight।

8. readOnly
   - Editing enable/disable।

9. showCursor
   - Cursor visibility override।

================================================================================
🇧🇩 4.2 TEXTEDITINGCONTROLLER AND FOCUSNODE – LIFECYCLE
================================================================================

📌 TextEditingController:
   - text → String
   - value → TextEditingValue
   - selection → TextSelection
   - clear() → void
   - clearComposing() → void
   - addListener()/removeListener()
   - dispose() → void

📌 FocusNode:
   - hasFocus → bool
   - requestFocus() → void
   - unfocus() → void
   - addListener()/removeListener()
   - dispose() → void

📌 External controller/focus node owner-এর State.dispose() এ dispose করতে হবে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. TextField
   - Material high-level wrapper around EditableText।

2. TextFormField
   - Form validation/save integration।

3. TextEditingController
   - Text/selection controller।

4. TextEditingValue
   - Text, selection ও composing range value।

5. FocusNode
   - Keyboard focus management।

6. TextSelection
   - Selection range।

7. TextInputFormatter
   - Incoming text editing transformation।

8. InputDecoration
   - TextField decoration; EditableText নিজে এটি নেয় না।

9. UndoHistoryController
   - Undo/redo history।

10. SpellCheckConfiguration
    - Spell-check settings।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Read-only input

EditableText(
  controller: controller,
  focusNode: focusNode,
  style: const TextStyle(color: Colors.black),
  cursorColor: Colors.teal,
  backgroundCursorColor: Colors.grey,
  readOnly: true,
);

📌 B. Password-like input

EditableText(
  controller: controller,
  focusNode: focusNode,
  style: const TextStyle(color: Colors.black),
  cursorColor: Colors.teal,
  backgroundCursorColor: Colors.grey,
  obscureText: true,
);

📌 C. Multiline input

EditableText(
  controller: controller,
  focusNode: focusNode,
  style: const TextStyle(color: Colors.black),
  cursorColor: Colors.teal,
  backgroundCursorColor: Colors.grey,
  minLines: 2,
  maxLines: 5,
);

📌 D. Selection color

EditableText(
  controller: controller,
  focusNode: focusNode,
  style: const TextStyle(color: Colors.black),
  cursorColor: Colors.teal,
  backgroundCursorColor: Colors.grey,
  selectionColor: Colors.teal.shade100,
);

📌 E. Compare with TextField
   - EditableText-এর চারপাশে decoration/layout manually তৈরি করো।
   - একই input TextField দিয়ে তৈরি করে API responsibility compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- EditableText
- TextEditingController
- TextEditingValue
- FocusNode
- TextSelection
- TextInputFormatter
- TextInputType
- TextInputAction
- TextField
- TextFormField
- UndoHistoryController
- SpellCheckConfiguration
- TextMagnifierConfiguration

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and edit the text.
2. Change cursor color/width/radius.
3. Make the input read-only.
4. Enable obscureText.
5. Change maxLines/minLines.
6. Apply LengthLimitingTextInputFormatter.
7. Configure selectionColor.
8. Use TextEditingController to update text programmatically.
9. Request/unfocus using FocusNode.
10. Rebuild the same input with TextField and compare the abstraction level.

================================================================================
*/
