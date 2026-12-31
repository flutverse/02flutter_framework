import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const TextFieldPracticeApp());

class TextFieldPracticeApp extends StatelessWidget {
  const TextFieldPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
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
  late final TextEditingController _controller;
  String _currentValue = '';

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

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
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.name,
              textInputAction: TextInputAction.done,
              textCapitalization: TextCapitalization.words,
              maxLength: 40,
              onChanged: (value) {
                setState(() => _currentValue = value);
              },
              onSubmitted: (value) {
                debugPrint('Submitted: $value');
              },
              inputFormatters: [
                LengthLimitingTextInputFormatter(40),
              ],
            ),
            const SizedBox(height: 16),
            Text('Current value: $_currentValue'),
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

1. TextField একটি StatefulWidget; এটি editable text input UI তৈরি করে।
2. TextEditingController current text read/write ও selection control করে।
3. initState() controller তৈরি করে এবং dispose() controller release করে।
4. InputDecoration label, hint, prefix icon ও border configure করে।
5. keyboardType ও textInputAction keyboard input/action configure করে।
6. textCapitalization.words প্রতিটি শব্দের প্রথম অক্ষর capitalize করতে keyboard-কে hint দেয়।
7. onChanged user edit-এর পরে নতুন text দেয়।
8. inputFormatters user input format/length constrain করে।
9. onSubmitted keyboard action submit হলে value দেয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – TEXTFIELD
================================================================================

📌 TextField কী?
   - Material Design text input widget।
   - User keyboard দিয়ে text enter/edit করতে পারে।
   - এটি StatefulWidget এবং নিচে EditableText ব্যবহার করে।

📌 Important components:
   - TextEditingController: text ও selection state।
   - FocusNode: keyboard focus।
   - InputDecoration: label, hint, icon, border, error/helper presentation।
   - TextInputType: keyboard layout hint।
   - TextInputAction: keyboard action button।
   - TextInputFormatter: input text transformation/validation।

📌 Important behavior:
   1. controller optional; null হলে TextField internal controller ব্যবহার করে।
   2. External controller তৈরি করলে dispose করতে হবে।
   3. onChanged user text change callback; programmatically controller.text set করলে এটি fire করে না।
   4. Programmatic text change observe করতে controller.addListener() ব্যবহার করো।
   5. maxLines default 1।
   6. obscureText true হলে password-like obscured text।
   7. readOnly true হলে text edit করা যায় না, তবে selection/copy হতে পারে।
   8. enabled false হলে interaction বন্ধ ও disabled appearance।
   9. TextField নিজে Form validation API দেয় না; TextFormField ব্যবহার করো।
   10. InputDecorationThemeData field-এর default decoration style দেয়।

📌 শেখার লক্ষ্য:
   - Controller ও callback দিয়ে input state manage করা।
   - Keyboard ও input formatter configure করা।
   - Single/multiline/password fields তৈরি করা।
   - Focus, selection ও lifecycle বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TEXTFIELD
================================================================================

📌 Constructor-এর গুরুত্বপূর্ণ parameters:

TextField({
  Key? key,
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
  bool autofocus = false,
  bool readOnly = false,
  bool obscureText = false,
  String obscuringCharacter = '•',
  bool autocorrect = true,
  bool enableSuggestions = true,
  int? maxLines = 1,
  int? minLines,
  bool expands = false,
  int? maxLength,
  ValueChanged<String>? onChanged,
  VoidCallback? onEditingComplete,
  ValueChanged<String>? onSubmitted,
  List<TextInputFormatter>? inputFormatters,
  bool? enabled,
  double cursorWidth = 2.0,
  double? cursorHeight,
  Radius? cursorRadius,
  Color? cursorColor,
  Brightness? keyboardAppearance,
  EdgeInsets scrollPadding = const EdgeInsets.all(20.0),
  bool? enableInteractiveSelection,
  GestureTapCallback? onTap,
  MouseCursor? mouseCursor,
  InputCounterWidgetBuilder? buildCounter,
  ScrollController? scrollController,
  ScrollPhysics? scrollPhysics,
  Iterable<String>? autofillHints,
  Clip clipBehavior = Clip.hardEdge,
  bool scribbleEnabled = true,
  bool enableIMEPersonalizedLearning = true,
  SpellCheckConfiguration? spellCheckConfiguration,
  TextMagnifierConfiguration? magnifierConfiguration,
  TapRegionCallback? onTapOutside,
})

📌 Note:
   - TextField-এর constructor Flutter SDK version অনুযায়ী নতুন parameters পেতে পারে।
   - এখানে core input/editing/keyboard/accessibility parameters তুলে ধরা হয়েছে।

1. controller → TextEditingController?
   - Text value ও selection manage করে।

2. focusNode → FocusNode?
   - Keyboard focus manage করে।

3. undoController → UndoHistoryController?
   - Undo/redo history manage করে।

4. decoration → InputDecoration
   - Label, hint, border, icon, helper/error presentation।

5. keyboardType → TextInputType?
   - Keyboard layout hint।

6. textInputAction → TextInputAction?
   - Keyboard action button।

7. textCapitalization → TextCapitalization
   - Auto capitalization behavior।

8. style → TextStyle?
   - Input text style।

9. textAlign → TextAlign
   - Text horizontal alignment।

10. readOnly → bool
    - Default false।
    - Text edit বন্ধ করে।

11. obscureText → bool
    - Default false।
    - Entered characters hide করে।

12. obscuringCharacter → String
    - Default '•'।
    - Obscured text-এর display character।

13. autocorrect → bool
    - Default true।
    - Keyboard autocorrection hint।

14. enableSuggestions → bool
    - Default true।
    - Keyboard suggestions enable করে।

15. maxLines/minLines/expands
    - TextField-এর vertical layout behavior।

16. maxLength → int?
    - Maximum input length এবং counter behavior।

17. onChanged → ValueChanged<String>?
    - User text change callback।

18. onEditingComplete → VoidCallback?
    - Editing action complete callback।

19. onSubmitted → ValueChanged<String>?
    - Submit action-এর text value callback।

20. inputFormatters → List<TextInputFormatter>?
    - Incoming user edits transform/filter করে।

21. enabled → bool?
    - Interaction enable/disable।

22. cursorWidth/cursorHeight/cursorRadius/cursorColor
    - Caret appearance।

23. keyboardAppearance → Brightness?
    - iOS-style keyboard appearance hint।

24. scrollPadding → EdgeInsets
    - Keyboard/scrolling-এর সময় field-এর চারপাশে scroll inset।

25. enableInteractiveSelection → bool?
    - Text selection/copy/cut/paste interaction enable করবে কি না।

26. onTap → GestureTapCallback?
    - Field tap callback।

27. mouseCursor → MouseCursor?
    - Mouse pointer cursor।

28. buildCounter → InputCounterWidgetBuilder?
    - Custom maxLength counter widget builder।

29. scrollController → ScrollController?
    - Multiline input scroll control।

30. scrollPhysics → ScrollPhysics?
    - Multiline input scroll behavior।

31. autofillHints → Iterable<String>?
    - Platform autofill service hints।

32. clipBehavior → Clip
    - Default Clip.hardEdge।

33. scribbleEnabled → bool
    - Default true; supported platform stylus handwriting support।

34. enableIMEPersonalizedLearning → bool
    - Default true; IME personalized learning allow করবে কি না।

35. spellCheckConfiguration → SpellCheckConfiguration?
    - Spell-check behavior।

36. magnifierConfiguration → TextMagnifierConfiguration?
    - Text selection magnifier behavior।

37. onTapOutside → TapRegionCallback?
    - Field-এর বাইরে tap হলে callback।

================================================================================
🇧🇩 4.1 TEXTFIELD – IMPORTANT PROPERTIES / INPUT CONFIGURATION
================================================================================

📌 Single-line:
   - maxLines: 1
   - minLines: null
   - expands: false

📌 Multiline:
   - maxLines: null অথবা নির্দিষ্ট line count।
   - minLines minimum visible line count।
   - expands true হলে parent constraints-এর available height fill করে; maxLines/minLines null হতে হয়।

📌 Password:
   - obscureText: true
   - obscuringCharacter: '•'
   - keyboardType: TextInputType.visiblePassword

📌 Numeric:
   - keyboardType: TextInputType.number
   - inputFormatters দিয়ে digits/decimal format enforce করো।

📌 Email:
   - keyboardType: TextInputType.emailAddress
   - autofillHints: [AutofillHints.email]

================================================================================
🇧🇩 4.2 TEXTEDITINGCONTROLLER – RELATED API
================================================================================

📌 Constructor:

TextEditingController({
  String? text,
})

1. text → String?
   - Initial text।

📌 Important properties:
   - text → String
   - selection → TextSelection
   - value → TextEditingValue
   - composing → TextRange

📌 Important methods:
   - clear() → void
   - clearComposing() → void
   - buildTextSpan(...) → TextSpan
   - addListener()/removeListener()
   - dispose() → void

📌 Controller dispose করা জরুরি; State.dispose() এ call করো।

================================================================================
🇧🇩 4.3 TEXTINPUTFORMATTER – RELATED API
================================================================================

1. TextInputFormatter
   - Incoming edit transform/filter করার abstract class।

2. LengthLimitingTextInputFormatter(maxLength)
   - Maximum length constrain করে।

3. FilteringTextInputFormatter.digitsOnly
   - শুধু digits allow করে।

4. FilteringTextInputFormatter.allow(RegExp(...))
   - Matching characters allow করে।

5. FilteringTextInputFormatter.deny(RegExp(...))
   - Matching characters deny করে।

📌 Input formatter user edit-এ apply হয়; programmatic controller.text assignment-এ validation
   automatically run হয় না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. EditableText
   - Low-level editable text input widget।

2. TextEditingController
   - Text/selection controller।

3. FocusNode
   - Focus management।

4. InputDecoration
   - Field decoration।

5. InputDecorationThemeData
   - App-wide decoration defaults।

6. TextInputType
   - Keyboard layout types।

7. TextInputAction
   - Keyboard action enum।

8. TextInputFormatter
   - Input transformation/filtering।

9. TextSelection
   - Text selection range।

10. TextFormField
    - Form validation integration।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Password field

TextField(
  obscureText: true,
  keyboardType: TextInputType.visiblePassword,
  decoration: const InputDecoration(
    labelText: 'Password',
    border: OutlineInputBorder(),
  ),
);

📌 B. Multiline field

TextField(
  minLines: 3,
  maxLines: 5,
  decoration: const InputDecoration(
    labelText: 'Description',
    border: OutlineInputBorder(),
  ),
);

📌 C. Digits only

TextField(
  keyboardType: TextInputType.number,
  inputFormatters: [
    FilteringTextInputFormatter.digitsOnly,
  ],
);

📌 D. Read-only field

TextField(
  readOnly: true,
  controller: TextEditingController(text: 'Read only value'),
);

📌 E. Programmatic text update

_controller.text = 'Updated value';
_controller.selection = TextSelection.collapsed(
  offset: _controller.text.length,
);

📌 F. Listen to controller

_controller.addListener(() {
  debugPrint(_controller.text);
});

📌 G. Outside tap
   - onTapOutside দিয়ে keyboard/focus dismissal behavior configure করো।

📌 H. TextField vs TextFormField
   - TextField: standalone input।
   - TextFormField: FormField validation/save/reset integration।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- TextField
- EditableText
- TextEditingController
- TextEditingValue
- TextSelection
- FocusNode
- InputDecoration
- InputDecorationThemeData
- TextInputType
- TextInputAction
- TextInputFormatter
- FilteringTextInputFormatter
- LengthLimitingTextInputFormatter
- TextFormField
- UndoHistoryController

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and type text.
2. Read text using TextEditingController.
3. Update text programmatically and move the cursor.
4. Create an email field with email keyboard.
5. Create a password field with obscureText.
6. Create a multiline description field.
7. Use digitsOnly and LengthLimitingTextInputFormatter.
8. Compare onChanged with controller.addListener().
9. Test readOnly, enabled and onTapOutside.
10. Build a responsive form using TextField and proper controller lifecycle.

================================================================================
*/
