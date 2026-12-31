import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

void main() => runApp(const CupertinoTextFieldPracticeApp());

class CupertinoTextFieldPracticeApp extends StatelessWidget {
  const CupertinoTextFieldPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      theme: const CupertinoThemeData(primaryColor: CupertinoColors.systemTeal),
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
  late final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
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
            children: [
              CupertinoTextField(
                controller: _controller,
                placeholder: 'iOS style input',
                padding: const EdgeInsets.all(16),
                prefix: const Padding(
                  padding: EdgeInsets.only(left: 8),
                  child: Icon(CupertinoIcons.person),
                ),
                clearButtonMode: OverlayVisibilityMode.editing,
                keyboardType: TextInputType.name,
                textInputAction: TextInputAction.done,
                textCapitalization: TextCapitalization.words,
                maxLength: 40,
                onSubmitted: (value) {
                  FocusScope.of(context).unfocus();
                },
              ),
              const SizedBox(height: 16),
              CupertinoButton.filled(
                onPressed: _controller.clear,
                child: const Text('Clear'),
              ),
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

1. CupertinoApp iOS-style application theme ও navigation environment দেয়।
2. CupertinoPageScaffold page structure ও navigation bar provide করে।
3. CupertinoTextField native iOS-style text input দেখায়।
4. TextEditingController input text read/write করে।
5. placeholder খালি field-এ hint text দেখায়।
6. prefix leading icon দেখায়।
7. clearButtonMode editing অবস্থায় clear button দেখায়।
8. keyboardType/textInputAction virtual keyboard configure করে।
9. Controller State.dispose()-এ dispose করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – CUPERTINOTEXTFIELD
================================================================================

📌 CupertinoTextField কী?
   - Cupertino design language-এর editable text input widget।
   - এটি StatefulWidget।
   - EditableText-এর উপর Cupertino decoration, clear button ও iOS-style behavior যোগ করে।

📌 Important behavior:
   1. controller optional; text value manage করতে TextEditingController ব্যবহার করো।
   2. focusNode keyboard focus manage করে।
   3. placeholder empty field-এ hint দেখায়।
   4. prefix/suffix leading/trailing widget দেখায়।
   5. prefixMode/suffixMode overlay visibility control করে।
   6. clearButtonMode clear button কখন দেখাবে তা নির্ধারণ করে।
   7. maxLines/minLines/expands multiline behavior control করে।
   8. obscureText password-like text mask করে।
   9. CupertinoTextField নিজে Form validator দেয় না; CupertinoTextFormFieldRow বা FormField ব্যবহার করো।
   10. Controller/FocusNode externally create করলে dispose করো।

📌 শেখার লক্ষ্য:
   - CupertinoTextField ও Material TextField-এর পার্থক্য বোঝা।
   - Clear button/prefix/suffix configure করা।
   - Keyboard ও multiline behavior control করা।
   - Controller lifecycle manage করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – CUPERTINOTEXTFIELD
================================================================================

📌 Common constructor:

CupertinoTextField({
  Key? key,
  Object groupId = EditableText,
  TextEditingController? controller,
  FocusNode? focusNode,
  UndoHistoryController? undoController,
  BoxDecoration? decoration,
  EdgeInsetsGeometry padding = const EdgeInsets.all(7.0),
  String? placeholder,
  TextStyle? placeholderStyle,
  Widget? prefix,
  OverlayVisibilityMode prefixMode = OverlayVisibilityMode.always,
  Widget? suffix,
  OverlayVisibilityMode suffixMode = OverlayVisibilityMode.always,
  CrossAxisAlignment crossAxisAlignment = CrossAxisAlignment.center,
  OverlayVisibilityMode clearButtonMode = OverlayVisibilityMode.never,
  String? clearButtonSemanticLabel,
  TextAlign textAlign = TextAlign.start,
  TextAlignVertical? textAlignVertical,
  TextDirection? textDirection,
  bool readOnly = false,
  bool? showCursor,
  bool autofocus = false,
  bool obscureText = false,
  String obscuringCharacter = '•',
  bool autocorrect = true,
  bool enableSuggestions = true,
  int? maxLines = 1,
  int? minLines,
  bool expands = false,
  int? maxLength,
  MaxLengthEnforcement? maxLengthEnforcement,
  ValueChanged<String>? onChanged,
  VoidCallback? onEditingComplete,
  ValueChanged<String>? onSubmitted,
  TapRegionCallback? onTapOutside,
  TapRegionCallback? onTapUpOutside,
  List<TextInputFormatter>? inputFormatters,
  bool enabled = true,
  double cursorWidth = 2.0,
  double? cursorHeight,
  Radius cursorRadius = const Radius.circular(2.0),
  bool cursorOpacityAnimates = true,
  Color? cursorColor,
  BoxHeightStyle? selectionHeightStyle,
  BoxWidthStyle? selectionWidthStyle,
  Brightness? keyboardAppearance,
  EdgeInsets scrollPadding = const EdgeInsets.all(20.0),
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  bool? enableInteractiveSelection,
  TextSelectionControls? selectionControls,
  GestureTapCallback? onTap,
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
  SpellCheckConfiguration? spellCheckConfiguration,
  TextMagnifierConfiguration? magnifierConfiguration,
  ...
})

📌 Note:
   - CupertinoTextField আরও advanced platform/input parameters support করে।
   - এখানে common parameters দেখানো হয়েছে; এটি full constructor signature নয়।

1. controller → TextEditingController?
   - Text/selection state control করে।

2. focusNode → FocusNode?
   - Keyboard focus control করে।

3. decoration → BoxDecoration?
   - Field background/border decoration।

4. padding → EdgeInsetsGeometry
   - Default EdgeInsets.all(6.0)।
   - Text content-এর inner padding।

5. placeholder → String?
   - Empty input-এর hint text।

6. placeholderStyle → TextStyle?
   - Placeholder appearance।

7. prefix/suffix → Widget?
   - Leading/trailing content।

8. prefixMode/suffixMode → OverlayVisibilityMode
   - Prefix/suffix কখন show হবে।

9. clearButtonMode → OverlayVisibilityMode
   - Clear button visibility behavior।

10. readOnly/enabled → bool
    - Edit করা যাবে কি না / field enabled কি না।

11. obscureText/obscuringCharacter
    - Password masking।

12. maxLines/minLines/expands
    - Field height/line behavior।

13. maxLength/maxLengthEnforcement
    - Character limit ও enforcement।

14. keyboardType/textInputAction/textCapitalization
    - Keyboard configuration।

15. onChanged/onEditingComplete/onSubmitted
    - Input callbacks।

16. inputFormatters
    - Incoming text format/filter।

17. cursorWidth/cursorHeight/cursorRadius/cursorColor
    - Cursor appearance।

18. scrollPadding/scrollController/scrollPhysics
    - Internal scrolling behavior।

19. autofillHints
    - Platform autofill service hints।

20. selectionControls/enableInteractiveSelection
    - Text selection behavior।

================================================================================
🇧🇩 4.1 OVERLAYVISIBILITYMODE – ENUM
================================================================================

1. OverlayVisibilityMode.never
   - কখনো show করবে না।

2. OverlayVisibilityMode.editing
   - Editing অবস্থায় show করবে।

3. OverlayVisibilityMode.notEditing
   - Editing না হলে show করবে।

4. OverlayVisibilityMode.always
   - সবসময় show করবে।

📌 clearButtonMode default OverlayVisibilityMode.never।
📌 prefixMode/suffixMode default OverlayVisibilityMode.always।
📌 padding default EdgeInsets.all(7.0)।
📌 cursorOpacityAnimates default true।

================================================================================
🇧🇩 4.2 CUPERTINOTEXTFIELD – IMPORTANT CALLBACKS
================================================================================

1. onChanged(String value)
   - Text পরিবর্তন হলে call হয়।

2. onEditingComplete()
   - Editing complete হলে call হয়।

3. onSubmitted(String value)
   - Keyboard submit action হলে call হয়।

4. onTap()
   - Field tap হলে call হয়।

5. inputFormatters
   - User edit commit হওয়ার আগে text transform/filter করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. CupertinoTextFormFieldRow
   - Cupertino row style-এর FormField text input।

2. CupertinoApp
   - Cupertino application root।

3. CupertinoPageScaffold
   - Cupertino page layout।

4. CupertinoTextSelectionToolbar
   - iOS text selection toolbar।

5. TextEditingController
   - Text/selection controller।

6. FocusNode
   - Keyboard focus।

7. EditableText
   - Low-level text editor।

8. TextInputFormatter
   - Input formatting।

9. OverlayVisibilityMode
   - Prefix/suffix/clear-button visibility enum।

10. CupertinoThemeData
    - Cupertino visual theme।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic field

CupertinoTextField(
  placeholder: 'Enter text',
);

📌 B. Clear button

CupertinoTextField(
  placeholder: 'Search',
  clearButtonMode: OverlayVisibilityMode.editing,
);

📌 C. Password

CupertinoTextField(
  placeholder: 'Password',
  obscureText: true,
);

📌 D. Multiline

CupertinoTextField(
  placeholder: 'Write a note',
  minLines: 3,
  maxLines: 6,
  keyboardType: TextInputType.multiline,
);

📌 E. Prefix and suffix

CupertinoTextField(
  prefix: const Icon(CupertinoIcons.search),
  suffix: const Icon(CupertinoIcons.mic),
  placeholder: 'Search',
);

📌 F. Input formatting

CupertinoTextField(
  keyboardType: TextInputType.number,
  inputFormatters: [
    FilteringTextInputFormatter.digitsOnly,
  ],
);

📌 G. Material vs Cupertino
   - Material TextField uses InputDecoration/InputDecorationTheme.
   - CupertinoTextField uses Cupertino decoration/clear button conventions.
   - Choose according to app design language.

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- CupertinoTextField
- CupertinoTextFormFieldRow
- CupertinoApp
- CupertinoPageScaffold
- CupertinoThemeData
- TextEditingController
- FocusNode
- EditableText
- TextInputFormatter
- OverlayVisibilityMode
- TextInputType
- TextInputAction

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and type text.
2. Test all clearButtonMode values.
3. Add prefix and suffix widgets.
4. Use obscureText for password.
5. Create a multiline input.
6. Add digits-only input formatter.
7. Use TextEditingController to read/clear input.
8. Add FocusNode and request/unfocus.
9. Compare CupertinoTextField with Material TextField.
10. Create a CupertinoTextFormFieldRow with validation.

================================================================================
*/
