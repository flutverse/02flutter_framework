import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const WidgetTreePracticeApp());

class WidgetTreePracticeApp extends StatelessWidget {
  const WidgetTreePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Widget Tree Practice'),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.account_circle, size: 64),
                const SizedBox(height: 12),
                const Text(
                  'Widget Tree',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Example button tapped')),
                  ),
                  child: const Text('Example button'),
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
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. runApp() root widget হিসেবে WidgetTreePracticeApp বসায়।
2. WidgetTreePracticeApp হলো MaterialApp-এর parent।
3. MaterialApp-এর home property-তে Scaffold child হিসেবে থাকে।
4. Scaffold-এর appBar ও body আলাদা child branches তৈরি করে।
5. body branch-এ Center → Padding → Column → Icon/Text/Button hierarchy তৈরি হয়েছে।
6. প্রতিটি widget parent-child relationship-এর মাধ্যমে UI configuration tree গঠন করে।
7. build() method widget tree-এর নতুন configuration তৈরি করে; Flutter প্রয়োজন অনুযায়ী
   Element tree update করে।

📌 এই example-এর Widget Tree:

WidgetTreePracticeApp
└── MaterialApp
    └── Scaffold
        ├── AppBar
        │   └── Text
        └── Center
            └── Padding
                └── Column
                    ├── Icon
                    ├── SizedBox
                    ├── Text
                    ├── SizedBox
                    └── FilledButton
                        └── Text

================================================================================
🇧🇩 3. LEARNING TOPIC – WIDGET TREE
================================================================================

📌 Widget Tree কী?
   - Flutter UI-এর Widget objects-এর parent-child hierarchy।
   - প্রতিটি Widget immutable configuration object।
   - Parent widget child/children-এর মাধ্যমে UI composition তৈরি করে।
   - Widget Tree হলো Flutter-এর declarative UI structure।

📌 Widget Tree-এর কাজ:
   1. UI structure describe করা।
   2. Parent থেকে child-এ configuration/context সরবরাহ করা।
   3. Layout, painting, interaction ও semantics-এর প্রয়োজনীয় widget composition তৈরি করা।
   4. build() থেকে নতুন configuration তৈরি হলে framework-কে UI update করতে সাহায্য করা।

📌 Widget Tree vs Element Tree vs Render Tree:
   - Widget Tree: কী UI configuration চাই, তা describe করে।
   - Element Tree: Widget-এর mounted instance ও lifecycle ধরে রাখে; State-এর সঙ্গে সম্পর্কিত।
   - Render Tree: Layout, painting ও hit testing-এর কাজ করে।

📌 Important:
   - Widget Tree-এর প্রতিটি Widget-এর জন্য সবসময় আলাদা RenderObject থাকে না।
   - StatelessWidget/StatefulWidget সাধারণত RenderObject তৈরি করে না; তারা অন্য widget তৈরি করে।
   - RenderObjectWidget Element tree-তে RenderObject তৈরি/আপডেট করে।
   - Widget immutable; update হলে নতুন Widget configuration তৈরি হয়।
   - Key widget identity matching-এ framework-কে সাহায্য করে।

📌 শেখার লক্ষ্য:
   - Parent-child hierarchy পড়তে পারা।
   - build() method-এর কাজ বোঝা।
   - Widget, Element ও RenderObject-এর পার্থক্য বোঝা।
   - Key ও widget identity-এর প্রাথমিক ধারণা তৈরি করা।

================================================================================
🇧🇩 4. WIDGET TREE – CORE CONCEPTS
================================================================================

1. Root Widget
   - runApp() যে root Widget গ্রহণ করে।
   - সাধারণত MaterialApp, CupertinoApp বা WidgetsApp।

2. Parent Widget
   - অন্য widget-কে child/children হিসেবে ধারণ করে।

3. Child Widget
   - Parent widget-এর child বা children property-তে দেওয়া widget।

4. build(BuildContext context)
   - Widget-এর UI configuration তৈরি করে।
   - StatelessWidget ও State-এর build method নতুন Widget subtree return করে।

5. Immutable Widget
   - Widget-এর fields সাধারণত final।
   - State পরিবর্তন হলে নতুন Widget configuration তৈরি হয়।

6. Key
   - Widget identity ও Element matching-এ সাহায্য করে।
   - ValueKey, ObjectKey, UniqueKey ও GlobalKey common examples।

7. BuildContext
   - Element tree-তে widget-এর অবস্থান নির্দেশ করে।
   - Inherited configuration/access API ব্যবহার করতে সাহায্য করে।

================================================================================
🇧🇩 4.1 WIDGET CATEGORIES IN THE TREE
================================================================================

1. StatelessWidget
   - নিজস্ব mutable State object নেই।
   - build() দিয়ে UI configuration তৈরি করে।

2. StatefulWidget
   - আলাদা State object-এর সঙ্গে যুক্ত।
   - State পরিবর্তনে framework নতুন widget configuration build করে।

3. InheritedWidget
   - Descendant subtree-তে data/configuration সরবরাহ করে।

4. RenderObjectWidget
   - RenderObject create/update করার configuration দেয়।

5. ProxyWidget
   - Child widget wrap করে এবং configuration pass-through/modify করতে পারে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Widget
   - Flutter UI-এর immutable configuration base class।

2. StatelessWidget
   - Stateless UI configuration তৈরি করে।

3. StatefulWidget
   - State object-এর সঙ্গে যুক্ত widget।

4. State
   - StatefulWidget-এর mutable state ও lifecycle পরিচালনা করে।

5. Element
   - Widget configuration-এর mounted instance; tree lifecycle পরিচালনা করে।

6. BuildContext
   - Element tree-তে widget-এর location handle।

7. RenderObjectWidget
   - RenderObject তৈরি/আপডেটের configuration class।

8. RenderObject
   - Layout, paint ও hit-test behavior পরিচালনা করে।

9. Key
   - Widget identity matching-এর base class।

10. runApp()
    - Root widget tree mount করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Parent-child nesting

Center(
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: Text('Child widget'),
  ),
);

📌 B. Multiple children

Column(
  children: const [
    Text('First'),
    Text('Second'),
    Icon(Icons.star),
  ],
);

📌 C. Stateless and Stateful
   - একই UI StatelessWidget ও StatefulWidget দিয়ে তৈরি করে compare করো।

📌 D. Inspect the tree
   - Flutter DevTools-এর Widget Inspector ব্যবহার করে live Widget Tree দেখো।
   - Parent/child expand করে widget hierarchy observe করো।

📌 E. Debug dump
   - Debug mode-এ debugDumpApp() দিয়ে mounted widget tree console-এ inspect করা যায়।
   - debugDumpApp() development/debugging-এর জন্য; production feature নয়।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Widget
- StatelessWidget
- StatefulWidget
- State
- Element
- BuildContext
- InheritedWidget
- RenderObjectWidget
- RenderObject
- ProxyWidget
- Key
- ValueKey
- ObjectKey
- UniqueKey
- GlobalKey
- WidgetInspector
- runApp()

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the example and draw its Widget Tree.
2. Add a Row inside the Column and update the tree diagram.
3. Replace Center with Align and compare the hierarchy.
4. Create a custom StatelessWidget and use it as a child.
5. Create a StatefulWidget and observe rebuild behavior.
6. Inspect the live tree using Flutter DevTools Widget Inspector.
7. Compare Widget Tree and Element Tree.
8. Identify which widgets create RenderObjects.
9. Add a Key to repeated child widgets and observe identity behavior.
10. Explain why Widget objects are immutable but the UI can change.

================================================================================
*/
