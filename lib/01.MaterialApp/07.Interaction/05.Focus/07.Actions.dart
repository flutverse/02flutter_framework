import 'package:material_ui/material_ui.dart';

void main() => runApp(const ActionsLessonApp());

class ActionsLessonApp extends StatelessWidget {
  const ActionsLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: ActionsLessonPage(),
      );
}

class ActionsLessonPage extends StatefulWidget {
  const ActionsLessonPage({super.key});

  @override
  State<ActionsLessonPage> createState() => _ActionsLessonPageState();
}

class _ActionsLessonPageState extends State<ActionsLessonPage> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Actions')),
      body: Center(
        child: Actions(
          actions: <Type, Action<Intent>>{
            IncrementIntent: CallbackAction<IncrementIntent>(
              onInvoke: (intent) {
                setState(() => _count++);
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
                  onPressed: () => Actions.invoke(
                    context,
                    const IncrementIntent(),
                  ),
                  child: const Text('Run increment action'),
                ),
              ],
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
Actions widget-এর মধ্যে IncrementIntent-এর জন্য CallbackAction register করা
হয়েছে। Button Actions.invoke() দিয়ে সেই action চালায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. Actions actions map-এ Intent type অনুযায়ী Action register করে।
2. CallbackAction callback execute করে।
3. Actions.invoke(context, intent) matching action dispatch করে।
4. Builder Actions-এর descendant context দেয়।
5. setState counter update করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – ACTIONS
================================================================================
Actions keyboard shortcut, accessibility command বা অন্য UI event থেকে আসা
Intent-এর implementation resolve করে। এটি command pattern-এর Flutter
implementation-এর অংশ। Intent command কী বোঝায়; Action command কীভাবে execute
হবে তা নির্ধারণ করে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Actions({
  Key? key,
  required Map<Type, Action<Intent>> actions,
  ActionDispatcher? dispatcher,
  required Widget child,
})

- actions: Intent type থেকে Action mapping।
- dispatcher: action dispatch boundary configuration।
- child: action scope subtree।

Static APIs:
- Actions.invoke<T extends Intent>(BuildContext context, T intent) → Object?
- Actions.maybeInvoke<T extends Intent>(BuildContext context, T intent) → Object?
- Actions.find<T extends Intent>(BuildContext context, {T? intent}) → Action<T>
- Actions.maybeFind<T extends Intent>(BuildContext context, {T? intent}) → Action<T>?
- Actions.handler<T extends Intent>(BuildContext context, T intent) → VoidCallback?

CallbackAction<T extends Intent>({required Object? Function(T) onInvoke})

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Intent: semantic command।
- Action<T>: command implementation base class।
- CallbackAction<T>: callback-based implementation।
- ContextAction<T>: BuildContext-aware action।
- Shortcuts: key-to-intent mapping।
- Focus: keyboard focus scope।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- Custom Action subclass তৈরি করো।
- Actions.maybeInvoke() দিয়ে optional dispatch পরীক্ষা করো।
- Nested Actions scope-এ nearest matching action observe করো।
- Shortcut ছাড়া button/accessibility থেকে একই Intent invoke করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- Actions
- Action<T>
- CallbackAction<T>
- ContextAction<T>
- Intent
- Shortcuts
- Focus
- ShortcutActivator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Counter increment Action তৈরি করো।
2. ResetIntent ও ResetAction যোগ করো।
3. Actions.invoke() দিয়ে command dispatch করো।
4. Shortcuts widget-এর সঙ্গে Actions combine করো।
================================================================================
*/