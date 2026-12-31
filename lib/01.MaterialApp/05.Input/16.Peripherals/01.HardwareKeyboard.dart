// File: 01.HardwareKeyboard.dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

void main() => runApp(const HardwareKeyboardPracticeApp());

class HardwareKeyboardPracticeApp extends StatelessWidget {
  const HardwareKeyboardPracticeApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    debugShowCheckedModeBanner: false,
    home: HardwareKeyboardPracticePage(),
  );
}

class HardwareKeyboardPracticePage extends StatefulWidget {
  const HardwareKeyboardPracticePage({super.key});
  @override
  State<HardwareKeyboardPracticePage> createState() =>
      _HardwareKeyboardPracticePageState();
}

class _HardwareKeyboardPracticePageState
    extends State<HardwareKeyboardPracticePage> {
  late final FocusNode _focusNode;
  String _lastKey = 'No key pressed';
  String _modifiers = 'None';

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode(debugLabel: 'Hardware keyboard listener');
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _handleKeyEvent(KeyEvent event) {
    final keyboard = HardwareKeyboard.instance;
    final pressed = <String>[
      if (keyboard.isControlPressed) 'Ctrl',
      if (keyboard.isShiftPressed) 'Shift',
      if (keyboard.isAltPressed) 'Alt',
      if (keyboard.isMetaPressed) 'Meta',
    ];
    setState(() {
      _lastKey = event.logicalKey.keyLabel.isEmpty
          ? event.logicalKey.debugName ?? 'Unknown key'
          : event.logicalKey.keyLabel;
      _modifiers = pressed.isEmpty ? 'None' : pressed.join(' + ');
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Hardware Keyboard')),
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            KeyboardListener(
              focusNode: _focusNode,
              autofocus: true,
              onKeyEvent: _handleKeyEvent,
              child: Container(
                width: 280,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  border: Border.all(color: Colors.teal),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Press a hardware keyboard key',
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text('Last key: $_lastKey'),
            Text('Modifiers: $_modifiers'),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _focusNode.requestFocus,
              child: const Text('Focus keyboard listener'),
            ),
          ],
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
KeyboardListener দিয়ে hardware keyboard event observe করা হয়েছে। FocusNode
State-এ তৈরি ও dispose করা হয়। Last key এবং modifier keys দেখানো হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. KeyboardListener focused subtree-তে hardware key event গ্রহণ করে।
2. focusNode keyboard event গ্রহণের focus target।
3. onKeyEvent KeyEvent callback চালায়।
4. event.logicalKey key identity ও label দেয়।
5. HardwareKeyboard.instance বর্তমান keyboard state দেয়।
6. isControlPressed/isShiftPressed/isAltPressed/isMetaPressed modifier state জানায়।
7. FocusNode.dispose() focus resource release করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – KEYBOARDLISTENER
================================================================================
KeyboardListener focused subtree-তে hardware keyboard event observe করে।
এটি low-level key event access দেয়, কিন্তু text input বা shortcut mapping
নিজে তৈরি করে না। Text editing-এর জন্য TextField এবং command shortcut-এর
জন্য Shortcuts/Actions ব্যবহার করা উপযোগী।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
KeyboardListener:
- focusNode: FocusNode; focus target, required।
- onKeyEvent: ValueChanged<KeyEvent>; key event callback, required।
- autofocus: bool; প্রথমে focus request করবে কি না।
- includeSemantics: bool; semantics tree-তে include করবে কি না।
- child: Widget; listener-এর child।

HardwareKeyboard:
- HardwareKeyboard.instance: singleton keyboard state।
- isControlPressed: bool; Control pressed কি না।
- isShiftPressed: bool; Shift pressed কি না।
- isAltPressed: bool; Alt pressed কি না।
- isMetaPressed: bool; Meta/Command pressed কি না।
- logicalKeysPressed: Set<LogicalKeyboardKey>; pressed logical keys।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- FocusNode: keyboard focus control।
- KeyEvent: key event base class।
- KeyDownEvent/KeyUpEvent: key press/release event।
- LogicalKeyboardKey: logical key identity।
- Shortcuts: key combination map করে Intent-এ।
- Actions: Intent execute করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
- KeyDownEvent ও KeyUpEvent আলাদা করে দেখুন।
- Escape ও Enter key-এর জন্য আলাদা action লিখুন।
- Shortcuts/Actions দিয়ে keyboard command তৈরি করুন।
- Hardware keyboard ছাড়া touch-only device-এ behavior পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- KeyboardListener
- HardwareKeyboard
- FocusNode
- KeyEvent
- LogicalKeyboardKey
- Shortcuts
- Actions
- Intent

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Enter key press হলে confirmation দেখান।
2. Escape key press হলে message clear করুন।
3. Ctrl+S shortcut detect করুন।
4. FocusNode requestFocus ও unfocus পরীক্ষা করুন।
================================================================================
*/
