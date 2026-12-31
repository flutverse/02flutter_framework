import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const OffstagePracticeApp());

class OffstagePracticeApp extends StatelessWidget {
  const OffstagePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OffstagePage(),
    );
  }
}

class OffstagePage extends StatefulWidget {
  const OffstagePage({super.key});

  @override
  State<OffstagePage> createState() => _OffstagePageState();
}

class _OffstagePageState extends State<OffstagePage> {
  bool isOffstage = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Offstage Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Offstage(
              offstage: isOffstage,
              child: Container(
                width: 180,
                height: 80,
                color: Colors.teal.shade100,
                alignment: Alignment.center,
                child: const Text('Offstage child'),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() => isOffstage = !isOffstage);
              },
              child: Text(isOffstage ? 'Show' : 'Hide'),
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

1. OffstagePage একটি StatefulWidget; isOffstage boolean state রাখে।
2. Offstage-এর offstage property-তে isOffstage দেওয়া হয়েছে।
3. offstage false হলে child স্বাভাবিকভাবে দেখা যায়।
4. offstage true হলে child paint ও hit testing থেকে বাদ যায়।
5. Offstage child layout করা হলেও parent-এর কাছে Offstage widget zero size দেয়।
6. Button চাপলে setState() isOffstage toggle করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – OFFSTAGE
================================================================================

📌 Offstage-এর কাজ:
   - Child-কে widget tree-তে রেখে screen-এ paint না করে offstage রাখে।
   - offstage true হলে child layout হয়, কিন্তু paint ও hit testing হয় না।
   - Offstage নিজে parent layout-এ zero size report করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. Offstage একটি SingleChildRenderObjectWidget।
   2. offstage-এর default true।
   3. child optional।
   4. Offstage child layout হয়; তাই child-এর size measure করা সম্ভব।
   5. Offstage child focus পেতে পারে এবং keyboard input গ্রহণ করতে পারে।
   6. Child-এর animation/ticker স্বয়ংক্রিয়ভাবে বন্ধ হয় না।
   7. Animation বন্ধ করতে প্রয়োজনে TickerMode ব্যবহার করো।
   8. Offstage hidden child-এর State বজায় রাখে, কারণ child subtree tree-তে থাকে।

📌 Offstage ও Visibility:
   - Offstage true হলে child layout করা হয়, কিন্তু paint করা হয় না; parent-এ
     zero size report করে।
   - Visibility default mode-এ hidden child-এর বদলে replacement দেখায় এবং
     child subtree dispose হতে পারে।
   - Visibility.maintain state/size/animation ইত্যাদি বজায় রাখার option দেয়।

📌 শেখার লক্ষ্য:
   - Child-কে tree-তে রেখে লুকানো।
   - Offstage ও Visibility-এর পার্থক্য বোঝা।
   - Hidden child-এর focus ও animation behavior বোঝা।
   - TickerMode-এর সঙ্গে Offstage ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – OFFSTAGE
================================================================================

Offstage({
  Key? key,
  bool offstage = true,
  Widget? child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণে ব্যবহৃত হয়।

2. offstage
   - Type: bool
   - Default: true
   - true হলে child paint ও hit testing থেকে বাদ যায়।
   - false হলে child স্বাভাবিকভাবে layout ও paint হয়।

3. child
   - Type: Widget?
   - Default: null
   - যে widget-কে offstage রাখা হবে।

================================================================================
🇧🇩 4.1 TICKERMODE – RELATED ANIMATION API
================================================================================

TickerMode({
  Key? key,
  required bool enabled,
  Widget? child,
})

📌 enabled false হলে subtree-এর ticker-driven animation mute হয়।
📌 Offstage নিজে animation stop করে না; animated child লুকিয়ে animation বন্ধ
   করতে চাইলে Offstage-এর সঙ্গে TickerMode ব্যবহার করা যায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Visibility
   - Child দেখানো/লুকানো এবং state, size, semantics ও interactivity maintain
     করার option দেয়।

2. TickerMode
   - Subtree-এর ticker-driven animation enable/disable করে।

3. Opacity
   - Child paint করে opacity কমায়; opacity zero হলেও layout space থাকে।

4. IgnorePointer
   - Child-এর pointer interaction বন্ধ করে।

5. LayoutBuilder
   - Parent constraints অনুযায়ী child-এর layout সিদ্ধান্ত নিতে সাহায্য করে।

6. RenderOffstage
   - Offstage widget-এর underlying render object।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic Offstage

Offstage(
  offstage: true,
  child: const Text('Hidden child'),
);

📌 B. Keep child in tree

Offstage(
  offstage: isHidden,
  child: const MyStatefulWidget(),
);

📌 C. Measure a child while offstage

Offstage(
  offstage: true,
  child: SizedBox(
    width: 200,
    height: 100,
    child: const ColoredBox(color: Colors.teal),
  ),
);

📌 D. Stop ticker-driven animation while offstage

TickerMode(
  enabled: !isHidden,
  child: Offstage(
    offstage: isHidden,
    child: const MyAnimatedWidget(),
  ),
);

📌 E. Compare with Visibility

Visibility(
  visible: !isHidden,
  maintainState: true,
  child: const MyStatefulWidget(),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Offstage
- RenderOffstage
- Visibility
- TickerMode
- Opacity
- IgnorePointer
- LayoutBuilder
- StatefulWidget
- AnimationController

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Toggle Offstage.offstage using a button.
2. Observe whether the hidden child still occupies parent layout space.
3. Use Offstage to keep a StatefulWidget in the tree.
4. Compare Offstage with Visibility.
5. Place an animated widget inside Offstage and observe its animation.
6. Combine Offstage with TickerMode to mute animations.
7. Test keyboard focus behavior while the child is offstage.
8. Use Offstage to measure a child's size.

================================================================================
*/
