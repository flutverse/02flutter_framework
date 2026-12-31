import 'package:material_ui/material_ui.dart';

void main() => runApp(const PopScopeLessonApp());

class PopScopeLessonApp extends StatelessWidget {
  const PopScopeLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: PopScopeHomePage(),
      );
}

class PopScopeHomePage extends StatefulWidget {
  const PopScopeHomePage({super.key});

  @override
  State<PopScopeHomePage> createState() => _PopScopeHomePageState();
}

class _PopScopeHomePageState extends State<PopScopeHomePage> {
  bool _allowPop = false;
  String _message = 'Back navigation is currently blocked';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PopScope')),
      body: PopScope<void>(
        canPop: _allowPop,
        onPopInvokedWithResult: (didPop, result) {
          if (!mounted) return;
          setState(() {
            _message = didPop
                ? 'Route was popped'
                : 'Pop was blocked. Enable it to leave this page.';
          });
        },
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(_message, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                SwitchListTile(
                  value: _allowPop,
                  onChanged: (value) => setState(() => _allowPop = value),
                  title: const Text('Allow route pop'),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const Scaffold(
                        body: Center(child: Text('Second page — use Back')),
                      ),
                    ),
                  ),
                  child: const Text('Open second page'),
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
PopScope দিয়ে route pop allow/block করা এবং pop callback-এর result দেখা যায়।
দ্বিতীয় page push করলে back navigation test করা যায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. canPop false হলে route pop prevent হয়।
2. canPop true হলে normal pop allow হয়।
3. onPopInvokedWithResult pop attempt-এর পরে callback দেয়।
4. didPop true হলে route pop হয়েছে; false হলে block হয়েছে।
5. Navigator.push দ্বিতীয় route তৈরি করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – POPSCOPE
================================================================================
PopScope route pop attempt observe ও control করে। Android system back,
Navigator.pop এবং applicable back gesture-এর সঙ্গে কাজ করে। এটি WillPopScope-এর
modern replacement; predictive back support-এর জন্য PopScope ব্যবহার করো।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
PopScope<T>({
  Key? key,
  required Widget child,
  bool canPop = true,
  void Function(bool didPop, T? result)? onPopInvokedWithResult,
})

- canPop: route pop allow/block করে।
- onPopInvokedWithResult: pop attempt-এর ফল জানায়।
- child: protected subtree।
- T: route result type।

📌 Deprecated legacy callback: onPopInvoked; নতুন code-এ
   onPopInvokedWithResult ব্যবহার করো।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Navigator.pop(): current route pop করে।
- Navigator.maybePop(): route pop সম্ভব কি না বিবেচনা করে।
- ModalRoute: current route information।
- Route.didPop(): route pop handling।
- BackButtonDispatcher: Router API back dispatch।
- WillPopScope: deprecated predecessor।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- Unsaved form data থাকলে confirmation dialog দেখিয়ে canPop update করো।
- didPop false হলে blocked message দেখাও।
- Nested Navigator-এর সঙ্গে PopScope behavior পরীক্ষা করো।
- Android predictive back gesture test করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- PopScope<T>
- Navigator
- ModalRoute<T>
- Route<T>
- MaterialPageRoute<T>
- BackButtonDispatcher
- WillPopScope (deprecated)

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. canPop false করে back press test করো।
2. Switch দিয়ে pop allow করো।
3. Unsaved changes confirmation flow তৈরি করো।
4. didPop/result callback log করো।
================================================================================
*/