// File: 05.MouseRegion.dart
import 'package:flutter/material.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    home: Scaffold(
      appBar: AppBar(
        title: const Text('05.MouseRegion Practice'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (event) => debugPrint('Mouse entered'),
          onExit: (event) => debugPrint('Mouse exited'),
          onHover: (event) => debugPrint('Mouse position: ${event.localPosition}'),
          child: const Padding(
            padding: EdgeInsets.all(24),
            child: Text('Hover me'),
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
- MouseRegion child subtree-এর pointer interaction-এর hit-testing behavior পরিবর্তন করে।
- উদাহরণে mouse cursor ও hover callback দেখানো হয়েছে।

================================================================================
🇧🇩 3. LEARNING TOPIC – MOUSEREGION
================================================================================
MouseRegion mouse hover, enter, exit এবং cursor state observe/control করে। এটি touch gesture-এর বিকল্প নয়।

পার্থক্য:
- AbsorbPointer event নিজে absorb করে; child-এর কাছে পৌঁছাতে দেয় না।
- IgnorePointer নিজে hit testing ignore করে; নিচের/পেছনের উপযুক্ত target event পেতে পারে।
- MouseRegion mouse hover/enter/exit ও cursor নিয়ে কাজ করে; এটি tap recognizer নয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
MouseRegion({Key? key, MouseCursor cursor = MouseCursor.defer, bool opaque = true, bool? hitTestBehavior, ValueChanged<PointerEnterEvent>? onEnter, ValueChanged<PointerHoverEvent>? onHover, ValueChanged<PointerExitEvent>? onExit, bool? hitTestBehavior, Widget? child})

প্রধান parameter:
- cursor: pointer-এর উপর mouse থাকলে কোন cursor দেখাবে।
- opaque: mouse event-এর hit testing-এ region-টি opaque হবে কি না।
- onEnter/onHover/onExit: mouse region-এ প্রবেশ, অবস্থান ও বের হওয়ার callback।
- child: যে widget-এর bounds-এ mouse region কাজ করবে।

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
- MouseRegion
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
