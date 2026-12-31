import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const VisibilityPracticeApp());

class VisibilityPracticeApp extends StatelessWidget {
  const VisibilityPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: VisibilityPage(),
    );
  }
}

class VisibilityPage extends StatefulWidget {
  const VisibilityPage({super.key});

  @override
  State<VisibilityPage> createState() => _VisibilityPageState();
}

class _VisibilityPageState extends State<VisibilityPage> {
  bool isVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Visibility Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Visibility(
              visible: isVisible,
              replacement: const Text('Content is hidden'),
              child: const Text('Visible content'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() => isVisible = !isVisible);
              },
              child: Text(isVisible ? 'Hide' : 'Show'),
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

1. VisibilityPage একটি StatefulWidget; isVisible boolean state রাখে।
2. Visibility-এর visible property-তে isVisible দেওয়া হয়েছে।
3. visible true হলে child দেখানো হয়।
4. visible false হলে replacement widget দেখানো হয়।
5. ElevatedButton চাপলে setState() isVisible toggle করে।
6. Visibility নিজে StatelessWidget; parent থেকে visible value পায়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – VISIBILITY
================================================================================

📌 Visibility-এর কাজ:
   - visible boolean অনুযায়ী child দেখায় অথবা লুকায়।
   - Default behavior-এ child hidden হলে replacement widget ব্যবহার হয়।
   - Default replacement হলো const SizedBox.shrink(), তাই child-এর জায়গা থাকে না।

📌 Maintain options-এর dependency:
   - maintainState true হলে hidden অবস্থায় child State বজায় থাকে।
   - maintainAnimation true করতে maintainState true হতে হবে।
   - maintainSize true করতে maintainAnimation ও maintainState true হতে হবে।
   - maintainSemantics এবং maintainInteractivity true করতে maintainSize true হতে হবে।
   - maintainFocusability true করতে maintainState true হতে হবে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. Visibility একটি StatelessWidget।
   2. child required; visible-এর default true।
   3. replacement-এর default const SizedBox.shrink()।
   4. maintainState false হলে hidden child subtree dispose হতে পারে।
   5. maintainSize true হলে hidden অবস্থাতেও layout space বজায় থাকে।
   6. maintainSemantics accessibility tree-তে hidden child-এর semantics রাখে।
   7. maintainInteractivity true হলে hidden child-এ interaction পৌঁছাতে পারে।
   8. maintainFocusability hidden child-এর focus behavior নিয়ন্ত্রণ করে।
   9. visible toggle করাই সাধারণত পরিবর্তনশীল রাখা উচিত; maintain flags dynamically
      পরিবর্তন করলে subtree rebuild ও state loss হতে পারে।

📌 শেখার লক্ষ্য:
   - visible ও replacement ব্যবহার করা।
   - maintainState, maintainAnimation ও maintainSize-এর পার্থক্য বোঝা।
   - Accessibility ও interaction flags-এর প্রভাব বোঝা।
   - Visibility, Offstage ও Opacity-এর পার্থক্য চিহ্নিত করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – VISIBILITY
================================================================================

Visibility({
  Key? key,
  required Widget child,
  Widget replacement = const SizedBox.shrink(),
  bool visible = true,
  bool maintainState = false,
  bool maintainAnimation = false,
  bool maintainSize = false,
  bool maintainSemantics = false,
  bool maintainInteractivity = false,
  bool maintainFocusability = false,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. child
   - Type: Widget
   - Required: Yes
   - যে widget দেখানো বা লুকানো হবে।

3. replacement
   - Type: Widget
   - Default: const SizedBox.shrink()
   - visible false এবং maintain flags disabled হলে child-এর বদলে দেখানো হয়।

4. visible
   - Type: bool
   - Default: true
   - Child দৃশ্যমান হবে কি না নির্ধারণ করে।

5. maintainState
   - Type: bool
   - Default: false
   - Hidden child subtree-এর State বজায় রাখে।

6. maintainAnimation
   - Type: bool
   - Default: false
   - Hidden অবস্থায় child subtree-এর animation চালু রাখে।
   - maintainState true হওয়া প্রয়োজন।

7. maintainSize
   - Type: bool
   - Default: false
   - Hidden অবস্থায় child-এর layout space বজায় রাখে।
   - maintainAnimation ও maintainState true হওয়া প্রয়োজন।

8. maintainSemantics
   - Type: bool
   - Default: false
   - Hidden child-এর semantics বজায় রাখে।
   - maintainSize true হওয়া প্রয়োজন।

9. maintainInteractivity
   - Type: bool
   - Default: false
   - Hidden child-এ interaction পৌঁছাতে দেয়।
   - maintainSize true হওয়া প্রয়োজন।

10. maintainFocusability
    - Type: bool
    - Default: false
    - Hidden child focus গ্রহণ করতে পারবে কি না নিয়ন্ত্রণ করে।
    - maintainState true হওয়া প্রয়োজন।

📌 Visibility.maintain constructor:

Visibility.maintain({
  Key? key,
  required Widget child,
  bool visible = true,
})

   - সব maintain flags true করে।
   - replacement const SizedBox.shrink() থাকে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Offstage
   - Child-কে layout ও paint থেকে সরায়, কিন্তু subtree tree-তে রাখতে পারে।

2. TickerMode
   - Subtree-এর ticker-driven animation enable/disable করে।

3. Opacity
   - Child paint করে কিন্তু opacity দিয়ে দৃশ্যমানতা নিয়ন্ত্রণ করে।

4. AnimatedOpacity
   - Opacity পরিবর্তন animate করে।

5. IgnorePointer
   - Child-এর pointer interaction বন্ধ করে।

6. ExcludeSemantics
   - Child-এর semantics accessibility tree থেকে বাদ দেয়।

7. SliverVisibility
   - Sliver-based scroll layout-এর জন্য Visibility-এর সমতুল্য widget।

8. Visibility.of(context)
   - Ancestor Visibility widget-এর effective visibility state জানায়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Custom replacement

Visibility(
  visible: false,
  replacement: const Text('Not available'),
  child: const Text('Secret content'),
);

📌 B. Maintain state

Visibility(
  visible: isVisible,
  maintainState: true,
  child: const MyStatefulWidget(),
);

📌 C. Maintain animation

Visibility(
  visible: isVisible,
  maintainState: true,
  maintainAnimation: true,
  child: const MyAnimatedWidget(),
);

📌 D. Maintain size

Visibility(
  visible: isVisible,
  maintainState: true,
  maintainAnimation: true,
  maintainSize: true,
  child: const Text('Space remains when hidden'),
);

📌 E. Maintain semantics and interactivity

Visibility(
  visible: isVisible,
  maintainState: true,
  maintainAnimation: true,
  maintainSize: true,
  maintainSemantics: true,
  maintainInteractivity: true,
  child: const Text('Hidden but interactive and semantic'),
);

📌 F. Visibility.maintain

Visibility.maintain(
  visible: isVisible,
  child: const MyStatefulWidget(),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Visibility
- Offstage
- TickerMode
- Opacity
- AnimatedOpacity
- IgnorePointer
- ExcludeSemantics
- SliverVisibility
- SizedBox
- StatefulWidget

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Toggle a Text widget using Visibility.visible.
2. Display a custom replacement widget when hidden.
3. Compare default behavior with maintainState: true.
4. Test maintainAnimation with an animated child.
5. Use maintainSize and observe whether layout space remains.
6. Explore maintainSemantics and maintainInteractivity.
7. Compare Visibility with Offstage and Opacity.
8. Use Visibility.maintain() and compare it with the regular constructor.
9. Avoid changing maintain flags dynamically; toggle only visible.

================================================================================
*/
