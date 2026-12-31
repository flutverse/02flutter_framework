import 'package:material_ui/material_ui.dart';

void main() => runApp(const TextEditingControllerPracticeApp());

class TextEditingControllerPracticeApp extends StatelessWidget {
  const TextEditingControllerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: TextEditingControllerPracticePage(),
    );
  }
}

class TextEditingControllerPracticePage extends StatefulWidget {
  const TextEditingControllerPracticePage({super.key});

  @override
  State<TextEditingControllerPracticePage> createState() =>
      _TextEditingControllerPracticePageState();
}

class _TextEditingControllerPracticePageState
    extends State<TextEditingControllerPracticePage> {
  late final TextEditingController _controller =
      TextEditingController(text: 'Controller managed');

  late final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _selectAll() {
    _controller.selection = TextSelection(
      baseOffset: 0,
      extentOffset: _controller.text.length,
    );
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TextEditingController Practice')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _controller,
              focusNode: _focusNode,
              decoration: const InputDecoration(
                labelText: 'Controller input',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children: [
                FilledButton(
                  onPressed: () => _controller.text = 'Updated by controller',
                  child: const Text('Set text'),
                ),
                OutlinedButton(
                  onPressed: _controller.clear,
                  child: const Text('Clear'),
                ),
                TextButton(
                  onPressed: _selectAll,
                  child: const Text('Select all'),
                ),
              ],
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

1. TextEditingController(text: ...) initial text set করে।
2. TextField.controller-এ controller assign করা হয়েছে।
3. controller.text getter current text দেয়।
4. controller.text setter programmatically text update করে।
5. controller.clear() text ও selection clear করে।
6. controller.selection দিয়ে selected range set করা যায়।
7. FocusNode.requestFocus() field focus করে।
8. Controller ও FocusNode State.dispose()-এ dispose করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – TEXTEDITINGCONTROLLER
================================================================================

📌 TextEditingController কী?
   - TextField/EditableText-এর editable text value ও selection control করে।
   - এটি Widget নয়; ValueNotifier<TextEditingValue>-এর subclass।
   - Text, selection ও composing range একসঙ্গে manage করে।

📌 Important behavior:
   1. TextEditingController(text: ...) initial text set করে।
   2. TextEditingController.fromValue() complete TextEditingValue দিয়ে initialize করে।
   3. text setter দিলে selection TextSelection.collapsed(offset: -1) হয় এবং composing clear হয়।
      Field focus পেলে invalid selection সাধারণত text-এর শেষে position নেয়।
   4. selection setter দিয়ে cursor/selected range set করা যায়।
   5. value setter text/selection/composing একসঙ্গে update করে।
   6. addListener() দিয়ে text/selection changes observe করা যায়।
   7. clear() text empty করে এবং selection reset করে।
   8. clearComposing() composing range clear করে।
   9. Externally created controller owner State.dispose()-এ dispose করতে হবে।
   10. Controller listener-এর ভিতরে অনিয়ন্ত্রিতভাবে text update করলে recursive notification হতে পারে।

📌 শেখার লক্ষ্য:
   - Controller create ও attach করা।
   - text/value/selection control করা।
   - Listener add/remove করা।
   - Controller lifecycle dispose করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TEXTEDITINGCONTROLLER
================================================================================

📌 Constructors:

1. TextEditingController({String? text})
   - Optional initial text দিয়ে controller তৈরি করে।
   - text null হলে empty value।

2. TextEditingController.fromValue(TextEditingValue? value)
   - Full text/selection/composing state দিয়ে initialize করে।
   - value null হলে empty value।

📌 Important properties:

1. text → String
   - Current text।
   - Setter দিলে selection text-এর শেষে collapse হয়।

2. value → TextEditingValue
   - Text, selection ও composing range-এর complete value।

3. selection → TextSelection
   - Current cursor/selection range।
   - baseOffset ও extentOffset দিয়ে range define হয়।

4. hasListeners → bool
   - Listener registered আছে কি না; ChangeNotifier থেকে inherited।

5. isComposingRangeValid → bool
   - Current composing range valid কি না।

================================================================================
🇧🇩 4.1 TEXTEDITINGCONTROLLER – IMPORTANT METHODS
================================================================================

1. clear() → void
   - Text empty করে এবং selection reset করে।

2. clearComposing() → void
   - Active composing range clear করে।

3. buildTextSpan({
     required BuildContext context,
     TextStyle? style,
     required bool withComposing,
   }) → TextSpan
   - Current text-এর TextSpan তৈরি করে।
   - Composing range underline style দেখাতে পারে।

4. addListener(VoidCallback listener) → void
   - Value/text/selection changes observe করে।

5. removeListener(VoidCallback listener) → void
   - Registered listener remove করে।

6. dispose() → void
   - ChangeNotifier resources release করে।
   - Dispose-এর পরে controller ব্যবহার করা যাবে না।

📌 Inherited ChangeNotifier/ValueNotifier methods:
   - notifyListeners()
   - hasListeners
   - value getter/setter

================================================================================
🇧🇩 4.2 TEXTEDITINGVALUE – RELATED DATA CLASS
================================================================================

TextEditingValue({
  String text = '',
  TextSelection selection = TextSelection.collapsed(offset: -1),
  TextRange composing = TextRange.empty,
})

1. text → String
   - Current editable text।

2. selection → TextSelection
   - Cursor/selection range।

3. composing → TextRange
   - IME composing range।

4. isComposingRangeValid → bool
   - Composing range text-এর ভিতরে normalized ও valid কি না।

4. copyWith({...}) → TextEditingValue
   - Selected values replace করে copy তৈরি করে।

📌 TextEditingController.value একটি TextEditingValue object।

================================================================================
🇧🇩 4.3 TEXTSELECTION – IMPORTANT PROPERTIES
================================================================================

1. baseOffset → int
   - Selection start/base offset।

2. extentOffset → int
   - Selection end/extent offset।

3. isCollapsed → bool
   - Cursor collapsed কি না।

4. isValid → bool
   - Selection offsets valid কি না।

5. TextSelection.collapsed({required int offset})
   - Cursor position তৈরি করে।

6. TextSelection(baseOffset: ..., extentOffset: ...)
   - Selected text range তৈরি করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. TextField
   - Controller attach করা হয়।

2. EditableText
   - Lower-level text editing widget।

3. TextEditingValue
   - Text/selection/composing state object।

4. TextSelection
   - Cursor/selection range।

5. TextRange
   - Composing range।

6. ValueNotifier<T>
   - Value changes listener-কে notify করে।

7. ChangeNotifier
   - Listener registration/disposal base class।

8. FocusNode
   - Keyboard focus control করে।

9. UndoHistoryController
   - Undo/redo editing history।

10. TextInputFormatter
    - Incoming text edit format করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Set text

controller.text = 'New value';

📌 B. Read text

final currentText = controller.text;

📌 C. Select all

controller.selection = TextSelection(
  baseOffset: 0,
  extentOffset: controller.text.length,
);

📌 D. Move cursor to end

controller.selection = TextSelection.collapsed(
  offset: controller.text.length,
);

📌 E. Clear composing

controller.clearComposing();

📌 F. Listen to changes

void listener() {
  debugPrint(controller.text);
}

controller.addListener(listener);

// Remove before dispose:
controller.removeListener(listener);

📌 G. Update value and selection together

controller.value = TextEditingValue(
  text: 'Updated',
  selection: const TextSelection.collapsed(offset: 7),
);

📌 H. Lifecycle
   - Controller build() method-এর ভিতরে create করো না।
   - State-এ create করলে dispose করো।
   - Controller listener-এ setState করলে mounted check ও listener removal নিশ্চিত করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- TextEditingController
- TextEditingValue
- TextSelection
- TextRange
- TextField
- EditableText
- ValueNotifier
- ChangeNotifier
- FocusNode
- UndoHistoryController
- TextInputFormatter

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and change the text programmatically.
2. Clear the field using controller.clear().
3. Select all text.
4. Move cursor to the end.
5. Create a controller using fromValue().
6. Add a listener and print changes.
7. Remove the listener before dispose.
8. Update text and selection using controller.value.
9. Observe composing range while using an IME keyboard.
10. Explain why a controller must not be created inside build().

================================================================================
*/
