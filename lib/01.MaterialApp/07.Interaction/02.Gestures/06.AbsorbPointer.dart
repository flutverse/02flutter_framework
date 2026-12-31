// File: 06.AbsorbPointer.dart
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
        title: const Text('06.AbsorbPointer Practice'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: AbsorbPointer(
          absorbing: true,
          child: ElevatedButton(
            onPressed: () => debugPrint('This callback is blocked by AbsorbPointer'),
            child: const Text('Absorbed'),
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- AbsorbPointer child subtree-এর pointer interaction-এর hit-testing behavior পরিবর্তন করে।
- উদাহরণে pointer event handling দেখানো হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – ABSORBPOINTER
================================================================================
AbsorbPointer নিজে pointer hit test-এ অংশ নিয়ে pointer event child-এর কাছে পৌঁছাতে বাধা দেয়। Child দৃশ্যমান থাকে, কিন্তু pointer interaction absorb হয়।

পার্থক্য:
- AbsorbPointer event নিজে absorb করে; child-এর কাছে পৌঁছাতে দেয় না।
- IgnorePointer নিজে hit testing ignore করে; নিচের/পেছনের উপযুক্ত target event পেতে পারে।
- MouseRegion mouse hover/enter/exit ও cursor নিয়ে কাজ করে; এটি tap recognizer নয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
AbsorbPointer({Key? key, bool absorbing = true, bool? ignoringSemantics, Widget? child})

প্রধান parameter:
- absorbing: true হলে child-এর pointer interaction বন্ধ হয়; false হলে স্বাভাবিক থাকে।
- ignoringSemantics: deprecated compatibility parameter; নতুন code-এ semantics control আলাদাভাবে বিবেচনা করুন।
- child: যে subtree-এর pointer event absorb করা হবে।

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
- AbsorbPointer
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
