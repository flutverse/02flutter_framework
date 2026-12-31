// File: 03.FocusScope.dart
import 'package:material_ui/material_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    home: Scaffold(
      appBar: AppBar(
        title: const Text('03.FocusScope Practice'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: FocusScope(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [TextField(), TextField()],
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
উদাহরণে দুটি TextField-কে FocusScope subtree-র মধ্যে রাখা হয়েছে। Tab/Shift+Tab দিয়ে
focus movement পরীক্ষা করুন।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- FocusScope subtree-র জন্য আলাদা focus scope তৈরি করে; scope-এর মধ্যে focus traversal সীমাবদ্ধ ও পরিচালিত হয়।
- Column-এর child order অনুযায়ী দুটি TextField তৈরি হয়েছে।
- Keyboard focus traversal দেখতে keyboard ব্যবহার করুন।

================================================================================
🇧🇩 3. LEARNING TOPIC – FOCUSSCOPE
================================================================================
FocusScope subtree-র জন্য আলাদা focus scope তৈরি করে; scope-এর মধ্যে focus traversal সীমাবদ্ধ ও পরিচালিত হয়।

গুরুত্বপূর্ণ:
- Focus scope ও traversal group এক বিষয় নয়। FocusScope focus boundary/manager দেয়; FocusTraversalGroup traversal policy group করে।
- Focus traversal কেবল focusable ও traversable descendant-এর ক্ষেত্রে কাজ করে।
- TextField নিজেই focusable widget।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
FocusScope({Key? key, FocusScopeNode? node, bool autofocus = false, ValueChanged<bool>? onFocusChange, bool includeSemantics = true, Widget? child})

প্রধান parameter:
- node: external FocusScopeNode; তৈরি করলে owner-কে dispose করতে হবে।
- autofocus: scope-এর মধ্যে initial focus request করে।
- onFocusChange: scope focus পেলে/হারালে callback।
- child: scope-এর focusable subtree।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- FocusScope.of(context): nearest FocusScopeNode দেয়।
- FocusScopeNode: scope-level focus controller।
- FocusNode: individual focus node।
- FocusTraversalGroup: traversal order policy group।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
1. দুটি TextField-এ Tab ও Shift+Tab ব্যবহার করে focus order পর্যবেক্ষণ করুন।
2. আলাদা policy দিয়ে traversal order তুলনা করুন।
3. FocusNode.requestFocus() দিয়ে নির্দিষ্ট field-এ focus নিন।
4. canRequestFocus ও skipTraversal-এর প্রভাব পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- FocusScope
- FocusNode
- FocusManager
- FocusTraversalPolicy
- TextField
- FocusTraversalOrder

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. তিনটি TextField যোগ করে traversal order পরীক্ষা করুন।
2. একটি field-কে traversal থেকে বাদ দিন।
3. Custom FocusTraversalPolicy প্রয়োগ করুন।
4. Nested focus scope/group তৈরি করে আচরণ তুলনা করুন।
================================================================================
*/
