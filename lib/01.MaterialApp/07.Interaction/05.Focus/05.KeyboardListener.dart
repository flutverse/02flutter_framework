import 'package:material_ui/material_ui.dart';

void main() => runApp(const KeyboardListenerLessonApp());

class KeyboardListenerLessonApp extends StatelessWidget {
  const KeyboardListenerLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: KeyboardListenerLessonPage(),
      );
}

class KeyboardListenerLessonPage extends StatefulWidget {
  const KeyboardListenerLessonPage({super.key});

  @override
  State<KeyboardListenerLessonPage> createState() =>
      _KeyboardListenerLessonPageState();
}

class _KeyboardListenerLessonPageState extends State<KeyboardListenerLessonPage> {
  final FocusNode _focusNode = FocusNode();
  String _message = 'Focus this area and press a key';

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KeyboardListener')),
      body: Center(
        child: KeyboardListener(
          focusNode: _focusNode,
          autofocus: true,
          onKeyEvent: (event) {
            setState(() {
              _message = '${event.logicalKey.keyLabel}: ${event.runtimeType}';
            });
          },
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.teal),
            ),
            child: Text(_message, textAlign: TextAlign.center),
          ),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
KeyboardListener focused widget subtree-তে key event listen করে। FocusNode
State-এ রাখা হয়েছে এবং dispose() করা হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. focusNode listener-এর keyboard focus manage করে।
2. autofocus true হলে প্রথম build-এর পরে focus request হয়।
3. onKeyEvent KeyEvent receive করে।
4. logicalKey.keyLabel readable key label দেয়।
5. FocusNode dispose() করলে focus resources release হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – KEYBOARDLISTENER
================================================================================
KeyboardListener হলো keyboard event listen করার widget। এটি নিজে text input
নেওয়ার জন্য নয়; keyboard shortcuts, game controls ও custom key interactions-এ
ব্যবহার হয়। Key event পেতে widget-কে focus পেতে হবে। TextField-এর মতো editable
control-এর keyboard handling আলাদা।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
KeyboardListener({
  Key? key,
  required FocusNode focusNode,
  required ValueChanged<KeyEvent> onKeyEvent,
  bool autofocus = false,
  bool includeSemantics = true,
  Widget? child,
})

- focusNode: required FocusNode।
- onKeyEvent: key event callback।
- autofocus: initial focus request।
- includeSemantics: child semantics include করবে কি না।
- child: listener-এর child widget।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- FocusNode: focus state ও request manage করে।
- KeyEvent: event base class।
- KeyDownEvent: key down event।
- KeyUpEvent: key up event।
- KeyRepeatEvent: repeated key event।
- LogicalKeyboardKey: logical key identifier।
- Shortcuts / Actions: declarative keyboard command mapping।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- autofocus false করে button দিয়ে requestFocus() করো।
- event is KeyDownEvent / KeyUpEvent দিয়ে event type distinguish করো।
- includeSemantics false/true compare করো।
- Global key state-এর জন্য HardwareKeyboard ব্যবহার করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- KeyboardListener
- FocusNode
- Focus
- FocusScope
- KeyEvent
- LogicalKeyboardKey
- HardwareKeyboard
- Shortcuts
- Actions

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Enter key detect করে message update করো।
2. Arrow keys দিয়ে counter change করো।
3. Focus request/unfocus button যোগ করো।
4. KeyDownEvent ও KeyUpEvent আলাদা করে দেখাও।
================================================================================
*/