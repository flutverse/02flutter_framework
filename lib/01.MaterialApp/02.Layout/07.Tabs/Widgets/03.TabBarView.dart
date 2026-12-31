import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const TabBarViewPracticeApp());

class TabBarViewPracticeApp extends StatelessWidget {
  const TabBarViewPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('TabBarView Practice'),
            bottom: const TabBar(
              tabs: [
                Tab(text: 'One'),
                Tab(text: 'Two'),
                Tab(text: 'Three'),
              ],
            ),
          ),
          body: const TabBarView(
            physics: PageScrollPhysics(),
            dragStartBehavior: DragStartBehavior.start,
            clipBehavior: Clip.hardEdge,
            viewportFraction: 1.0,
            children: [
              Center(child: Text('First page')),
              Center(child: Text('Second page')),
              Center(child: Text('Third page')),
            ],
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

1. DefaultTabController length: 3 shared TabController সরবরাহ করে।
2. AppBar.bottom-এ TabBar তিনটি tab control দেখায়।
3. TabBarView-এর children list-এ তিনটি page widget রয়েছে।
4. TabBarView controller না পেলে DefaultTabController ancestor থেকে controller নেয়।
5. physics: PageScrollPhysics page-based snapping behavior দেয়।
6. viewportFraction: 1.0 প্রতিটি page-কে viewport-এর পুরো size দেয়।
7. TabBar ও TabBarView-এর child count controller.length-এর সঙ্গে match করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – TABBARVIEW
================================================================================

📌 TabBarView-এর কাজ:
   - TabBar-এর selected tab অনুযায়ী corresponding page content দেখায়।
   - PageView-এর মতো swipe gesture দিয়ে page change করা যায়।
   - TabBar ও TabBarView একই TabController state share করে।

📌 Widget type:
   - TabBarView একটি StatefulWidget।
   - এটি একটি page view তৈরি করে; প্রতিটি child একটি tab-এর content।

📌 গুরুত্বপূর্ণ নিয়ম:
   1. children required।
   2. controller null হলে DefaultTabController ancestor থাকতে হবে।
   3. TabController.length, TabBar.tabs.length ও TabBarView.children.length সমান হতে হবে।
   4. TabBarView-এর child প্রতিটি viewport page-এর মতো layout হয়।
   5. physics default null; PageView-এর page scrolling physics ব্যবহার হয়।
   6. viewportFraction default 1.0।
   7. clipBehavior default Clip.hardEdge।
   8. TabBarView নিজস্ব PageController expose করে না; TabController দিয়ে selection
      control করতে হয়।

📌 শেখার লক্ষ্য:
   - TabBar ও TabBarView synchronize করা।
   - Swipe ও tab tap navigation বোঝা।
   - TabController.length-এর সঙ্গে child count match করা।
   - viewportFraction ও physics configure করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TABBARVIEW
================================================================================

const TabBarView({
  Key? key,
  required List<Widget> children,
  TabController? controller,
  ScrollPhysics? physics,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  double viewportFraction = 1.0,
  Clip clipBehavior = Clip.hardEdge,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. children
   - Type: List<Widget>
   - Required।
   - প্রতিটি tab-এর page content widgets।
   - List length অবশ্যই TabController.length-এর সমান হতে হবে।

3. controller
   - Type: TabController?
   - Default null।
   - Tab selection ও page animation state পরিচালনা করে।
   - null হলে DefaultTabController ancestor প্রয়োজন।

4. physics
   - Type: ScrollPhysics?
   - Default null।
   - Page swipe ও scroll behavior নির্ধারণ করে।

5. dragStartBehavior
   - Type: DragStartBehavior
   - Default DragStartBehavior.start।
   - Drag gesture কখন শুরু হবে তা নির্ধারণ করে।

6. viewportFraction
   - Type: double
   - Default 1.0।
   - প্রতিটি page viewport-এর কত fraction নেবে তা নির্ধারণ করে।
   - Positive value ব্যবহার করতে হবে।

7. clipBehavior
   - Type: Clip
   - Default Clip.hardEdge।
   - Page content viewport bounds-এর বাইরে গেলে clipping behavior নির্ধারণ করে।

================================================================================
🇧🇩 4.1 SCROLLPHYSICS – COMMON OPTIONS
================================================================================

1. PageScrollPhysics
   - Page-based snapping behavior।

2. BouncingScrollPhysics
   - Scroll boundary-তে bounce effect দেয়।

3. ClampingScrollPhysics
   - Boundary-তে content clamp করে।

4. NeverScrollableScrollPhysics
   - User swipe scrolling বন্ধ করে; TabBar tap বা controller selection কাজ করতে পারে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. TabBar
   - Tab selection controls দেখায়।

2. Tab
   - TabBar-এর individual tab content তৈরি করে।

3. TabController
   - TabBar ও TabBarView-এর selection/animation coordinate করে।

4. DefaultTabController
   - Descendant TabBar ও TabBarView-কে inherited controller দেয়।

5. PageView
   - Independent page-based scrolling widget।

6. PageController
   - PageView-এর page position control করে; TabBarView নিজে এটি expose করে না।

7. TabBarThemeData
   - TabBar-এর visual style configure করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Disable swipe gesture

TabBarView(
  physics: const NeverScrollableScrollPhysics(),
  children: const [
    Center(child: Text('One')),
    Center(child: Text('Two')),
  ],
);

📌 B. Custom viewport fraction

TabBarView(
  viewportFraction: 0.9,
  children: const [
    Center(child: Text('One')),
    Center(child: Text('Two')),
  ],
);

📌 C. Custom drag behavior

TabBarView(
  dragStartBehavior: DragStartBehavior.down,
  children: const [
    Center(child: Text('One')),
    Center(child: Text('Two')),
  ],
);

📌 D. Explicit TabController

TabBarView(
  controller: tabController,
  children: const [
    Center(child: Text('One')),
    Center(child: Text('Two')),
  ],
);

📌 E. Match controller and children count

DefaultTabController(
  length: 2,
  child: Column(
    children: const [
      TabBar(
        tabs: [
          Tab(text: 'One'),
          Tab(text: 'Two'),
        ],
      ),
      Expanded(
        child: TabBarView(
          children: [
            Center(child: Text('Page one')),
            Center(child: Text('Page two')),
          ],
        ),
      ),
    ],
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- TabBarView
- TabBar
- Tab
- TabController
- DefaultTabController
- PageView
- PageScrollPhysics
- ScrollPhysics
- DragStartBehavior
- Clip

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a TabBarView with three pages.
2. Match its children count with TabController.length.
3. Change physics to NeverScrollableScrollPhysics.
4. Compare PageScrollPhysics and BouncingScrollPhysics.
5. Change viewportFraction to 0.8.
6. Change dragStartBehavior to down.
7. Use an explicit TabController.
8. Change the selected page by tapping TabBar.
9. Change the selected page programmatically with TabController.animateTo().
10. Compare TabBarView with PageView.

================================================================================
*/
