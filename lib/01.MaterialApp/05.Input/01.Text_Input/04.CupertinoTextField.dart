import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const CupertinoTextFieldPracticeApp());

class CupertinoTextFieldPracticeApp extends StatelessWidget {
  const CupertinoTextFieldPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      home: CupertinoTextFieldPracticePage(),
    );
  }
}

class CupertinoTextFieldPracticePage extends StatefulWidget {
  const CupertinoTextFieldPracticePage({super.key});

  @override
  State<CupertinoTextFieldPracticePage> createState() =>
      _CupertinoTextFieldPracticePageState();
}

class _CupertinoTextFieldPracticePageState
    extends State<CupertinoTextFieldPracticePage> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  String _value = '';

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('CupertinoTextField Practice'),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CupertinoTextField(
                controller: _controller,
                focusNode: _focusNode,
                placeholder: 'আপনার নাম লিখুন',
                padding: const EdgeInsets.all(14),
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.done,
                clearButtonMode: OverlayVisibilityMode.editing,
                prefix: const Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: Icon(CupertinoIcons.person),
                ),
                onChanged: (value) {
                  setState(() => _value = value);
                },
                onSubmitted: (value) {
                  debugPrint('Submitted: $value');
                },
                inputFormatters: [
                  LengthLimitingTextInputFormatter(40),
                ],
              ),
              const SizedBox(height: 16),
              Text('Current value: $_value'),
            ],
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

1. CupertinoTextField হলো iOS-style StatefulWidget text input।
2. TextEditingController text value ও selection manage করে।
3. FocusNode keyboard focus manage করে।
4. placeholder খালি field-এ hint text দেখায়।
5. padding field-এর internal spacing নির্ধারণ করে।
6. clearButtonMode: editing হলে text edit করার সময় clear button দেখায়।
7. prefix leading icon/widget দেখায়।
8. onChanged ও onSubmitted input callbacks।
9. controller ও focusNode dispose করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – CUPERTINOTEXTFIELD
================================================================================

📌 CupertinoTextField কী?
   - iOS/macOS-inspired Cupertino design-এর editable text input widget।
   - এটি StatefulWidget।
   - TextEditingController, FocusNode, keyboard configuration ও input callbacks support করে।

📌 CupertinoTextField বনাম TextField:
   - CupertinoTextField: Cupertino appearance ও BoxDecoration-based decoration।
   - TextField: Material appearance ও InputDecoration-based decoration।
   - দুটোই low-level EditableText-এর উপর higher-level wrapper।

📌 Important:
   1. controller/focusNode optional; externally create করলে dispose করো।
   2. decoration type BoxDecoration?, InputDecoration নয়।
   3. placeholder খালি field-এর hint text।
   4. prefix/suffix widget field-এর leading/trailing content।
   5. prefixMode/suffixMode visibility behavior নির্ধারণ করে।
   6. clearButtonMode clear icon কখন দেখাবে তা নির্ধারণ করে।
   7. maxLines default 1।
   8. obscureText password-like input তৈরি করে।
   9. onChanged user text change callback।
   10. Form validation দরকার হলে CupertinoTextFormFieldRow consider করো।

📌 শেখার লক্ষ্য:
   - Cupertino input appearance configure করা।
   - Clear button/prefix/suffix behavior বোঝা।
   - Controller ও FocusNode lifecycle manage করা।
   - CupertinoTextField ও Material TextField তুলনা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CUPERTINOTEXTFIELD
================================================================================

📌 Constructor-এর গুরুত্বপূর্ণ parameters:

CupertinoTextField({
  Key? key,
  TextEditingController? controller,
  FocusNode? focusNode,
  BoxDecoration? decoration,
  EdgeInsetsGeometry padding = const EdgeInsets.all(6.0),
  String? placeholder,
  TextStyle? placeholderStyle,
  Widget? prefix,
  OverlayVisibilityMode prefixMode = OverlayVisibilityMode.always,
  Widget? suffix,
  OverlayVisibilityMode suffixMode = OverlayVisibilityMode.always,
  OverlayVisibilityMode clearButtonMode = OverlayVisibilityMode.never,
  TextInputType keyboardType = TextInputType.text,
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
  String obscuringCharacter = '•',
  bool obscureText = false,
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
  bool enabled = true,
  double cursorWidth = 2.0,
  double? cursorHeight,
  Radius cursorRadius = const Radius.circular(2.0),
  Color? cursorColor,
  Brightness? keyboardAppearance,
  EdgeInsets scrollPadding = const EdgeInsets.all(20.0),
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  bool enableInteractiveSelection = true,
  TextSelectionControls? selectionControls,
  GestureTapCallback? onTap,
  ScrollController? scrollController,
  ScrollPhysics? scrollPhysics,
  Iterable<String>? autofillHints,
  String? restorationId,
})

📌 Note:
   - CupertinoTextField-এর আরও advanced input/selection/platform parameters থাকতে পারে।
   - এখানে common API ও Cupertino-specific decoration controls তুলে ধরা হয়েছে।

1. controller → TextEditingController?
   - Text/selection state control করে।

2. focusNode → FocusNode?
   - Keyboard focus manage করে।

3. decoration → BoxDecoration?
   - Field background/border decoration।

4. padding → EdgeInsetsGeometry
   - Default EdgeInsets.all(6.0)।
   - Inner content padding।

5. placeholder → String?
   - Empty field-এর hint text।

6. placeholderStyle → TextStyle?
   - Placeholder typography।

7. prefix → Widget?
   - Leading widget।

8. prefixMode → OverlayVisibilityMode
   - Prefix visibility behavior।

9. suffix → Widget?
   - Trailing widget।

10. suffixMode → OverlayVisibilityMode
    - Suffix visibility behavior।

11. clearButtonMode → OverlayVisibilityMode
    - Clear button visibility behavior।

12. keyboardType → TextInputType
    - Default TextInputType.text।

13. textInputAction → TextInputAction?
    - Keyboard action button।

14. textCapitalization → TextCapitalization
    - Default none।

15. style → TextStyle?
    - Input text style।

16. textAlign → TextAlign
    - Default start।

17. readOnly → bool
    - Default false।

18. showCursor → bool?
    - Cursor visibility override।

19. autofocus → bool
    - Default false।

20. obscureText → bool
    - Default false।

21. obscuringCharacter → String
    - Default '•'।

22. autocorrect/enableSuggestions → bool
    - Keyboard correction/suggestion hints।

23. maxLines/minLines/expands
    - Single/multiline layout।

24. maxLength → int?
    - Maximum input length।

25. onChanged/onEditingComplete/onSubmitted
    - Input lifecycle callbacks।

26. inputFormatters → List<TextInputFormatter>?
    - Incoming edits filter/transform করে।

27. enabled → bool
    - Default true।

28. cursorWidth/cursorHeight/cursorRadius/cursorColor
    - Caret appearance।

29. keyboardAppearance → Brightness?
    - Keyboard appearance hint।

30. scrollPadding → EdgeInsets
    - Default EdgeInsets.all(20.0)।

31. enableInteractiveSelection → bool
    - Default true।

32. scrollController/scrollPhysics
    - Multiline input scrolling।

33. autofillHints → Iterable<String>?
    - Platform autofill hints।

34. restorationId → String?
    - Restoration identifier।

================================================================================
🇧🇩 4.1 OVERLAYVISIBILITYMODE – ENUM VALUES
================================================================================

1. OverlayVisibilityMode.never
   - কখনো visible নয়।

2. OverlayVisibilityMode.editing
   - Field editing/focused state-এ visible।

3. OverlayVisibilityMode.notEditing
   - Editing না হলে visible।

4. OverlayVisibilityMode.always
   - সবসময় visible।

📌 clearButtonMode, prefixMode ও suffixMode এই enum ব্যবহার করে।

================================================================================
🇧🇩 4.2 CUPERTINOTEXTFIELD – IMPORTANT RELATED METHODS
================================================================================

1. controller.clear() → void
   - Input text clear করে।

2. focusNode.requestFocus() → void
   - Keyboard focus request করে।

3. focusNode.unfocus() → void
   - Focus remove করে।

4. controller.addListener()/removeListener()
   - Programmatic text/selection changes observe করে।

📌 TextEditingController ও FocusNode-এর lifecycle caller manage করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CupertinoTextFormFieldRow
   - Form integration-সহ Cupertino text field row।

2. TextField
   - Material text input।

3. TextFormField
   - Material form input।

4. EditableText
   - Low-level editable text widget।

5. TextEditingController
   - Text/selection controller।

6. FocusNode
   - Keyboard focus management।

7. OverlayVisibilityMode
   - Prefix/suffix/clear button visibility enum।

8. CupertinoPageScaffold
   - Cupertino page scaffold।

9. CupertinoTextField
   - Cupertino input widget।

10. TextInputFormatter
    - Input formatting/filtering।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Clear button

CupertinoTextField(
  placeholder: 'Search',
  clearButtonMode: OverlayVisibilityMode.editing,
);

📌 B. Password field

CupertinoTextField(
  placeholder: 'Password',
  obscureText: true,
  keyboardType: TextInputType.visiblePassword,
);

📌 C. Prefix and suffix

CupertinoTextField(
  placeholder: 'Search',
  prefix: const Icon(CupertinoIcons.search),
  suffix: const Icon(CupertinoIcons.mic),
);

📌 D. Multiline

CupertinoTextField(
  placeholder: 'Description',
  minLines: 3,
  maxLines: 5,
);

📌 E. Custom decoration

CupertinoTextField(
  decoration: BoxDecoration(
    color: CupertinoColors.systemGrey6,
    borderRadius: BorderRadius.circular(12),
  ),
  placeholder: 'Enter text',
);

📌 F. Form integration
   - CupertinoTextFormFieldRow ব্যবহার করে validator/onSaved integration পরীক্ষা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CupertinoTextField
- CupertinoTextFormFieldRow
- OverlayVisibilityMode
- TextEditingController
- FocusNode
- TextInputFormatter
- TextInputType
- TextInputAction
- CupertinoPageScaffold
- CupertinoApp
- EditableText

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and enter text.
2. Test all clearButtonMode values.
3. Add prefix and suffix widgets.
4. Change prefixMode and suffixMode.
5. Create a password field.
6. Create a multiline description field.
7. Add inputFormatters and maxLength.
8. Use TextEditingController to update text.
9. Compare CupertinoTextField with TextField.
10. Build a Cupertino search field with clear button and focus handling.

================================================================================
*/
