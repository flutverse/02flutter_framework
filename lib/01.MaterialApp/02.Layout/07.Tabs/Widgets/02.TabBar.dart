import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const TabBarPracticeApp());

class TabBarPracticeApp extends StatelessWidget {
  const TabBarPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('TabBar Practice'),
            bottom: TabBar(
              tabs: const [
                Tab(icon: Icon(Icons.home), text: 'Home'),
                Tab(icon: Icon(Icons.person), text: 'Profile'),
                Tab(icon: Icon(Icons.settings), text: 'Settings'),
              ],
              isScrollable: false,
              indicatorColor: Colors.teal,
              indicatorWeight: 3,
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: Colors.teal,
              unselectedLabelColor: Colors.grey,
              indicatorAnimation: TabIndicatorAnimation.linear,
              dividerColor: Colors.transparent,
            ),
          ),
          body: const TabBarView(
            children: [
              Center(child: Text('Home page')),
              Center(child: Text('Profile page')),
              Center(child: Text('Settings page')),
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

1. DefaultTabController length: 3 তিনটি tab-এর shared controller সরবরাহ করে।
2. Scaffold-এর AppBar.bottom-এ TabBar রাখা হয়েছে।
3. tabs list-এ তিনটি Tab widget রয়েছে।
4. isScrollable: false হলে tabs available width ভাগ করে নেয়।
5. indicatorColor ও indicatorWeight selected tab indicator-এর appearance নির্ধারণ করে।
6. labelColor ও unselectedLabelColor selected/unselected label color নির্ধারণ করে।
7. TabBarView-এর children list-এ একই সংখ্যক page রয়েছে।
8. TabBar ও TabBarView একই DefaultTabController ব্যবহার করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – TABBAR
================================================================================

📌 TabBar-এর কাজ:
   - Material Design tab navigation controls-এর row তৈরি করে।
   - Selected tab indicator, label style, scrollability ও interaction নিয়ন্ত্রণ করে।
   - সাধারণত AppBar.bottom-এ এবং TabBarView-এর সঙ্গে ব্যবহার হয়।

📌 Widget type:
   - TabBar একটি StatefulWidget।
   - এটি PreferredSizeWidget implement করে।
   - এটি Material ancestor প্রয়োজন।

📌 Controller:
   1. controller দিলে সেটি selection/animation state পরিচালনা করে।
   2. controller null হলে DefaultTabController ancestor থাকতে হবে।
   3. TabController.length, TabBar.tabs.length ও TabBarView.children.length match করতে হবে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. tabs required।
   2. isScrollable default false।
   3. indicatorWeight default 2.0।
   4. indicatorPadding default EdgeInsets.zero।
   5. indicatorSize null হলে theme/default behavior ব্যবহার হয়।
   6. indicator null হলে underline-style indicator ব্যবহার হয়।
   7. indicator দেওয়া থাকলে indicatorColor ও indicatorWeight কার্যকর হয় না।
   8. indicatorAnimation null হলে theme বা indicatorSize অনুযায়ী linear/elastic behavior হয়।
   9. dividerColor ও dividerHeight tab bar-এর নিচের divider নিয়ন্ত্রণ করে।
   10. onTap tab index callback দেয়; এটি নিজে TabController-এর selected state replace করে না।
   11. scrollController scrollable TabBar-এর tab strip position control করতে পারে।

📌 শেখার লক্ষ্য:
   - TabBar ও TabBarView synchronize করা।
   - Indicator ও label styling করা।
   - Scrollable/non-scrollable tab layout তৈরি করা।
   - Material 3 primary ও secondary TabBar বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – TABBAR
================================================================================

TabBar({
  Key? key,
  required List<Widget> tabs,
  TabController? controller,
  TabBarScrollController? scrollController,
  bool isScrollable = false,
  EdgeInsetsGeometry? padding,
  Color? indicatorColor,
  bool automaticIndicatorColorAdjustment = true,
  double indicatorWeight = 2.0,
  EdgeInsetsGeometry indicatorPadding = EdgeInsets.zero,
  Decoration? indicator,
  TabBarIndicatorSize? indicatorSize,
  Color? dividerColor,
  double? dividerHeight,
  Color? labelColor,
  TextStyle? labelStyle,
  EdgeInsetsGeometry? labelPadding,
  Color? unselectedLabelColor,
  TextStyle? unselectedLabelStyle,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  WidgetStateProperty<Color?>? overlayColor,
  MouseCursor? mouseCursor,
  bool? enableFeedback,
  ValueChanged<int>? onTap,
  TabValueChanged<bool>? onHover,
  TabValueChanged<bool>? onFocusChange,
  ScrollPhysics? physics,
  InteractiveInkFeatureFactory? splashFactory,
  BorderRadius? splashBorderRadius,
  TabAlignment? tabAlignment,
  TextScaler? textScaler,
  TabIndicatorAnimation? indicatorAnimation,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. tabs → List<Widget>
   - Required।
   - TabBar-এর tab widgets-এর list।

3. controller → TabController?
   - Default null।
   - Tab selection ও animation state পরিচালনা করে।
   - null হলে DefaultTabController ancestor প্রয়োজন।

4. scrollController → TabBarScrollController?
   - Scrollable tab strip-এর scroll position control করে।

5. isScrollable → bool
   - Default false।
   - true হলে tab strip horizontal scrollable হয়।

6. padding → EdgeInsetsGeometry?
   - TabBar-এর চারপাশে inset/padding দেয়।

7. indicatorColor → Color?
   - Selected tab indicator-এর color।

8. automaticIndicatorColorAdjustment → bool
   - Default true।
   - Indicator ও tab background-এর contrast অনুযায়ী color adjustment করে।

9. indicatorWeight → double
   - Default 2.0।
   - Underline indicator-এর thickness।

10. indicatorPadding → EdgeInsetsGeometry
    - Default EdgeInsets.zero।
    - Indicator-এর চারপাশে padding।

11. indicator → Decoration?
    - Custom indicator decoration।
    - দেওয়া হলে indicatorColor ও indicatorWeight উপেক্ষিত হয়।

12. indicatorSize → TabBarIndicatorSize?
    - Indicator পুরো tab নাকি label-এর width অনুসরণ করবে তা নির্ধারণ করে।

13. dividerColor → Color?
    - TabBar-এর নিচের divider color।

14. dividerHeight → double?
    - TabBar-এর নিচের divider height।

15. labelColor → Color?
    - Selected tab label color।

16. labelStyle → TextStyle?
    - Selected tab label text style।

17. labelPadding → EdgeInsetsGeometry?
    - প্রতিটি tab label-এর padding।

18. unselectedLabelColor → Color?
    - Unselected tab label color।

19. unselectedLabelStyle → TextStyle?
    - Unselected tab label text style।

20. dragStartBehavior → DragStartBehavior
    - Default DragStartBehavior.start।

21. overlayColor → WidgetStateProperty<Color?>?
    - Focus, hover ও splash state-এর overlay color নির্ধারণ করে।

22. mouseCursor → MouseCursor?
    - Mouse pointer tab-এর উপর থাকলে cursor নির্ধারণ করে।

23. enableFeedback → bool?
    - Acoustic/haptic feedback enable করবে কি না।

24. onTap → ValueChanged<int>?
    - Tab tap হলে tab index callback।

25. onHover → TabValueChanged<bool>?
    - Pointer tab-এ enter/exit করলে callback; value ও tab index দেয়।

26. onFocusChange → TabValueChanged<bool>?
    - Tab focus state পরিবর্তনে callback; focus value ও tab index দেয়।

27. physics → ScrollPhysics?
    - Scrollable TabBar-এর scroll behavior নির্ধারণ করে।

28. splashFactory → InteractiveInkFeatureFactory?
    - Tab tap-এর ink splash effect factory।

29. splashBorderRadius → BorderRadius?
    - Splash-এর clipping radius।

30. tabAlignment → TabAlignment?
    - TabBar-এর মধ্যে tabs-এর horizontal alignment।

31. textScaler → TextScaler?
    - Tab label text scaling behavior।

32. indicatorAnimation → TabIndicatorAnimation?
    - Selected indicator-এর animation behavior।

================================================================================
🇧🇩 4.1 TABVALUECHANGED – CALLBACK TYPE
================================================================================

typedef TabValueChanged<T> = void Function(T value, int index)

📌 Parameters:
   1. value → T
      - onHover-এ pointer enter হলে true, exit হলে false।
      - onFocusChange-এ focus পাওয়া হলে true, focus হারালে false।

   2. index → int
      - যে tab-এর hover/focus state পরিবর্তিত হয়েছে তার zero-based index।

================================================================================
🇧🇩 4.2 TABBARINDICATORSIZE – ENUM VALUES
================================================================================

1. TabBarIndicatorSize.tab
   - Indicator পুরো tab-এর bounds অনুসরণ করে।
   - Default behavior।

2. TabBarIndicatorSize.label
   - Indicator শুধু tab label widget-এর bounds অনুসরণ করে।

================================================================================
🇧🇩 4.3 TABINDICATORANIMATION – ENUM VALUES
================================================================================

1. TabIndicatorAnimation.linear
   - Indicator linearভাবে animate করে।

2. TabIndicatorAnimation.elastic
   - Indicator elastic animation effect দেয়।

📌 indicatorAnimation null হলে TabBarThemeData বা indicatorSize অনুযায়ী default
   animation নির্বাচন করা হয়।

================================================================================
🇧🇩 4.4 TABALIGNMENT – ENUM VALUES
================================================================================

1. TabAlignment.start
   - Tabs শুরু থেকে align হয়।

2. TabAlignment.startOffset
   - Scrollable tab bar-এর শুরুতে নির্দিষ্ট offset-সহ align হয়।

3. TabAlignment.center
   - Tabs center-এ align হয়।

4. TabAlignment.fill
   - Available width tabs-এর মধ্যে fill হয়।

📌 সব alignment mode সব isScrollable configuration-এ ব্যবহার করা যায় না; SDK
   assertion ও documentation অনুযায়ী উপযুক্ত combination বেছে নাও।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Tab
   - Individual tab label/icon content তৈরি করে।

2. TabBarView
   - Selected tab অনুযায়ী page content দেখায়।

3. TabController
   - Tab selection ও animation state পরিচালনা করে।

4. DefaultTabController
   - Descendant TabBar/TabBarView-কে inherited controller দেয়।

5. TabBarThemeData
   - Descendant TabBar-এর common visual configuration দেয়।

6. TabBar.secondary
   - Content area-র মধ্যে secondary Material 3 tab bar তৈরি করে।

7. TabBarScrollController
   - Scrollable TabBar tab strip control করে।

8. TabIndicatorAnimation
   - Indicator animation behavior নির্ধারণ করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Scrollable TabBar

TabBar(
  isScrollable: true,
  tabs: const [
    Tab(text: 'One'),
    Tab(text: 'Two'),
    Tab(text: 'Three'),
    Tab(text: 'Four'),
  ],
);

📌 B. Label-sized indicator

TabBar(
  indicatorSize: TabBarIndicatorSize.label,
  tabs: const [
    Tab(text: 'Home'),
    Tab(text: 'Profile'),
  ],
);

📌 C. Custom indicator

TabBar(
  indicator: BoxDecoration(
    color: Colors.teal.shade100,
    borderRadius: BorderRadius.circular(12),
  ),
  tabs: const [
    Tab(text: 'One'),
    Tab(text: 'Two'),
  ],
);

📌 D. Elastic indicator

TabBar(
  indicatorAnimation: TabIndicatorAnimation.elastic,
  tabs: const [
    Tab(text: 'One'),
    Tab(text: 'Two'),
  ],
);

📌 E. TabBar.secondary

TabBar.secondary(
  tabs: const [
    Tab(text: 'Overview'),
    Tab(text: 'Details'),
    Tab(text: 'Reviews'),
  ],
);

📌 F. TabBar with onTap

TabBar(
  onTap: (index) {
    debugPrint('Tapped tab: $index');
  },
  tabs: const [
    Tab(text: 'Home'),
    Tab(text: 'Profile'),
  ],
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- TabBar
- Tab
- TabBarView
- TabController
- DefaultTabController
- TabBarTheme
- TabBarThemeData
- TabBarIndicatorSize
- TabIndicatorAnimation
- TabAlignment
- TabBarScrollController
- ScrollPhysics
- Material

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a TabBar with three tabs and matching TabBarView children.
2. Change isScrollable to true.
3. Compare TabBarIndicatorSize.tab and label.
4. Create a custom indicator using BoxDecoration.
5. Compare linear and elastic indicator animation.
6. Change labelColor and unselectedLabelColor.
7. Use dividerColor and dividerHeight.
8. Add onTap, onHover and onFocusChange callbacks.
9. Create a TabBar.secondary.
10. Compare TabBarThemeData with direct TabBar properties.

================================================================================
*/
