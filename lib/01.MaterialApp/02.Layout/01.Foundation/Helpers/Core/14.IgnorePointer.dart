import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const IgnorePointerPracticeApp());

class IgnorePointerPracticeApp extends StatelessWidget {
  const IgnorePointerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: IgnorePointerPage(),
    );
  }
}

class IgnorePointerPage extends StatefulWidget {
  const IgnorePointerPage({super.key});

  @override
  State<IgnorePointerPage> createState() => _IgnorePointerPageState();
}

class _IgnorePointerPageState extends State<IgnorePointerPage> {
  bool ignoring = true;
  int tapCount = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('IgnorePointer Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IgnorePointer(
              ignoring: ignoring,
              child: ElevatedButton(
                onPressed: () {
                  setState(() => tapCount++);
                },
                child: Text('Tap count: $tapCount'),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() => ignoring = !ignoring);
              },
              child: Text(ignoring ? 'Enable pointer' : 'Ignore pointer'),
            ),
          ],
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. IgnorePointerPage একটি StatefulWidget; ignoring ও tapCount state রাখে।
2. IgnorePointer-এর ignoring property true হলে child pointer hit testing-এ
   অংশ নেয় না।
3. Child ElevatedButton দৃশ্যমান থাকে, কিন্তু pointer tap পায় না।
4. বাইরের button দিয়ে ignoring false করলে child আবার pointer event পায়।
5. IgnorePointer child-এর layout বা painting বন্ধ করে না।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – IGNOREPOINTER
================================================================================

📌 IgnorePointer-এর কাজ:
   - Child subtree-কে pointer hit testing থেকে বাদ দেয়।
   - ignoring true হলে child tap, click, drag-এর মতো pointer interaction পায় না।
   - Child layout ও paint হয়; তাই এটি child-কে hide বা remove করে না।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. IgnorePointer একটি SingleChildRenderObjectWidget।
   2. ignoring-এর default true।
   3. child optional।
   4. ignoring false হলে child স্বাভাবিকভাবে pointer event পায়।
   5. Default semantics behavior pointer-related semantic actions বাদ দেয়; অন্য
      semantic information বজায় থাকতে পারে।
   6. ignoringSemantics parameter deprecated; নতুন code-এ ExcludeSemantics
      দিয়ে semantics আলাদাভাবে নিয়ন্ত্রণ করো।

📌 IgnorePointer ও AbsorbPointer:
   - IgnorePointer hit test-এ false ফেরত দিয়ে pointer event নিজের child-এর জন্য
     ignore করে; ফলে নিচের স্তরের widget event পেতে পারে।
   - AbsorbPointer নিজে hit test-এ event absorb করে; child event পায় না এবং
     pointer event নিচের widget-এও পৌঁছায় না।

📌 শেখার লক্ষ্য:
   - Child pointer interaction enable/disable করা।
   - IgnorePointer ও AbsorbPointer-এর পার্থক্য বোঝা।
   - Visibility এবং pointer handling আলাদা করে বোঝা।
   - Semantics-এর উপর IgnorePointer-এর প্রভাব বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – IGNOREPOINTER
================================================================================

IgnorePointer({
  Key? key,
  bool ignoring = true,
  @Deprecated('Use ExcludeSemantics instead.') bool? ignoringSemantics,
  Widget? child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. ignoring
   - Type: bool
   - Default: true
   - true হলে child subtree pointer hit testing ignore করে।

3. ignoringSemantics
   - Type: bool?
   - Deprecated: true
   - পুরোনো semantics behavior নিয়ন্ত্রণ করত।
   - নতুন code-এ semantics প্রয়োজন অনুযায়ী ExcludeSemantics ব্যবহার করো।

4. child
   - Type: Widget?
   - Default: null
   - যে widget subtree-এর pointer events ignore করা হবে।

================================================================================
🇧🇩 4.1 ABSORBPOINTER – RELATED POINTER API
================================================================================

AbsorbPointer({
  Key? key,
  bool absorbing = true,
  Widget? child,
})

📌 absorbing true হলে:
   - Child pointer event পায় না।
   - AbsorbPointer hit test-এ event absorb করে।
   - নিচের widget-এ pointer event যেতে বাধা দেয়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. AbsorbPointer
   - Pointer event child-এর কাছে যেতে দেয় না এবং নিজে event absorb করে।

2. ExcludeSemantics
   - Child subtree-এর semantics accessibility tree থেকে বাদ দেয়।

3. Listener
   - Raw pointer events observe করতে দেয়।

4. GestureDetector
   - Tap, drag ও অন্যান্য gesture recognize করে।

5. IgnoreFocus
   - Focus traversal ও focus interaction নিয়ন্ত্রণ করে।

6. Visibility
   - Child show/hide করে; pointer handling-এর চেয়ে broader behavior।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Ignore all pointer events

IgnorePointer(
  ignoring: true,
  child: ElevatedButton(
    onPressed: () {},
    child: const Text('Disabled by IgnorePointer'),
  ),
);

📌 B. Allow pointer events

IgnorePointer(
  ignoring: false,
  child: ElevatedButton(
    onPressed: () {},
    child: const Text('Enabled'),
  ),
);

📌 C. Absorb pointer events

AbsorbPointer(
  absorbing: true,
  child: ElevatedButton(
    onPressed: () {},
    child: const Text('Absorbed'),
  ),
);

📌 D. Exclude semantics separately

ExcludeSemantics(
  excluding: true,
  child: const Text('Hidden from semantics'),
);

📌 E. IgnorePointer over a region

Stack(
  children: [
    const ColoredBox(
      color: Colors.teal,
      child: SizedBox(width: 240, height: 120),
    ),
    IgnorePointer(
      child: Container(
        width: 240,
        height: 120,
        alignment: Alignment.center,
        child: const Text('Pointer passes through'),
      ),
    ),
  ],
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- IgnorePointer
- RenderIgnorePointer
- AbsorbPointer
- RenderAbsorbPointer
- ExcludeSemantics
- Listener
- GestureDetector
- ExcludeFocus
- Visibility

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Disable an ElevatedButton using IgnorePointer.
2. Toggle ignoring using a separate button.
3. Compare IgnorePointer and AbsorbPointer in a Stack.
4. Verify that IgnorePointer child remains visible.
5. Use ExcludeSemantics to control accessibility separately.
6. Place GestureDetector inside IgnorePointer and test tap behavior.
7. Compare IgnorePointer with Visibility.
8. Observe pointer behavior when ignoring changes dynamically.

================================================================================
*/
