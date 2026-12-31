import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const TabControllerPracticeApp());

class TabControllerPracticeApp extends StatelessWidget {
  const TabControllerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: TabControllerPracticePage(),
    );
  }
}

class TabControllerPracticePage extends StatefulWidget {
  const TabControllerPracticePage({super.key});

  @override
  State<TabControllerPracticePage> createState() =>
      _TabControllerPracticePageState();
}

class _TabControllerPracticePageState extends State<TabControllerPracticePage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 3,
      initialIndex: 0,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TabController Practice'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'One', icon: Icon(Icons.looks_one)),
            Tab(text: 'Two', icon: Icon(Icons.looks_two)),
            Tab(text: 'Three', icon: Icon(Icons.looks_3)),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                Center(child: Text('First tab content')),
                Center(child: Text('Second tab content')),
                Center(child: Text('Third tab content')),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => _tabController.animateTo(0),
                  child: const Text('Tab 1'),
                ),
                ElevatedButton(
                  onPressed: () => _tabController.animateTo(1),
                  child: const Text('Tab 2'),
                ),
                ElevatedButton(
                  onPressed: () => _tabController.animateTo(2),
                  child: const Text('Tab 3'),
                ),
              ],
            ),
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

1. TabControllerPracticePage একটি StatefulWidget।
2. SingleTickerProviderStateMixin animation-এর জন্য TickerProvider সরবরাহ করে।
3. initState() method-এ TabController তৈরি করা হয়েছে।
4. length: 3 হওয়ায় TabBar-এর tabs এবং TabBarView-এর children—দুটিতেই তিনটি item আছে।
5. TabBar ও TabBarView-তে একই controller দেওয়া হয়েছে।
6. animateTo(index) programmatically selected tab পরিবর্তন করে।
7. dispose() method-এ TabController dispose করা হয়েছে।

================================================================================
🇧🇩 3. CLASS OVERVIEW – TABCONTROLLER
================================================================================

📌 TabController কী?
   - TabBar ও TabBarView-এর selected tab এবং animation state coordinate করে।
   - এটি Widget নয়; ChangeNotifier-based controller class।
   - TabBar ও TabBarView-তে একই controller দিতে হয়।

📌 কখন ব্যবহার করবে?
   1. StatefulWidget-এর মধ্যে controller নিজে তৈরি ও পরিচালনা করতে চাইলে।
   2. Button বা অন্য interaction থেকে tab programmatically change করতে চাইলে।
   3. Tab index, animation, offset বা previousIndex পড়তে হলে।

📌 গুরুত্বপূর্ণ নিয়ম:
   1. length TabBar.tabs ও TabBarView.children-এর সংখ্যার সঙ্গে match করতে হবে।
   2. vsync required; সাধারণত SingleTickerProviderStateMixin ব্যবহার করা হয়।
   3. initialIndex অবশ্যই valid range-এ হতে হবে।
   4. TabController তৈরি করলে dispose() করতে হবে।
   5. DefaultTabController ব্যবহার করলে আলাদা TabController তৈরি করার প্রয়োজন হয় না।

📌 শেখার লক্ষ্য:
   - TabController lifecycle পরিচালনা করা।
   - TabBar ও TabBarView synchronize করা।
   - animateTo() দিয়ে tab পরিবর্তন করা।
   - Controller-এর index ও animation properties বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TABCONTROLLER
================================================================================

TabController({
  int initialIndex = 0,
  Duration? animationDuration,
  required int length,
  required TickerProvider vsync,
})

📌 Constructor Parameters:

1. initialIndex
   - Type: int
   - Default: 0
   - প্রথম selected tab-এর zero-based index।
   - length zero হলে initialIndex অবশ্যই 0 হতে হবে।

2. animationDuration
   - Type: Duration?
   - Default: null; internally kTabScrollDuration ব্যবহার করে।
   - TabController ও TabBarView animation duration নিয়ন্ত্রণ করে।

3. length
   - Type: int
   - Required।
   - মোট tab সংখ্যা।
   - Negative হতে পারবে না।
   - TabBar.tabs ও TabBarView.children-এর count-এর সঙ্গে match করতে হবে।

4. vsync
   - Type: TickerProvider
   - Required।
   - AnimationController-এর ticker provider।

================================================================================
🇧🇩 4.1 TABCONTROLLER – PROPERTIES
================================================================================

1. animation → Animation<double>?
   - TabBar indicator ও TabBarView scroll position-এর animation value।
   - Value সাধারণত 0.0 থেকে length - 1.0 range-এ থাকে।
   - Controller dispose হলে null হতে পারে।

2. animationDuration → Duration
   - Tab transition animation duration।

3. index → int
   - Currently selected tab index।
   - Getter/setter; value valid tab range-এর মধ্যে হতে হবে।

4. indexIsChanging → bool
   - animateTo() call-এর কারণে tab transition চললে true।

5. length → int
   - Total tab count; read-only।

6. offset → double
   - animation value ও index-এর difference।
   - Getter/setter; drag/scroll-এর সময় tab transition offset বোঝায়।

7. previousIndex → int
   - আগের selected tab index; read-only।

================================================================================
🇧🇩 4.2 TABCONTROLLER – METHODS
================================================================================

1. animateTo(
     int value, {
       Duration? duration,
       Curve curve = Curves.ease,
     }
   ) → void
   - নির্দিষ্ট tab index-এ animation চালায়।
   - index ও previousIndex update করে।

2. addListener(VoidCallback listener) → void
   - Controller state পরিবর্তনে listener register করে।

3. removeListener(VoidCallback listener) → void
   - আগে register করা listener remove করে।

4. dispose() → void
   - AnimationController ও ChangeNotifier resources release করে।
   - Controller আর ব্যবহার করা যাবে না।

📌 Inherited ChangeNotifier API:
   - hasListeners
   - notifyListeners()

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. TabBar
   - Tab navigation controls দেখায়।

2. TabBarView
   - Selected tab অনুযায়ী page content দেখায়।

3. DefaultTabController
   - Descendant TabBar/TabBarView-কে inherited TabController সরবরাহ করে।

4. TickerProvider
   - AnimationController-এর ticker সরবরাহ করে।

5. SingleTickerProviderStateMixin
   - একটি AnimationController/TabController-এর জন্য ticker সরবরাহ করে।

6. TickerProviderStateMixin
   - একাধিক ticker প্রয়োজন হলে ব্যবহার করা যায়।

7. ChangeNotifier
   - Listener notification mechanism সরবরাহ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Change selected tab

_tabController.animateTo(2);

📌 B. Read current tab index

final selectedIndex = _tabController.index;

📌 C. Read previous tab index

final previousIndex = _tabController.previousIndex;

📌 D. Listen to controller changes

_tabController.addListener(() {
  debugPrint('Selected tab: ${_tabController.index}');
});

📌 E. Read animation value

final animationValue = _tabController.animation?.value;

📌 F. Custom animation duration

_tabController.animateTo(
  1,
  duration: const Duration(milliseconds: 500),
  curve: Curves.easeInOut,
);

📌 G. Set index directly

_tabController.index = 0;

// Direct index assignment changes selection without playing animateTo animation.

📌 H. Dispose controller

@override
void dispose() {
  _tabController.dispose();
  super.dispose();
}

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- TabController
- TabBar
- TabBarView
- DefaultTabController
- TickerProvider
- SingleTickerProviderStateMixin
- TickerProviderStateMixin
- AnimationController
- Animation
- ChangeNotifier

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a TabController with three tabs.
2. Connect one controller to TabBar and TabBarView.
3. Change initialIndex to 1.
4. Use animateTo() to navigate to the third tab.
5. Display index and previousIndex.
6. Add a listener and print the current index.
7. Read animation.value and offset.
8. Change animationDuration.
9. Compare direct index assignment with animateTo().
10. Dispose TabController in the State lifecycle.

================================================================================
*/
