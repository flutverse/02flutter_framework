// File: 04.FocusTraversalGroup.dart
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
        title: const Text('04.FocusTraversalGroup Practice'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: FocusTraversalGroup(
          policy: WidgetOrderTraversalPolicy(),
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
উদাহরণে দুটি TextField-কে FocusTraversalGroup subtree-র মধ্যে রাখা হয়েছে। Tab/Shift+Tab দিয়ে
focus movement পরীক্ষা করুন।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- FocusTraversalGroup descendant focusable widget-গুলোর keyboard traversal order-এর জন্য একটি policy group নির্ধারণ করে। উদাহরণে WidgetOrderTraversalPolicy ব্যবহার করা হয়েছে।
- Column-এর child order অনুযায়ী দুটি TextField তৈরি হয়েছে।
- Keyboard focus traversal দেখতে keyboard ব্যবহার করুন।

================================================================================
🇧🇩 3. LEARNING TOPIC – FOCUSTRAVERSALGROUP
================================================================================
FocusTraversalGroup descendant focusable widget-গুলোর keyboard traversal order-এর জন্য একটি policy group নির্ধারণ করে। উদাহরণে WidgetOrderTraversalPolicy ব্যবহার করা হয়েছে।

গুরুত্বপূর্ণ:
- Focus scope ও traversal group এক বিষয় নয়। FocusScope focus boundary/manager দেয়; FocusTraversalGroup traversal policy group করে।
- Focus traversal কেবল focusable ও traversable descendant-এর ক্ষেত্রে কাজ করে।
- TextField নিজেই focusable widget।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
FocusTraversalGroup({Key? key, FocusTraversalPolicy? policy, bool descendantsAreFocusable = true, bool descendantsAreTraversable = true, Widget? child})

প্রধান parameter:
- policy: group-এর focus traversal order নির্ধারণ করে।
- descendantsAreFocusable: descendant widget focus নিতে পারবে কি না।
- descendantsAreTraversable: Tab traversal-এ descendant-রা অন্তর্ভুক্ত হবে কি না।
- child: traversal group-এর subtree।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- FocusTraversalPolicy: traversal algorithm-এর base class।
- WidgetOrderTraversalPolicy: widget tree order অনুযায়ী traversal।
- ReadingOrderTraversalPolicy: reading order অনুযায়ী traversal।
- OrderedTraversalPolicy: FocusTraversalOrder-এর explicit order ব্যবহার করে।
- FocusTraversalOrder: descendant-এর traversal order নির্দিষ্ট করে।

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
- FocusTraversalGroup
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
