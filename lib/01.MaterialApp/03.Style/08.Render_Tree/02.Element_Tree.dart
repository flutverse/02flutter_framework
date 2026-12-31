import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const ElementTreePracticeApp());

class ElementTreePracticeApp extends StatelessWidget {
  const ElementTreePracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: ElementTreeCounterPage(),
    );
  }
}

class ElementTreeCounterPage extends StatefulWidget {
  const ElementTreeCounterPage({super.key});

  @override
  State<ElementTreeCounterPage> createState() =>
      _ElementTreeCounterPageState();
}

class _ElementTreeCounterPageState extends State<ElementTreeCounterPage> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Element Tree Practice')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('The Element keeps the mounted State association.'),
            const SizedBox(height: 12),
            Text('Count: $_count'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () {
                setState(() => _count++);
              },
              child: const Text('Increment'),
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

1. ElementTreeCounterPage একটি StatefulWidget configuration।
2. Flutter StatefulElement তৈরি করে এবং সেটিকে Widget-এর সঙ্গে associate করে।
3. StatefulElement createState() call করে _ElementTreeCounterPageState তৈরি করে।
4. State object Element-এর সঙ্গে যুক্ত থাকে; rebuild হলেও State সাধারণত preserve হয়।
5. setState() State-কে dirty করে এবং সংশ্লিষ্ট Element rebuild schedule করে।
6. build() নতুন Widget configuration ফেরত দেয়।
7. Framework পুরোনো ও নতুন Widget configuration compare করে Element update/reuse করে।

📌 Simplified relationship:

ElementTreeCounterPage (Widget)
          │
          ▼
StatefulElement
          │
          └── _ElementTreeCounterPageState (State)
                    │
                    └── build() → Scaffold subtree

================================================================================
🇧🇩 3. LEARNING TOPIC – ELEMENT TREE
================================================================================

📌 Element Tree কী?
   - Flutter framework-এর mounted tree, যেখানে প্রতিটি Element একটি Widget configuration-এর
     নির্দিষ্ট location ও lifecycle পরিচালনা করে।
   - Widget Tree-এর তুলনায় Element Tree persistent; rebuild-এর সময় compatible Element
     reuse হতে পারে।
   - Element BuildContext interface implement করে।

📌 Element-এর কাজ:
   1. Widget ও তার mounted location-এর association ধরে রাখা।
   2. Parent/child relationship maintain করা।
   3. Widget update, mount ও unmount lifecycle পরিচালনা করা।
   4. StatefulWidget-এর State object-এর সঙ্গে সম্পর্ক ধরে রাখা।
   5. InheritedWidget dependency track করা।
   6. RenderObject তৈরি/আপডেটের জন্য RenderObjectElement-এর মাধ্যমে কাজ করা।

📌 Widget Tree বনাম Element Tree:
   - Widget: immutable configuration।
   - Element: mounted instance ও lifecycle।
   - Widget rebuild হলে নতুন Widget object তৈরি হতে পারে।
   - Element compatible হলে একই Element reuse করে নতুন Widget configuration update করতে পারে।
   - StatefulElement-এর সঙ্গে State object যুক্ত থাকে।

📌 BuildContext:
   - BuildContext হলো Element tree-তে widget-এর location handle করার interface।
   - Element BuildContext implement করে।
   - context দিয়ে ancestor lookup, inherited data ও render object access করা যায়।

📌 শেখার লক্ষ্য:
   - Widget ও Element-এর পার্থক্য বোঝা।
   - Mount/update/rebuild/unmount lifecycle বোঝা।
   - StatefulElement ও State association বোঝা।
   - BuildContext-এর Element relationship বোঝা।

================================================================================
🇧🇩 4. ELEMENT – CORE CONCEPTS
================================================================================

1. Widget association
   - Element একটি Widget configuration-এর সঙ্গে যুক্ত থাকে।
   - widget getter দিয়ে বর্তমানে associated Widget পাওয়া যায়।

2. Parent/child relationship
   - Element tree-এর parent/child structure UI hierarchy-এর mounted representation।

3. BuildContext
   - Element BuildContext implement করে।
   - BuildContext দিয়ে Element-এর tree location থেকে inherited data/ancestor access হয়।

4. mounted
   - Element tree-তে Element বর্তমানে mounted কি না বোঝায়।
   - State.mounted ও BuildContext.mounted দিয়ে asynchronous callback-এর পর context/state
     ব্যবহার নিরাপদ কি না পরীক্ষা করা যায়।

5. State association
   - StatefulElement একটি State object ধরে রাখে।
   - Widget compatible হলে rebuild-এর সময় State preserve হতে পারে।

6. RenderObject association
   - RenderObjectElement তার RenderObject তৈরি/update ও attach/detach পরিচালনা করে।

================================================================================
🇧🇩 4.1 ELEMENT – LIFECYCLE OVERVIEW
================================================================================

1. createElement()
   - Widget-এর জন্য উপযুক্ত Element তৈরি করে।

2. mount()
   - Element-কে tree-তে যুক্ত করে।
   - Parent, slot ও owner সম্পর্ক স্থাপন করে।

3. update()
   - Compatible নতুন Widget configuration Element-এ বসায়।

4. rebuild()
   - Element-এর widget configuration থেকে child subtree update/build করে।

5. markNeedsBuild()
   - Element-কে dirty mark করে; framework পরবর্তী build phase-এ rebuild করে।

6. unmount()
   - Element tree থেকে remove হলে lifecycle cleanup সম্পন্ন করে।

📌 সাধারণ application code-এ Element lifecycle manually call করা হয় না; Flutter framework
   এটি পরিচালনা করে।

================================================================================
🇧🇩 4.2 COMMON ELEMENT SUBCLASSES
================================================================================

1. ComponentElement
   - অন্য Widget build করে এমন component Element-এর base class।

2. StatelessElement
   - StatelessWidget-এর Element implementation।

3. StatefulElement
   - StatefulWidget-এর Element implementation; State object manage করে।

4. ProxyElement
   - Child configuration-এর উপর proxy behavior যোগ করে।

5. InheritedElement
   - InheritedWidget-এর data ও dependent Elements manage করে।

6. RenderObjectElement
   - RenderObjectWidget-এর Element base class।

7. SingleChildRenderObjectElement
   - Single-child RenderObjectWidget-এর Element।

8. MultiChildRenderObjectElement
   - Multi-child RenderObjectWidget-এর Element।

9. LeafRenderObjectElement
   - Child-less RenderObjectWidget-এর Element।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Widget
   - Immutable UI configuration base class।

2. Element
   - Mounted Widget instance-এর lifecycle ও tree location manage করে।

3. BuildContext
   - Element tree location access করার interface।

4. StatefulWidget
   - StatefulElement তৈরি করে এবং State object-এর সঙ্গে যুক্ত হয়।

5. State
   - StatefulWidget-এর mutable state ও lifecycle পরিচালনা করে।

6. InheritedWidget
   - Descendant Element-কে data সরবরাহ করে।

7. RenderObjectWidget
   - RenderObject তৈরি/আপডেটের configuration দেয়।

8. RenderObject
   - Layout, paint ও hit testing পরিচালনা করে।

9. Widget.canUpdate()
   - পুরোনো ও নতুন Widget-এর runtimeType/Key compatibility পরীক্ষা করে।

10. BuildOwner
    - Dirty Element ও build lifecycle coordination করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Check State mounted

if (mounted) {
  setState(() {
    // Update state only while mounted.
  });
}

📌 B. Check BuildContext mounted

if (!context.mounted) return;

Navigator.of(context).pop();

📌 C. Inherited dependency
   - Theme.of(context), MediaQuery.of(context) বা Localizations.of(context) ব্যবহার করে
     inherited dependency তৈরি হয়।

📌 D. Widget identity
   - একই runtimeType ও compatible Key থাকলে framework Element reuse করতে পারে।
   - Key বদলালে পুরোনো Element remove হয়ে নতুন Element তৈরি হতে পারে।

📌 E. Inspect Element tree
   - Flutter DevTools-এর Widget Inspector-এ Widget/Element structure inspect করো।
   - Debug console-এ debugDumpApp() দিয়ে mounted widget tree dump করতে পারো।

📌 F. Important:
   - Application code-এ Element subclass extend/construct করা সাধারণত প্রয়োজন হয় না।
   - Custom rendering দরকার হলে RenderObjectWidget/RenderObject API আলাদা advanced topic।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Element
- ComponentElement
- StatelessElement
- StatefulElement
- ProxyElement
- InheritedElement
- RenderObjectElement
- SingleChildRenderObjectElement
- MultiChildRenderObjectElement
- LeafRenderObjectElement
- Widget
- BuildContext
- StatefulWidget
- State
- BuildOwner
- RenderObject

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Run the counter example and observe the count update.
2. Explain why State remains after setState().
3. Compare Widget Tree and Element Tree.
4. Identify StatefulElement in the counter relationship.
5. Explain why BuildContext is an Element location handle.
6. Check mounted after an asynchronous operation.
7. Use Theme.of(context) and explain inherited dependency.
8. Compare same Key and changed Key behavior in a list.
9. Inspect the tree using Flutter DevTools Widget Inspector.
10. Explain mount, update, rebuild and unmount in your own words.

================================================================================
*/
