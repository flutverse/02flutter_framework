import 'package:material_ui/material_ui.dart';

void main() => runApp(const IntentLessonApp());

class IntentLessonApp extends StatelessWidget {
  const IntentLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: IntentLessonPage(),
      );
}

class IntentLessonPage extends StatefulWidget {
  const IntentLessonPage({super.key});

  @override
  State<IntentLessonPage> createState() => _IntentLessonPageState();
}

class _IntentLessonPageState extends State<IntentLessonPage> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Custom Intent')),
      body: Center(
        child: Actions(
          actions: <Type, Action<Intent>>{
            AddIntent: CallbackAction<AddIntent>(
              onInvoke: (intent) {
                setState(() => _count += intent.amount);
                return null;
              },
            ),
          },
          child: Builder(
            builder: (context) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Count: $_count'),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => Actions.invoke(context, const AddIntent(5)),
                  child: const Text('Add 5'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AddIntent extends Intent {
  const AddIntent(this.amount);

  final int amount;
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
AddIntent command-এর amount বহন করে। Actions সেই Intent receive করে counter
নির্দিষ্ট পরিমাণ বাড়ায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. Intent extends করে custom command type তৈরি করা হয়।
2. AddIntent.amount command-এর data বহন করে।
3. Actions map-এ AddIntent type-এর Action register করা হয়েছে।
4. CallbackAction intent object-এর amount পড়ে।
5. Actions.invoke() command dispatch করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – INTENT
================================================================================
Intent হলো user-এর semantic intention বা command-এর description। এটি নিজে
কোনো কাজ করে না। Actions widget সেই Intent type-এর জন্য registered Action
খুঁজে command execute করে। একই Intent keyboard, button বা accessibility
action থেকে trigger করা যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
abstract class Intent {
  const Intent();
}

- Intent একটি abstract const base class।
- Custom Intent class Intent extend করে এবং প্রয়োজনীয় command data নিজে define করে।
- Intent class নিজে immutable command data রাখার জন্য ব্যবহার করা যায়।

Action<T extends Intent>:
- invoke(T intent) → Object?
- isEnabled(T intent) → bool
- consumesKey(T intent) → bool

CallbackAction<T extends Intent>:
- onInvoke(T intent): command execute callback।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Intent: command description base class।
- Action<T>: command implementation।
- CallbackAction<T>: callback-based action।
- Actions: action lookup/dispatch widget।
- Shortcuts: keyboard activator-কে Intent-এ map করে।
- Actions.invoke(): Intent dispatch করে।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- Parameter-সহ Intent তৈরি করো।
- একই Intent keyboard shortcut ও button থেকে invoke করো।
- Action.isEnabled() override করে command availability control করো।
- UndoIntent/RedoIntent-এর মতো semantic command design করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- Intent
- Action<T>
- CallbackAction<T>
- ContextAction<T>
- Actions
- Shortcuts
- ShortcutActivator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. AddIntent(amount) তৈরি করো।
2. ResetIntent তৈরি করো।
3. Intent-এর মাধ্যমে counter reset করো।
4. একই Intent button ও keyboard shortcut থেকে invoke করো।
================================================================================
*/