import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

void main() => runApp(const ShortcutsLessonApp());

class ShortcutsLessonApp extends StatelessWidget {
  const ShortcutsLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: ShortcutsLessonPage(),
      );
}

class ShortcutsLessonPage extends StatefulWidget {
  const ShortcutsLessonPage({super.key});

  @override
  State<ShortcutsLessonPage> createState() => _ShortcutsLessonPageState();
}

class _ShortcutsLessonPageState extends State<ShortcutsLessonPage> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shortcuts')),
      body: Center(
        child: Shortcuts(
          shortcuts: const <ShortcutActivator, Intent>{
            SingleActivator(LogicalKeyboardKey.enter): IncrementIntent(),
          },
          child: Actions(
            actions: <Type, Action<Intent>>{
              IncrementIntent: CallbackAction<IncrementIntent>(
                onInvoke: (intent) {
                  setState(() => _count++);
                  return null;
                },
              ),
            },
            child: Focus(
              autofocus: true,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text('Press Enter to increment: $_count'),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class IncrementIntent extends Intent {
  const IncrementIntent();
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Enter key press করলে Shortcuts সেটিকে IncrementIntent-এ map করে এবং Actions
সেই intent execute করে counter বাড়ায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. ShortcutActivator key combination describe করে।
2. SingleActivator(LogicalKeyboardKey.enter) Enter key bind করে।
3. Shortcuts key event-কে Intent-এ map করে।
4. Actions matching Action খুঁজে execute করে।
5. CallbackAction callback-এর মধ্যে counter update করে।
6. Focus keyboard event গ্রহণের জন্য focus context তৈরি করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SHORTCUTS
================================================================================
Shortcuts হলো keyboard key combination-কে semantic Intent-এ map করার widget।
এটি নিজে কাজটি execute করে না; Actions widget সংশ্লিষ্ট Intent-এর Action execute
করে। Keyboard shortcut declarative ও platform-adaptive রাখতে এই pattern ব্যবহার হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Shortcuts({
  Key? key,
  required Map<ShortcutActivator, Intent> shortcuts,
  required Widget child,
  String? debugLabel,
  bool includeSemantics = true,
})

- shortcuts: activator থেকে Intent mapping।
- child: shortcut scope subtree।
- debugLabel/includeSemantics: diagnostics ও semantics configuration।

Related activators:
- SingleActivator(LogicalKeyboardKey key, {bool shift, bool control, bool alt, bool meta})
- LogicalKeySet(...): legacy key-set activator।
- CharacterActivator(String character): character shortcut।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Intent: semantic command description।
- Action<T extends Intent>: command implementation।
- Actions: Intent-এর Action lookup/dispatch।
- CallbackAction<T>: callback দিয়ে Action তৈরি।
- Focus: keyboard focus context।
- LogicalKeyboardKey: key identifier।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- SingleActivator(LogicalKeyboardKey.keyA, control: true) দিয়ে Ctrl+A map করো।
- Escape key-এর জন্য আলাদা Intent তৈরি করো।
- একই Intent একাধিক key combination-এ map করো।
- Focus ও nested Shortcuts-এর scope পরীক্ষা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- Shortcuts
- ShortcutActivator
- SingleActivator
- Intent
- Action
- Actions
- CallbackAction
- Focus
- LogicalKeyboardKey

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Enter key দিয়ে counter বাড়াও।
2. Ctrl+R দিয়ে counter reset করো।
3. Escape key-এর জন্য custom Intent তৈরি করো।
4. Shortcut scope nested করে পরীক্ষা করো।
================================================================================
*/