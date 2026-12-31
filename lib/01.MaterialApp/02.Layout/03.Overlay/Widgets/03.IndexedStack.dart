import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const IndexedStackPracticeApp());

class IndexedStackPracticeApp extends StatelessWidget {
  const IndexedStackPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: IndexedStackPage(),
    );
  }
}

class IndexedStackPage extends StatefulWidget {
  const IndexedStackPage({super.key});

  @override
  State<IndexedStackPage> createState() => _IndexedStackPageState();
}

class _IndexedStackPageState extends State<IndexedStackPage> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('IndexedStack Practice')),
      body: IndexedStack(
        index: _index,
        sizing: StackFit.expand,
        alignment: Alignment.center,
        children: const [
          CounterPage(title: 'Home'),
          CounterPage(title: 'Search'),
          CounterPage(title: 'Profile'),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (index) => setState(() => _index = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key, required this.title});

  final String title;

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(widget.title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          Text('Count: $count'),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () => setState(() => count++),
            child: const Text('Increment'),
          ),
        ],
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. IndexedStackPage একটি StatefulWidget; _index selected child নির্ধারণ করে।
2. IndexedStack-এর children list-এ তিনটি CounterPage রাখা হয়েছে।
3. index: _index অনুযায়ী একটি child visible হয়।
4. BottomNavigationBar-এর onTap index update করে setState() চালায়।
5. অন্য CounterPage-গুলো IndexedStack-এর children list-এ থেকেই যায়; তাই তাদের
   local count state tab পরিবর্তনের সময় বজায় থাকে।
6. sizing: StackFit.expand সব non-positioned child-কে available body area অনুযায়ী
   tight constraints দেয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – INDEXEDSTACK
================================================================================

📌 IndexedStack-এর কাজ:
   - একাধিক child-এর মধ্যে index অনুযায়ী একটি child paint করে।
   - Stack-এর মতো children overlap করে।
   - অন্য child-গুলোও widget tree-তে থাকে; তাই তাদের State সাধারণত বজায় থাকে।
   - Tab/page switching-এর জন্য ব্যবহার করা যায়, যখন inactive page-এর State রাখতে হয়।

📌 Widget type:
   - IndexedStack একটি StatelessWidget।
   - এটি Stack-এর layout/painting model ব্যবহার করে।
   - Child widgets-এর নিজস্ব State তাদের StatefulWidget দ্বারা পরিচালিত হয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. index-এর default 0।
   2. index null হলে কোনো child দেখানো হয় না।
   3. index হলো zero-based child index।
   4. alignment default AlignmentDirectional.topStart।
   5. textDirection default null।
   6. sizing default StackFit.loose।
   7. clipBehavior default Clip.hardEdge।
   8. Stack-এর মতোই size সাধারণত সবচেয়ে বড় non-positioned child অনুযায়ী হয়।
   9. Inactive children widget tree-তে থাকে; তাই তাদের State বজায় থাকে।
   10. Inactive children focus থেকে বাদ থাকে; কিন্তু তাদের animation স্বয়ংক্রিয়ভাবে
       বন্ধ হয় না। প্রয়োজনে TickerMode ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - index দিয়ে child switch করা।
   - Inactive child-এর State বজায় রাখা।
   - IndexedStack ও Stack-এর পার্থক্য বোঝা।
   - Bottom navigation বা tab-like UI তৈরি করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – INDEXEDSTACK
================================================================================

IndexedStack({
  Key? key,
  AlignmentGeometry alignment = AlignmentDirectional.topStart,
  TextDirection? textDirection,
  Clip clipBehavior = Clip.hardEdge,
  StackFit sizing = StackFit.loose,
  int? index = 0,
  List<Widget> children = const <Widget>[],
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. alignment
   - Type: AlignmentGeometry
   - Default: AlignmentDirectional.topStart
   - Non-positioned ও partially-positioned children-এর alignment নির্ধারণ করে।

3. textDirection
   - Type: TextDirection?
   - Default: null
   - Directional alignment resolve করার direction; null হলে Directionality থেকে নেয়।

4. clipBehavior
   - Type: Clip
   - Default: Clip.hardEdge
   - Stack boundary-এর বাইরে child geometry clip করবে কি না নির্ধারণ করে।

5. sizing
   - Type: StackFit
   - Default: StackFit.loose
   - Non-positioned children কী constraints পাবে তা নির্ধারণ করে।

6. index
   - Type: int?
   - Default: 0
   - কোন child paint হবে তা নির্ধারণ করে।
   - null হলে কোনো child paint হয় না।

7. children
   - Type: List<Widget>
   - Default: const <Widget>[]
   - IndexedStack-এর child widgets-এর list।

================================================================================
🇧🇩 4.1 STACKFIT – ENUM VALUES
================================================================================

1. StackFit.loose
   - Non-positioned children-কে loosened constraints দেয়।
   - Default value।

2. StackFit.expand
   - Non-positioned children-কে tight constraints দেয়।

3. StackFit.passthrough
   - Incoming constraints unchanged pass করে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Stack
   - একাধিক child overlap করে; সব children paint হয়।

2. Visibility
   - Child show/hide করে; maintainState option দিয়ে state ধরে রাখতে পারে।

3. ExcludeFocus
   - Inactive child-এর focus traversal বন্ধ রাখতে ব্যবহৃত হয়।

4. TickerMode
   - Subtree-এর ticker-driven animation enable/disable করে।

5. BottomNavigationBar
   - Bottom tab navigation UI তৈরি করে।

6. NavigationBar
   - Material 3 bottom navigation UI তৈরি করে।

7. PageView
   - Page-based swipe navigation দেয়; page state management আলাদা হতে পারে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic IndexedStack

IndexedStack(
  index: 0,
  children: [
    Container(color: const Color(0xFFE0F2F1)),
    Container(color: const Color(0xFF4DB6AC)),
    Container(color: const Color(0xFF00796B)),
  ],
);

📌 B. Change selected index

IndexedStack(
  index: selectedIndex,
  children: const [
    HomePage(),
    SearchPage(),
    ProfilePage(),
  ],
);

📌 C. Hide all children

const IndexedStack(
  index: null,
  children: [
    Text('First'),
    Text('Second'),
  ],
);

📌 D. Expand children

IndexedStack(
  index: 1,
  sizing: StackFit.expand,
  children: const [
    HomePage(),
    SearchPage(),
    ProfilePage(),
  ],
);

📌 E. Center alignment

IndexedStack(
  index: 0,
  alignment: Alignment.center,
  children: const [
    HomePage(),
    SearchPage(),
  ],
);

📌 F. Mute animations when inactive

TickerMode(
  enabled: isSelected,
  child: const MyAnimatedPage(),
);

📌 G. State-preserving navigation
   - Keep all pages in the children list.
   - Change only index when switching.
   - Avoid rebuilding children with different keys if state must remain.

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- IndexedStack
- Stack
- StackFit
- BottomNavigationBar
- NavigationBar
- PageView
- Visibility
- ExcludeFocus
- TickerMode
- StatefulWidget
- State

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create an IndexedStack with three colored children.
2. Change index using three buttons.
3. Create a BottomNavigationBar with three pages.
4. Add a counter to each page and verify that its state is preserved.
5. Set index to null and observe that no child is shown.
6. Compare Stack and IndexedStack.
7. Change sizing to StackFit.expand.
8. Test alignment and clipBehavior.
9. Add an animated child and control its ticker when inactive.
10. Build a tab-like interface using IndexedStack.

================================================================================
*/
