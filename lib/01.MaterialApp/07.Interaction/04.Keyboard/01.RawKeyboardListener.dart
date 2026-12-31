import 'package:material_ui/material_ui.dart';

void main() => runApp(const RawKeyboardListenerLessonApp());

class RawKeyboardListenerLessonApp extends StatelessWidget {
  const RawKeyboardListenerLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: RawKeyboardListenerLessonPage(),
      );
}

class RawKeyboardListenerLessonPage extends StatefulWidget {
  const RawKeyboardListenerLessonPage({super.key});

  @override
  State<RawKeyboardListenerLessonPage> createState() =>
      _RawKeyboardListenerLessonPageState();
}

class _RawKeyboardListenerLessonPageState
    extends State<RawKeyboardListenerLessonPage> {
  final FocusNode _focusNode = FocusNode();
  String _message = 'Tap the area, then press a key';

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('RawKeyboardListener Migration')),
      body: Center(
        child: KeyboardListener(
          focusNode: _focusNode,
          autofocus: true,
          onKeyEvent: (event) {
            setState(() {
              _message = 'Key: ${event.logicalKey.keyLabel} — ${event.runtimeType}';
            });
          },
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              border: Border.all(color: Colors.teal),
              borderRadius: BorderRadius.circular(12),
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
এই migration example-এ deprecated RawKeyboardListener-এর পরিবর্তে
KeyboardListener ব্যবহার করা হয়েছে। FocusNode-এর lifecycle-ও manage করা হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. RawKeyboardListener পুরোনো raw keyboard event listener widget।
2. KeyboardListener হলো বর্তমান recommended replacement।
3. KeyboardListener-এর জন্য FocusNode প্রয়োজন।
4. onKeyEvent KeyEvent object দেয়।
5. logicalKey.keyLabel pressed key-এর readable label দেয়।
6. FocusNode State-এ তৈরি এবং dispose() এ release করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – RAWKEYBOARDLISTENER
================================================================================
RawKeyboardListener keyboard raw key event listen করত। এটি deprecated API;
নতুন code-এ KeyboardListener ব্যবহার করো। KeyboardListener শুধু focused থাকা
অবস্থায় key event পায়। Text input-এর জন্য TextField-এর পরিবর্তে এটি ব্যবহার
করবে না; এটি shortcut/game/custom keyboard interaction-এর জন্য উপযোগী।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Legacy RawKeyboardListener constructor:
RawKeyboardListener({
  required FocusNode focusNode,
  required ValueChanged<RawKeyEvent>? onKey,
  bool autofocus = false,
  Widget? child,
})

- focusNode: keyboard focus manage করে।
- onKey: legacy RawKeyEvent callback।
- autofocus: initial focus request।
- child: listener-এর child widget।

Recommended KeyboardListener:
KeyboardListener({
  required FocusNode focusNode,
  required ValueChanged<KeyEvent> onKeyEvent,
  bool autofocus = false,
  bool includeSemantics = true,
  Widget? child,
})

- onKeyEvent: modern KeyEvent callback।
- includeSemantics: child-এর semantics include করবে কি না।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- KeyboardListener: modern keyboard event widget।
- FocusNode: keyboard focus state।
- KeyEvent: modern key event base class।
- KeyDownEvent / KeyUpEvent: key press/release event।
- LogicalKeyboardKey: logical key identity।
- HardwareKeyboard: global keyboard state manager।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- RawKeyboardListener code-কে KeyboardListener-এ migrate করো।
- keyDownEvent ও keyUpEvent আলাদা করে শনাক্ত করো।
- FocusNode requestFocus() ও unfocus() পরীক্ষা করো।
- TextField-এর ভিতরে typing capture করার জন্য এই widget ব্যবহার কোরো না।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- RawKeyboardListener (deprecated)
- RawKeyEvent (legacy)
- KeyboardListener
- KeyEvent
- FocusNode
- LogicalKeyboardKey
- HardwareKeyboard

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Arrow key press detect করো।
2. KeyDownEvent ও KeyUpEvent আলাদা message দেখাও।
3. একটি button দিয়ে FocusNode.requestFocus() করো।
4. পুরোনো RawKeyboardListener example migrate করো।
================================================================================
*/