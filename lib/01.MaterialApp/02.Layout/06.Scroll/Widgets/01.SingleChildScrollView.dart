import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const SingleChildScrollViewPracticeApp());

class SingleChildScrollViewPracticeApp extends StatelessWidget {
  const SingleChildScrollViewPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('SingleChildScrollView Practice')),
        body: SafeArea(
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            reverse: false,
            padding: const EdgeInsets.all(16),
            physics: const AlwaysScrollableScrollPhysics(),
            dragStartBehavior: DragStartBehavior.start,
            clipBehavior: Clip.hardEdge,
            hitTestBehavior: HitTestBehavior.opaque,
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: List.generate(
                20,
                (index) => Card(
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text('Scrollable item ${index + 1}'),
                    subtitle: const Text('Single child contains multiple items'),
                  ),
                ),
              ),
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

1. MaterialApp ও Scaffold app structure তৈরি করে।
2. SafeArea content-কে device safe insets-এর মধ্যে রাখে।
3. SingleChildScrollView একটি child subtree-কে vertical scrollable করে।
4. padding content-এর চারপাশে 16 logical pixels spacing দেয়।
5. Column একাধিক ListTile-কে একটি single child subtree-তে সাজায়।
6. List.generate 20টি Card তৈরি করে।
7. keyboardDismissBehavior.onDrag scroll করার সময় keyboard dismiss করে।
8. hitTestBehavior.opaque scrollable area-তে gesture hit testing নিশ্চিত করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – SINGLECHILDSCROLLVIEW
================================================================================

📌 SingleChildScrollView-এর কাজ:
   - একটি single child widget-কে scrollable করে।
   - Child-এর মধ্যে Column, Row, Stack বা অন্য multi-child widget রাখা যায়।
   - ছোট content সাধারণত পুরোটা দেখা যায়, কিন্তু ছোট screen বা বড় content হলে
     scroll করা যায়।

📌 Widget type:
   - SingleChildScrollView একটি StatelessWidget।
   - এটি একটি child গ্রহণ করে; children list গ্রহণ করে না।

📌 Constraints:
   1. Scroll direction বরাবর child unbounded constraints পায়।
   2. Cross axis-এ child সাধারণত viewport-এর constraints পায়।
   3. Vertical scroll view-এর child Column হলে Expanded/Flexible সরাসরি ব্যবহার
      করলে unbounded height-এর কারণে error হতে পারে।
   4. Expanded/Flexible দরকার হলে LayoutBuilder + ConstrainedBox এবং প্রয়োজনে
      IntrinsicHeight pattern ব্যবহার করা যায়; IntrinsicHeight layout cost বাড়ায়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. scrollDirection default Axis.vertical।
   2. reverse default false।
   3. padding default null; নিজে padding চাইলে নির্দিষ্ট করে দাও।
   4. primary default null; controller না থাকলে ambient PrimaryScrollController
      inherit হতে পারে।
   5. physics default null; platform ScrollBehavior থেকে behavior আসে।
   6. controller default null।
   7. child default null।
   8. dragStartBehavior default DragStartBehavior.start।
   9. clipBehavior default Clip.hardEdge।
   10. hitTestBehavior default HitTestBehavior.opaque।
   11. keyboardDismissBehavior null হলে ScrollConfiguration থেকে behavior নেয়।
   12. SingleChildScrollView-এ shrinkWrap parameter নেই।

📌 Performance:
   - SingleChildScrollView child subtree-এর সব widget একসঙ্গে তৈরি করে।
   - অনেক বা অসীম item-এর list-এর জন্য ListView.builder বেশি efficient।
   - এটি lazy list replacement নয়।

📌 শেখার লক্ষ্য:
   - Single child scrollable তৈরি করা।
   - Vertical ও horizontal scrolling বোঝা।
   - Unbounded constraints এবং Expanded/Flexible সমস্যা বোঝা।
   - SingleChildScrollView ও ListView-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – SINGLECHILDSCROLLVIEW
================================================================================

SingleChildScrollView({
  Key? key,
  Axis scrollDirection = Axis.vertical,
  bool reverse = false,
  EdgeInsetsGeometry? padding,
  bool? primary,
  ScrollPhysics? physics,
  ScrollController? controller,
  Widget? child,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  Clip clipBehavior = Clip.hardEdge,
  HitTestBehavior hitTestBehavior = HitTestBehavior.opaque,
  String? restorationId,
  ScrollViewKeyboardDismissBehavior? keyboardDismissBehavior,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. scrollDirection
   - Type: Axis
   - Default: Axis.vertical
   - Horizontal বা vertical scrolling নির্ধারণ করে।

3. reverse
   - Type: bool
   - Default: false
   - Scroll direction reverse করে।

4. padding
   - Type: EdgeInsetsGeometry?
   - Default: null
   - Child-এর চারপাশে padding দেয়।

5. primary
   - Type: bool?
   - Default: null
   - PrimaryScrollController inherit করবে কি না নির্ধারণ করে।
   - true হলে explicit controller দেওয়া যাবে না।

6. physics
   - Type: ScrollPhysics?
   - Default: null
   - Scroll interaction ও physics behavior নির্ধারণ করে।

7. controller
   - Type: ScrollController?
   - Default: null
   - Scroll position read/control করতে ব্যবহৃত হয়।
   - primary true হলে controller null হতে হবে।

8. child
   - Type: Widget?
   - Default: null
   - একমাত্র scrollable child।

9. dragStartBehavior
   - Type: DragStartBehavior
   - Default: DragStartBehavior.start
   - Drag gesture শুরু হওয়ার behavior নির্ধারণ করে।

10. clipBehavior
    - Type: Clip
    - Default: Clip.hardEdge
    - Scroll viewport-এর বাইরে content clipping behavior নির্ধারণ করে।

11. hitTestBehavior
    - Type: HitTestBehavior
    - Default: HitTestBehavior.opaque
    - Scrollable gesture detector-এর hit-test behavior নির্ধারণ করে।

12. restorationId
    - Type: String?
    - Default: null
    - Scroll position state restoration-এর identifier।

13. keyboardDismissBehavior
    - Type: ScrollViewKeyboardDismissBehavior?
    - Default: null
    - Keyboard dismiss behavior নির্ধারণ করে; null হলে ScrollConfiguration থেকে নেয়।

================================================================================
🇧🇩 4.1 SCROLLDIRECTION – AXIS VALUES
================================================================================

1. Axis.vertical
   - Vertical scrolling।
   - Default value।

2. Axis.horizontal
   - Horizontal scrolling।

================================================================================
🇧🇩 4.2 SCROLLPHYSICS – COMMON IMPLEMENTATIONS
================================================================================

1. AlwaysScrollableScrollPhysics
   - Content viewport-এর চেয়ে ছোট হলেও user scrolling gesture allow করে।

2. BouncingScrollPhysics
   - Scroll boundary-তে bounce effect দেয়।

3. ClampingScrollPhysics
   - Boundary-তে content clamp করে; Android-এর সাধারণ behavior।

4. NeverScrollableScrollPhysics
   - User-driven scrolling বন্ধ করে।

5. RangeMaintainingScrollPhysics
   - Scroll range পরিবর্তনের সময় position maintain করতে সাহায্য করে।

📌 ScrollPhysics parent chain-এর মাধ্যমে একাধিক physics behavior combine করা যায়।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. ListView
   - Multiple child-এর lazy linear scrolling-এর জন্য বেশি efficient।

2. GridView
   - Multiple child-এর lazy grid scrolling-এর জন্য।

3. CustomScrollView
   - Sliver-based complex scrolling layout তৈরি করে।

4. PageView
   - Page-by-page scrolling করে।

5. ScrollController
   - Scroll position read, jump ও animate করতে ব্যবহৃত হয়।

6. ScrollPosition
   - Current scroll position ও metrics ধারণ করে।

7. ScrollPhysics
   - Scroll interaction behavior নির্ধারণ করে।

8. SafeArea
   - Device safe insets-এর মধ্যে content রাখে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Horizontal scrolling row

SingleChildScrollView(
  scrollDirection: Axis.horizontal,
  child: Row(
    children: List.generate(
      10,
      (index) => Container(
        width: 120,
        height: 100,
        margin: const EdgeInsets.all(8),
        color: Colors.teal,
        child: Center(child: Text('Item ${index}')),
      ),
    ),
  ),
);

📌 B. Long form

SingleChildScrollView(
  padding: const EdgeInsets.all(16),
  child: Column(
    children: const [
      TextField(decoration: InputDecoration(labelText: 'Name')),
      TextField(decoration: InputDecoration(labelText: 'Email')),
      TextField(decoration: InputDecoration(labelText: 'Address')),
    ],
  ),
);

📌 C. ScrollController

final ScrollController controller = ScrollController();

SingleChildScrollView(
  controller: controller,
  child: Column(
    children: List.generate(20, (index) => Text('Item ${index}')),
  ),
);

// Dispose controller from the owning State:
// @override
// void dispose() {
//   controller.dispose();
//   super.dispose();
// }

📌 D. Scroll to top

controller.animateTo(
  0,
  duration: const Duration(milliseconds: 300),
  curve: Curves.easeInOut,
);

📌 E. Keyboard dismiss on drag

SingleChildScrollView(
  keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
  child: const Column(
    children: [
      TextField(),
      TextField(),
    ],
  ),
);

📌 F. Fill viewport while allowing scrolling

LayoutBuilder(
  builder: (context, constraints) {
    return SingleChildScrollView(
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: constraints.maxHeight),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Top content'),
            Text('Bottom content'),
          ],
        ),
      ),
    );
  },
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- SingleChildScrollView
- Scrollable
- ScrollController
- ScrollPosition
- ScrollPhysics
- ScrollBehavior
- ScrollMetrics
- ScrollNotification
- NotificationListener
- Axis
- DragStartBehavior
- ScrollViewKeyboardDismissBehavior
- ListView
- GridView
- CustomScrollView
- PageView
- SafeArea

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a vertical SingleChildScrollView with a Column.
2. Change scrollDirection to Axis.horizontal.
3. Compare reverse true and false.
4. Use padding and compare with Padding widget.
5. Add a ScrollController and read its offset.
6. Animate the scroll position to the top.
7. Dismiss the keyboard using onDrag.
8. Compare AlwaysScrollableScrollPhysics and NeverScrollableScrollPhysics.
9. Create a viewport-filling Column using LayoutBuilder and ConstrainedBox.
10. Compare SingleChildScrollView with ListView.builder for many items.

================================================================================
*/
