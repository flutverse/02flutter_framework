import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const DefaultTabControllerPracticeApp());

class DefaultTabControllerPracticeApp extends StatelessWidget {
  const DefaultTabControllerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 3,
        initialIndex: 0,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('DefaultTabController Practice'),
            bottom: const TabBar(
              tabs: [
                Tab(text: 'One'),
                Tab(text: 'Two'),
                Tab(text: 'Three'),
              ],
            ),
          ),
          body: const TabContentView(),
        ),
      ),
    );
  }
}

class TabContentView extends StatelessWidget {
  const TabContentView({super.key});

  @override
  Widget build(BuildContext context) {
    return const TabBarView(
      children: [
        Center(child: Text('First page')),
        Center(child: Text('Second page')),
        Center(child: Text('Third page')),
      ],
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. DefaultTabController length: 3 একটি TabController তৈরি ও manage করে।
2. TabBar controller parameter না পাওয়ায় nearest DefaultTabController ব্যবহার করে।
3. TabContentView-এর TabBarView-ও একই inherited controller ব্যবহার করে।
4. TabBar ও TabBarView একই DefaultTabController subtree-তে রয়েছে।
5. length: 3 হওয়ায় TabBar.tabs এবং TabBarView.children—দুটিতেই তিনটি item আছে।
6. আলাদা TabController তৈরি, ticker provider বা dispose করার প্রয়োজন নেই।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – DEFAULTTABCONTROLLER
================================================================================

📌 DefaultTabController-এর কাজ:
   - Descendant TabBar ও TabBarView-এর জন্য একটি TabController automatically তৈরি করে।
   - Controller-কে inherited scope-এ সরবরাহ করে।
   - আলাদা TabController তৈরি ও lifecycle পরিচালনার প্রয়োজন কমায়।

📌 Widget type:
   - DefaultTabController একটি StatefulWidget।
   - এটি নিজের State-এ TabController তৈরি, update ও dispose করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. length required এবং non-negative হতে হবে।
   2. initialIndex default 0।
   3. animationDuration null হলে default tab animation duration ব্যবহার হয়।
   4. child required।
   5. TabBar ও TabBarView-কে DefaultTabController-এর descendant হতে হবে।
   6. TabBar.tabs.length ও TabBarView.children.length controller.length-এর সমান হতে হবে।
   7. DefaultTabController.of(context) দিয়ে nearest TabController পাওয়া যায়।
   8. DefaultTabController.maybeOf(context) ancestor না থাকলে null ফেরত দেয়।
   9. DefaultTabController-এর controller নিজে manually dispose করতে হয় না।

📌 শেখার লক্ষ্য:
   - Inherited TabController ব্যবহার করা।
   - TabBar ও TabBarView synchronize করা।
   - DefaultTabController এবং explicit TabController-এর পার্থক্য বোঝা।
   - of() ও maybeOf() ব্যবহার করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – DEFAULTTABCONTROLLER
================================================================================

DefaultTabController({
  Key? key,
  required int length,
  int initialIndex = 0,
  Duration? animationDuration,
  required Widget child,
})

📌 Constructor Parameters:

1. key
   - Type: Key?
   - Default: null
   - Widget identity নির্ধারণ করে।

2. length
   - Type: int
   - Required।
   - মোট tab সংখ্যা।
   - Negative হতে পারবে না।
   - TabBar ও TabBarView-এর item count-এর সঙ্গে match করতে হবে।

3. initialIndex
   - Type: int
   - Default: 0
   - Initial selected tab-এর zero-based index।
   - length zero হলে initialIndex 0 হতে হবে।

4. animationDuration
   - Type: Duration?
   - Default: null।
   - TabController ও TabBarView animation duration নির্ধারণ করে।
   - null হলে framework default duration ব্যবহার করে।

5. child
   - Type: Widget
   - Required।
   - TabBar ও TabBarView-সহ descendant widget subtree।

================================================================================
🇧🇩 4.1 DEFAULTTABCONTROLLER – STATIC METHODS
================================================================================

1. DefaultTabController.of(BuildContext context) → TabController
   - Nearest DefaultTabController ancestor-এর TabController ফেরত দেয়।
   - Ancestor না থাকলে FlutterError throw করে।

2. DefaultTabController.maybeOf(BuildContext context) → TabController?
   - Nearest DefaultTabController ancestor-এর controller ফেরত দেয়।
   - Ancestor না থাকলে null ফেরত দেয়।

📌 BuildContext অবশ্যই DefaultTabController-এর descendant context হতে হবে।

================================================================================
🇧🇩 4.2 DEFAULTTABCONTROLLER – STATE AND LIFECYCLE
================================================================================

1. initState()
   - Internal TabController তৈরি হয়।

2. didUpdateWidget()
   - length বা relevant configuration পরিবর্তিত হলে controller update হয়।

3. dispose()
   - Internal TabController dispose হয়।

📌 Application code-এ DefaultTabController-এর internal controller manually dispose
   করার প্রয়োজন নেই।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. TabController
   - Tab selection ও animation state পরিচালনা করে।

2. TabBar
   - Tab navigation controls দেখায়।

3. TabBarView
   - Selected tab-এর page content দেখায়।

4. Tab
   - Individual tab label/icon content তৈরি করে।

5. TabBarThemeData
   - TabBar-এর visual style configure করে।

6. SingleTickerProviderStateMixin
   - Explicit TabController তৈরি করলে ticker provider দেয়।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Change initial tab

DefaultTabController(
  length: 3,
  initialIndex: 1,
  child: Column(
    children: const [
      TabBar(
        tabs: [
          Tab(text: 'One'),
          Tab(text: 'Two'),
          Tab(text: 'Three'),
        ],
      ),
      Expanded(
        child: TabBarView(
          children: [
            Center(child: Text('One')),
            Center(child: Text('Two')),
            Center(child: Text('Three')),
          ],
        ),
      ),
    ],
  ),
);

📌 B. Custom animation duration

DefaultTabController(
  length: 2,
  animationDuration: const Duration(milliseconds: 500),
  child: const TabExample(),
);

📌 C. Read inherited controller

Builder(
  builder: (context) {
    final controller = DefaultTabController.of(context);
    return Text('Current tab: ${controller.index}');
  },
);

📌 D. Safely check for an ancestor

Builder(
  builder: (context) {
    final controller = DefaultTabController.maybeOf(context);

    if (controller == null) {
      return const Text('No DefaultTabController found');
    }

    return Text('Current tab: ${controller.index}');
  },
);

📌 E. Explicit TabController vs DefaultTabController
   - Explicit TabController: নিজে create, vsync ও dispose করতে হয়।
   - DefaultTabController: controller automatically create ও dispose করে।
   - Programmatic control দুটো পদ্ধতিতেই করা যায়।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- DefaultTabController
- TabController
- TabBar
- TabBarView
- Tab
- TabBarThemeData
- BuildContext
- StatefulWidget
- State
- TickerProvider

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a DefaultTabController with three tabs.
2. Change initialIndex to 1.
3. Match TabBar.tabs and TabBarView.children with length.
4. Change animationDuration.
5. Read current index using DefaultTabController.of(context).
6. Use maybeOf() when controller may not exist.
7. Move TabBar and TabBarView into separate descendant widgets.
8. Compare DefaultTabController with explicit TabController.
9. Create nested tab navigation with separate controller scopes.
10. Build a small tabbed settings page.

================================================================================
*/
