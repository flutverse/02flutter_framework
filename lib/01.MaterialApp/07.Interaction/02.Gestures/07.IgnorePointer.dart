// File: 07.IgnorePointer.dart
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
        title: const Text('07.IgnorePointer Practice'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: IgnorePointer(
          ignoring: true,
          child: ElevatedButton(onPressed: () => debugPrint('This callback is ignored by IgnorePointer'), child: const Text('Ignored')),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- IgnorePointer child subtree-এর pointer interaction-এর hit-testing behavior পরিবর্তন করে।
- উদাহরণে pointer event handling দেখানো হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – IGNOREPOINTER
================================================================================
IgnorePointer নিজে hit testing থেকে সরে দাঁড়ায়, ফলে pointer event তার child subtree-তে পৌঁছায় না; পেছনের sibling/অন্য hit-test target event পেতে পারে।

পার্থক্য:
- AbsorbPointer event নিজে absorb করে; child-এর কাছে পৌঁছাতে দেয় না।
- IgnorePointer নিজে hit testing ignore করে; নিচের/পেছনের উপযুক্ত target event পেতে পারে।
- MouseRegion mouse hover/enter/exit ও cursor নিয়ে কাজ করে; এটি tap recognizer নয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
IgnorePointer({Key? key, bool ignoring = true, bool? ignoringSemantics, Widget? child})

প্রধান parameter:
- ignoring: true হলে child subtree pointer hit testing উপেক্ষা করে।
- ignoringSemantics: deprecated compatibility parameter; semantics behavior-এর জন্য বর্তমান SDK guidance অনুসরণ করুন।
- child: যে subtree-এর pointer hit testing উপেক্ষা করবে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- HitTestBehavior: pointer hit-test policy।
- PointerEvent: pointer event-এর তথ্য।
- GestureDetector: tap/drag/long-press-এর মতো gesture শনাক্ত করে।
- Listener: raw pointer event observe করে।
- MouseCursor: mouse pointer-এর visual cursor type।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
1. Boolean parameter true/false করে interaction তুলনা করুন।
2. Nested widget-এর মধ্যে pointer event কোন স্তরে পৌঁছায় পরীক্ষা করুন।
3. MouseRegion-এ cursor ও hover callback পরিবর্তন করে দেখুন।
4. Disabled/loading UI তৈরিতে pointer interaction বন্ধ করার উপযুক্ত পদ্ধতি বেছে নিন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- IgnorePointer
- PointerEvent
- HitTestBehavior
- GestureDetector
- Listener
- MouseCursor

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Child button-এর interaction বন্ধ ও চালু করে দেখুন।
2. AbsorbPointer এবং IgnorePointer-এর পার্থক্য একটি nested example-এ প্রমাণ করুন।
3. MouseRegion দিয়ে hover করলে cursor পরিবর্তন করুন।
4. Accessibility semantics অক্ষুণ্ণ রেখে disabled state তৈরি করুন।

================================================================================
*/
