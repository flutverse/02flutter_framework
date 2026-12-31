import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

void main() => runApp(const HardwareKeyboardLessonApp());

class HardwareKeyboardLessonApp extends StatelessWidget {
  const HardwareKeyboardLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    debugShowCheckedModeBanner: false,
    home: HardwareKeyboardLessonPage(),
  );
}

class HardwareKeyboardLessonPage extends StatefulWidget {
  const HardwareKeyboardLessonPage({super.key});

  @override
  State<HardwareKeyboardLessonPage> createState() =>
      _HardwareKeyboardLessonPageState();
}

class _HardwareKeyboardLessonPageState
    extends State<HardwareKeyboardLessonPage> {
  final FocusNode _focusNode = FocusNode();
  String _lastKey = 'No key pressed';

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pressedKeys = HardwareKeyboard.instance.logicalKeysPressed
        .map((key) => key.keyLabel)
        .where((label) => label.isNotEmpty)
        .join(', ');

    return Scaffold(
      appBar: AppBar(title: const Text('HardwareKeyboard')),
      body: Center(
        child: KeyboardListener(
          focusNode: _focusNode,
          autofocus: true,
          onKeyEvent: (event) {
            setState(() {
              _lastKey = '${event.logicalKey.keyLabel} (${event.runtimeType})';
            });
          },
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(_lastKey),
                const SizedBox(height: 12),
                Text(
                  'Currently pressed: ${pressedKeys.isEmpty ? 'None' : pressedKeys}',
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: _focusNode.requestFocus,
                  child: const Text('Focus keyboard area'),
                ),
              ],
            ),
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
KeyboardListener key event capture করে এবং HardwareKeyboard.instance থেকে
বর্তমানে pressed logical keys-এর snapshot দেখায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. HardwareKeyboard.instance singleton keyboard manager access করে।
2. logicalKeysPressed বর্তমানে pressed LogicalKeyboardKey-এর set দেয়।
3. KeyboardListener focused অবস্থায় KeyEvent receive করে।
4. FocusNode keyboard area-তে focus control করে।
5. event.logicalKey key identity দেয়।
6. FocusNode dispose() করা জরুরি।

================================================================================
🇧🇩 3. LEARNING TOPIC – HARDWAREKEYBOARD
================================================================================
HardwareKeyboard হলো Flutter-এর global hardware keyboard state manager;
এটি Widget নয়। Physical keyboard event dispatch, pressed-key state এবং
lock-mode state track করে। সাধারণ widget-level key handling-এর জন্য
KeyboardListener, Shortcuts বা Actions বেশি উপযুক্ত।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
HardwareKeyboard.instance → HardwareKeyboard
- logicalKeysPressed: Set<LogicalKeyboardKey>; currently pressed logical keys।
- physicalKeysPressed: Set<PhysicalKeyboardKey>; currently pressed physical keys।
- lockModesEnabled: Set<KeyboardLockMode>; enabled lock modes।
- isLogicalKeyPressed(LogicalKeyboardKey key) → bool।
- isPhysicalKeyPressed(PhysicalKeyboardKey key) → bool।
- addHandler(KeyEventCallback handler) → void।
- removeHandler(KeyEventCallback handler) → void।
- syncKeyboardState() → Future<void>; platform keyboard state synchronize করে।

📌 Global handler add করলে একই handler reference দিয়ে removeHandler করতে হবে।
   Handler lifecycle owner-এর dispose-এ পরিষ্কার করো।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- KeyboardListener: focused subtree-তে key events শোনে।
- KeyEvent: keyboard event base class।
- LogicalKeyboardKey: logical key identifier।
- PhysicalKeyboardKey: physical key identifier।
- KeyboardLockMode: CapsLock/NumLock-এর মতো lock mode।
- FocusManager: focus tree manage করে।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- logicalKeysPressed ও physicalKeysPressed-এর পার্থক্য দেখো।
- isLogicalKeyPressed(LogicalKeyboardKey.shiftLeft) পরীক্ষা করো।
- KeyboardListener ও Shortcuts/Actions-এর ব্যবহার তুলনা করো।
- Global handler ব্যবহার করলে add/remove symmetry বজায় রাখো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- HardwareKeyboard
- KeyEvent
- KeyDownEvent
- KeyUpEvent
- LogicalKeyboardKey
- PhysicalKeyboardKey
- KeyboardLockMode
- KeyboardListener
- FocusManager

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Shift key pressed কি না detect করো।
2. Logical ও physical key sets compare করো।
3. CapsLock state দেখাও।
4. KeyboardListener দিয়ে arrow key handling তৈরি করো।
5. Global handler add ও remove করে lifecycle পরীক্ষা করো।
================================================================================
*/
