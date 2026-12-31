import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: const KeyboardShortcutsPage(),
    );
  }
}

class KeyboardShortcutsPage extends StatefulWidget {
  const KeyboardShortcutsPage({super.key});

  @override
  State<KeyboardShortcutsPage> createState() => _KeyboardShortcutsPageState();
}

class _KeyboardShortcutsPageState extends State<KeyboardShortcutsPage> {
  String message = 'Press Ctrl + S or Command + S to save.';

  void save() {
    setState(() {
      message = 'Saved successfully!';
    });
  }

  @override
  Widget build(BuildContext context) {
    final isMacOS = defaultTargetPlatform == TargetPlatform.macOS;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Hardware Keyboard Shortcuts'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Shortcuts(
          shortcuts: <ShortcutActivator, Intent>{
            SingleActivator(
              LogicalKeyboardKey.keyS,
              control: !isMacOS,
              meta: isMacOS,
            ): const SaveIntent(),
          },
          child: Actions(
            actions: <Type, Action<Intent>>{
              SaveIntent: CallbackAction<SaveIntent>(
                onInvoke: (intent) {
                  save();
                  return null;
                },
              ),
            },
            child: Focus(
              autofocus: true,
              child: Builder(
                builder: (context) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: () {
                          Actions.invoke(context, const SaveIntent());
                        },
                        child: const Text('Save'),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        isMacOS
                            ? 'Shortcut: Command + S'
                            : 'Shortcut: Ctrl + S',
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SaveIntent extends Intent {
  const SaveIntent();
}

/*
================================================================================
01. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে:
- Windows/Linux-এ Ctrl + S চাপলে Save action সম্পন্ন হবে।
- macOS-এ Command + S চাপলে Save action সম্পন্ন হবে।
- Save button চাপলেও একই action সম্পন্ন হবে।
- Focus widget keyboard shortcut গ্রহণের জন্য focus তৈরি করে।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. Imports

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

- foundation.dart: defaultTargetPlatform ব্যবহারের জন্য।
- material.dart: UI এবং keyboard shortcut widgets ব্যবহারের জন্য।
- services.dart: LogicalKeyboardKey ব্যবহারের জন্য।

2. Platform Detection

final isMacOS = defaultTargetPlatform == TargetPlatform.macOS;

- macOS platform শনাক্ত করে।
- macOS-এ Command key ব্যবহার করা হয়।
- Windows/Linux-এ Ctrl key ব্যবহার করা হয়।

3. Shortcuts

Shortcuts(
  shortcuts: {
    SingleActivator(
      LogicalKeyboardKey.keyS,
      control: !isMacOS,
      meta: isMacOS,
    ): const SaveIntent(),
  },
)

- Shortcuts keyboard shortcut-এর mapping তৈরি করে।
- SingleActivator নির্দিষ্ট key combination শনাক্ত করে।
- LogicalKeyboardKey.keyS হলো S key।
- control Ctrl modifier নির্ধারণ করে।
- meta Command/Meta modifier নির্ধারণ করে।
- SaveIntent হলো shortcut-এর মাধ্যমে তৈরি Intent।

4. Actions

Actions(
  actions: {
    SaveIntent: CallbackAction<SaveIntent>(
      onInvoke: (intent) {
        save();
        return null;
      },
    ),
  },
)

- Actions Intent অনুযায়ী action নির্ধারণ করে।
- CallbackAction callback চালায়।
- onInvoke action সম্পন্ন হলে save() কল করে।

5. Focus

Focus(
  autofocus: true,
  child: ...
)

- Focus keyboard event গ্রহণের জন্য focus context তৈরি করে।
- autofocus true হলে widget স্বয়ংক্রিয়ভাবে focus পাওয়ার চেষ্টা করে।

6. Save Method

void save() {
  setState(() {
    message = 'Saved successfully!';
  });
}

- setState UI update করে।
- Save action সম্পন্ন হলে message পরিবর্তিত হয়।

7. Button Action

Actions.invoke(
  context,
  const SaveIntent(),
)

- Keyboard shortcut-এর মতো একই Intent ব্যবহার করে।
- Actions-এর নির্ধারিত callback চালায়।

================================================================================
03. LEARNING TOPIC – HARDWARE KEYBOARD SHORTCUTS
================================================================================

Hardware Keyboard কী?

Hardware Keyboard হলো physical keyboard, যা computer বা supported device-এর
সঙ্গে যুক্ত থাকে।

Flutter-এ keyboard interaction তৈরি করার জন্য বিভিন্ন API রয়েছে।

প্রধান চারটি বিষয়:

1. ShortcutActivator:
   - কোন key combination চাপলে shortcut সক্রিয় হবে তা নির্ধারণ করে।

2. Intent:
   - ব্যবহারকারী কী ধরনের কাজ করতে চায় তা প্রকাশ করে।
   - যেমন SaveIntent, DeleteIntent, SearchIntent।

3. Shortcuts:
   - Keyboard shortcut এবং Intent-এর মধ্যে mapping তৈরি করে।

4. Actions:
   - Intent গ্রহণ করে নির্দিষ্ট কাজ সম্পন্ন করে।

Keyboard Shortcut Flow:

Keyboard Input
      ↓
ShortcutActivator
      ↓
Shortcuts
      ↓
Intent
      ↓
Actions
      ↓
CallbackAction
      ↓
Application Action

Focus System:

- Keyboard event সাধারণত focused widget-এর মাধ্যমে পরিচালিত হয়।
- FocusScope একটি focus management region তৈরি করে।
- FocusNode programmatically focus নিয়ন্ত্রণ করতে সাহায্য করে।
- Shortcuts এবং Actions widget tree-এর উপযুক্ত scope-এ থাকতে হয়।

Modifier Keys:

- Ctrl: Control key
- Shift: Shift key
- Alt: Alt/Option key
- Meta: Windows key / macOS Command key

Platform Differences:

| Platform | Common Save Shortcut |
|---|---|
| Windows | Ctrl + S |
| Linux | Ctrl + S |
| macOS | Command + S |

গুরুত্বপূর্ণ:
- Mobile device-এ physical keyboard না থাকলেও external keyboard থাকতে পারে।
- Keyboard shortcut সবসময় focus ও widget tree-এর অবস্থানের ওপর নির্ভরশীল।
- TextField-এর মতো widget-এর নিজস্ব keyboard handling থাকতে পারে।

================================================================================
04. MAIN API REFERENCE
================================================================================

A. Shortcuts

Purpose:
  Keyboard shortcut এবং Intent-এর mapping তৈরি করে।

Constructor:

Shortcuts({
  Key? key,
  Map<ShortcutActivator, Intent> shortcuts = const {},
  Widget? child,
  bool debugLabel = true,
})

প্রধান Properties:
  - shortcuts
  - child
  - debugLabel

B. ShortcutActivator

Purpose:
  Keyboard shortcut সক্রিয় হওয়ার নিয়ম নির্ধারণ করে।

প্রধান Implementations:
  - SingleActivator
  - CharacterActivator

C. SingleActivator

Purpose:
  নির্দিষ্ট logical key এবং modifier combination শনাক্ত করে।

প্রধান Parameters:
  - trigger
  - control
  - shift
  - alt
  - meta
  - includeRepeats

D. Intent

Purpose:
  কোনো action-এর উদ্দেশ্য প্রকাশ করে।

Example:

class SaveIntent extends Intent {
  const SaveIntent();
}

E. Actions

Purpose:
  Intent-এর সঙ্গে সংশ্লিষ্ট Action নির্ধারণ করে।

প্রধান Members:
  - actions
  - child
  - invoke()
  - maybeInvoke()

F. CallbackAction

Purpose:
  Callback-এর মাধ্যমে Intent-এর action সম্পন্ন করে।

প্রধান Members:
  - onInvoke
  - isEnabled
  - invoke()

G. Focus

Purpose:
  Widget tree-তে focus management করে।

প্রধান Properties:
  - autofocus
  - canRequestFocus
  - descendantsAreFocusable
  - descendantsAreTraversable
  - focusNode
  - onFocusChange
  - child

================================================================================
05. RELATED API REFERENCE
================================================================================

A. LogicalKeyboardKey

Purpose:
  Keyboard-এর logical key শনাক্ত করে।

Examples:
  - keyA
  - keyS
  - enter
  - escape
  - space
  - arrowUp
  - arrowDown
  - delete
  - backspace
  - tab

B. FocusNode

Purpose:
  Focus state programmatically নিয়ন্ত্রণ করে।

প্রধান Members:
  - requestFocus()
  - unfocus()
  - hasFocus
  - hasPrimaryFocus
  - dispose()

C. FocusScope

Purpose:
  Focus-এর একটি scope তৈরি ও পরিচালনা করে।

D. FocusScopeNode

Purpose:
  Focus scope-এর state ও focus management নিয়ন্ত্রণ করে।

E. HardwareKeyboard

Purpose:
  Hardware keyboard event এবং key state পরিচালনা করে।

প্রধান Members:
  - instance
  - logicalKeysPressed
  - physicalKeysPressed
  - isControlPressed
  - isShiftPressed
  - isAltPressed
  - isMetaPressed

F. KeyEvent

Purpose:
  Keyboard event-এর base class।

প্রধান Event Types:
  - KeyDownEvent
  - KeyRepeatEvent
  - KeyUpEvent

G. KeyboardListener

Purpose:
  Focus থাকা অবস্থায় raw keyboard event গ্রহণ করে।

H. KeyboardEvents

Purpose:
  Keyboard event handling-এর সঙ্গে সম্পর্কিত Flutter API group।

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

A. Ctrl + S

SingleActivator(
  LogicalKeyboardKey.keyS,
  control: true,
)

B. Ctrl + Shift + S

SingleActivator(
  LogicalKeyboardKey.keyS,
  control: true,
  shift: true,
)

C. Alt + F

SingleActivator(
  LogicalKeyboardKey.keyF,
  alt: true,
)

D. Escape

SingleActivator(
  LogicalKeyboardKey.escape,
)

E. Multiple Shortcuts

Shortcuts(
  shortcuts: {
    SingleActivator(
      LogicalKeyboardKey.keyS,
      control: true,
    ): const SaveIntent(),
    SingleActivator(
      LogicalKeyboardKey.keyF,
      control: true,
    ): const SearchIntent(),
  },
  child: ...
)

F. Custom FocusNode

final focusNode = FocusNode();

Focus(
  focusNode: focusNode,
  child: ...
)

StatefulWidget-এর ক্ষেত্রে FocusNode তৈরি করলে dispose() করতে হবে।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

1. Shortcuts
2. ShortcutActivator
3. SingleActivator
4. CharacterActivator
5. Intent
6. Action
7. Actions
8. CallbackAction
9. Focus
10. FocusNode
11. FocusScope
12. FocusScopeNode
13. LogicalKeyboardKey
14. PhysicalKeyboardKey
15. HardwareKeyboard
16. KeyboardListener
17. KeyEvent
18. KeyDownEvent
19. KeyUpEvent
20. KeyRepeatEvent

================================================================================
08. PRACTICE TASKS
================================================================================

1. Ctrl + S দিয়ে Save action তৈরি করুন।
2. Ctrl + Shift + S দিয়ে Save As action তৈরি করুন।
3. Ctrl + F দিয়ে Search action তৈরি করুন।
4. Escape দিয়ে Dialog বন্ধ করার shortcut তৈরি করুন।
5. Arrow keys দিয়ে menu navigation তৈরি করুন।
6. macOS-এর জন্য Command key ব্যবহার করুন।
7. FocusNode দিয়ে programmatically focus পরিবর্তন করুন।
8. একাধিক Intent এবং Action তৈরি করুন।
9. KeyboardListener দিয়ে KeyDownEvent পরীক্ষা করুন।
10. একটি ছোট desktop application তৈরি করুন যেখানে keyboard shortcuts দিয়ে
    Save, Search এবং Delete action সম্পন্ন করা যায়।

================================================================================
*/
