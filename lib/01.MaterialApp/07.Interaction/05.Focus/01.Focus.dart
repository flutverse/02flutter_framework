import 'package:material_ui/material_ui.dart';

void main() => runApp(const FocusLessonApp());

class FocusLessonApp extends StatelessWidget {
  const FocusLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: FocusLessonPage(),
      );
}

class FocusLessonPage extends StatefulWidget {
  const FocusLessonPage({super.key});

  @override
  State<FocusLessonPage> createState() => _FocusLessonPageState();
}

class _FocusLessonPageState extends State<FocusLessonPage> {
  bool _hasFocus = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Focus Widget')),
      body: Center(
        child: Focus(
          autofocus: true,
          onFocusChange: (hasFocus) => setState(() => _hasFocus = hasFocus),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: _hasFocus ? Colors.teal.shade100 : Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(_hasFocus ? 'Focused' : 'Not focused'),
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
Focus widget-এর onFocusChange callback দিয়ে focus state দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. Focus একটি widget subtree-এর keyboard focus behavior configure করে।
2. autofocus true হলে initial focus request করে।
3. onFocusChange focus পাওয়া/হারানোর সময় bool value দেয়।
4. setState UI-তে focus state reflect করে।
5. Focus widget child-এর layout নিজে পরিবর্তন করে না।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – FOCUS
================================================================================
Focus keyboard focus tree-এর একটি node তৈরি/ব্যবহার করে। এটি key event,
focus traversal ও focus notification-এর জন্য ব্যবহৃত হয়। TextField নিজেও
focusable; custom widget-কে focusable করতে Focus ব্যবহার করা যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Focus({
  Key? key,
  FocusNode? focusNode,
  FocusScopeNode? parentNode,
  bool autofocus = false,
  bool? canRequestFocus,
  bool? skipTraversal,
  bool includeSemantics = true,
  ValueChanged<bool>? onFocusChange,
  bool descendantsAreFocusable = true,
  bool descendantsAreTraversable = true,
  Widget? child,
})

- focusNode: external FocusNode; দিলে lifecycle owner manage করবে।
- autofocus: initial focus request।
- canRequestFocus: focus request allow করবে কি না।
- skipTraversal: traversal এড়িয়ে যাবে কি না।
- onFocusChange: focus state callback।
- child: focus subtree।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- FocusNode: focus node controller।
- FocusScope: focus group boundary।
- FocusTraversalGroup: traversal policy group।
- FocusManager: global focus manager।
- Focus.of(context): nearest FocusNode access।
- FocusScope.of(context): nearest FocusScopeNode access।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- autofocus false করে requestFocus() ব্যবহার করো।
- canRequestFocus false করে behavior পরীক্ষা করো।
- skipTraversal true দিয়ে Tab traversal থেকে বাদ দাও।
- TextField-এর focus state observe করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- Focus
- FocusNode
- FocusScope
- FocusScopeNode
- FocusManager
- FocusTraversalGroup
- FocusTraversalPolicy

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Focus state অনুযায়ী border color পরিবর্তন করো।
2. Button দিয়ে focus request করো।
3. Focus হারালে message update করো।
4. canRequestFocus ও skipTraversal compare করো।
================================================================================
*/