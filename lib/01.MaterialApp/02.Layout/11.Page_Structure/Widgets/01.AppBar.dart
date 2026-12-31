import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const AppBarPracticeApp());

class AppBarPracticeApp extends StatelessWidget {
  const AppBarPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 2,
        child: Builder(
          builder: (context) => Scaffold(
          appBar: AppBar(
            title: const Text('AppBar Practice'),
            leading: IconButton(
              tooltip: 'Open menu',
              icon: const Icon(Icons.menu),
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Menu action selected')),
              ),
            ),
            actions: [
              IconButton(
                tooltip: 'Search',
                icon: const Icon(Icons.search),
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Search action selected')),
                ),
              ),
              PopupMenuButton<String>(
                onSelected: (value) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Selected: $value')),
                  );
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(value: 'settings', child: Text('Settings')),
                  PopupMenuItem(value: 'help', child: Text('Help')),
                ],
              ),
            ],
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Overview'),
                Tab(text: 'Details'),
              ],
            ),
          ),
          body: const TabBarView(
            children: [
              Center(child: Text('Overview page')),
              Center(child: Text('Details page')),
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

1. AppBar Scaffold.appBar slot-এ fixed top app bar হিসেবে রাখা হয়েছে।
2. title প্রধান page title দেখায়।
3. leading-এ menu IconButton রাখা হয়েছে।
4. actions-এ Search IconButton ও PopupMenuButton রাখা হয়েছে।
5. bottom-এ TabBar দেখানো হয়েছে।
6. DefaultTabController TabBar ও TabBarView-এর controller সরবরাহ করে।
7. AppBar নিজে scroll-aware নয়; scrollable/collapsing header-এর জন্য SliverAppBar ব্যবহার হয়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – APPBAR
================================================================================

📌 AppBar-এর কাজ:
   - Material Design page-এর top toolbar তৈরি করে।
   - Title, leading navigation, action buttons এবং optional bottom widget দেখায়।
   - সাধারণত Scaffold.appBar property-তে ব্যবহার হয়।

📌 Widget type:
   - AppBar একটি StatefulWidget।
   - PreferredSizeWidget implement করে; Scaffold এর preferred height ব্যবহার করে।

📌 প্রধান slots:
   1. leading: Back/menu/navigation control।
   2. title: Page-এর প্রধান title।
   3. actions: Search, notification, overflow menu ইত্যাদি।
   4. bottom: TabBar-এর মতো PreferredSizeWidget।
   5. flexibleSpace: Toolbar ও bottom-এর পেছনে layered content।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. automaticallyImplyLeading default true।
   2. automaticallyImplyActions default true।
   3. primary default true; status bar top padding include করে।
   4. toolbarHeight null হলে theme/framework default ব্যবহার হয়।
   5. bottomOpacity ও toolbarOpacity default 1.0।
   6. elevation ও scrolledUnderElevation Material shadow নিয়ন্ত্রণ করে।
   7. notificationPredicate nested scroll notification filter করতে পারে।
   8. AppBar fixed-height; collapsing/floating behavior দরকার হলে SliverAppBar ব্যবহার করো।

📌 শেখার লক্ষ্য:
   - AppBar-এর leading/title/actions/bottom slots বোঝা।
   - Scaffold.appBar-এ AppBar ব্যবহার করা।
   - Automatic leading/action behavior বোঝা।
   - AppBar ও SliverAppBar-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – APPBAR
================================================================================

AppBar({
  Key? key,
  Widget? leading,
  bool automaticallyImplyLeading = true,
  Widget? title,
  List<Widget>? actions,
  bool automaticallyImplyActions = true,
  Widget? flexibleSpace,
  PreferredSizeWidget? bottom,
  double? elevation,
  double? scrolledUnderElevation,
  ScrollNotificationPredicate notificationPredicate =
      defaultScrollNotificationPredicate,
  Color? shadowColor,
  Color? surfaceTintColor,
  ShapeBorder? shape,
  Color? backgroundColor,
  Color? foregroundColor,
  IconThemeData? iconTheme,
  IconThemeData? actionsIconTheme,
  bool primary = true,
  bool? centerTitle,
  bool excludeHeaderSemantics = false,
  double? titleSpacing,
  double toolbarOpacity = 1.0,
  double bottomOpacity = 1.0,
  double? toolbarHeight,
  double? leadingWidth,
  TextStyle? toolbarTextStyle,
  TextStyle? titleTextStyle,
  SystemUiOverlayStyle? systemOverlayStyle,
  bool forceMaterialTransparency = false,
  bool useDefaultSemanticsOrder = true,
  Clip? clipBehavior,
  EdgeInsetsGeometry? actionsPadding,
  bool animateColor = false,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. leading → Widget?
   - Title-এর আগে navigation widget।

3. automaticallyImplyLeading → bool
   - Default true।
   - leading null হলে Drawer-এর menu button বা Navigator-এর BackButton imply করে।

4. title → Widget?
   - AppBar-এর প্রধান title widget।

5. actions → List<Widget>?
   - Title-এর পরে trailing action widgets।

6. automaticallyImplyActions → bool
   - Default true।
   - actions null/empty হলে Scaffold.endDrawer-এর জন্য implied action যোগ করতে পারে।

7. flexibleSpace → Widget?
   - Toolbar ও bottom-এর পেছনে stack করা widget।

8. bottom → PreferredSizeWidget?
   - AppBar-এর নিচে widget; সাধারণত TabBar।

9. elevation → double?
   - AppBar-এর Material elevation।

10. scrolledUnderElevation → double?
    - Content AppBar-এর নিচে scroll করলে elevation।

11. notificationPredicate → ScrollNotificationPredicate
    - Default defaultScrollNotificationPredicate।
    - কোন ScrollNotification elevation/scroll state-এর জন্য গ্রহণ হবে তা নির্ধারণ করে।

12. shadowColor → Color?
    - Material shadow color।

13. surfaceTintColor → Color?
    - Material surface tint color।

14. shape → ShapeBorder?
    - AppBar Material-এর shape ও shadow shape।

15. backgroundColor → Color?
    - AppBar background color।

16. foregroundColor → Color?
    - Title ও icon-এর default foreground color।

17. iconTheme → IconThemeData?
    - Leading/toolbar icon theme।

18. actionsIconTheme → IconThemeData?
    - Actions icon theme।

19. primary → bool
    - Default true।
    - Status bar-এর top system padding include করবে কি না।

20. centerTitle → bool?
    - Title center align হবে কি না।

21. excludeHeaderSemantics → bool
    - Default false।
    - Title-এর header semantics exclude করবে কি না।

22. titleSpacing → double?
    - Title-এর horizontal spacing।

23. toolbarOpacity → double
    - Default 1.0।
    - Toolbar part-এর opacity।

24. bottomOpacity → double
    - Default 1.0।
    - Bottom widget-এর opacity।

25. toolbarHeight → double?
    - Toolbar row-এর height।
    - null হলে AppBarTheme/framework default ব্যবহার হয়।

26. leadingWidth → double?
    - Leading widget-এর width।

27. toolbarTextStyle → TextStyle?
    - Leading ও actions-এর default text style।

28. titleTextStyle → TextStyle?
    - Title-এর default text style।

29. systemOverlayStyle → SystemUiOverlayStyle?
    - Status/navigation system bar appearance।

30. forceMaterialTransparency → bool
    - Default false।
    - true হলে AppBar MaterialType.transparency ব্যবহার করে।

31. useDefaultSemanticsOrder → bool
    - Default true।
    - Default accessibility traversal order ব্যবহার করবে কি না।

32. clipBehavior → Clip?
    - AppBar content clipping behavior।

33. actionsPadding → EdgeInsetsGeometry?
    - Actions group ও AppBar-এর end edge-এর মাঝের padding।
    - Default zero।

34. animateColor → bool
    - Default false।
    - AppBar background color পরিবর্তন animate করবে কি না।

================================================================================
🇧🇩 4.1 APPBAR – IMPORTANT PROPERTIES AND STATIC METHOD
================================================================================

1. preferredSize → Size
   - PreferredSizeWidget-এর height।
   - Toolbar height ও bottom.preferredSize.height-এর যোগফল।

2. AppBar.preferredHeightFor(
     BuildContext context,
     Size preferredSize,
   ) → double
   - Scaffold-এর জন্য effective AppBar height হিসাব করে।
   - AppBar.toolbarHeight null এবং AppBarTheme.toolbarHeight non-null হলে
     theme toolbar height ও bottom height ব্যবহার করে।

3. automaticallyImplyLeading
   - Drawer থাকলে menu button; Navigator pop সম্ভব হলে back button imply করতে পারে।

4. automaticallyImplyActions
   - End drawer থাকলে implied action button যোগ করতে পারে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Scaffold
   - AppBar-কে fixed top slot-এ রাখে।

2. AppBarTheme
   - Descendant AppBar-এর common visual configuration দেয়।

3. AppBarThemeData
   - AppBar theme properties ধারণ করে।

4. SliverAppBar
   - CustomScrollView-এর জন্য scroll-aware/collapsing app bar।

5. TabBar
   - AppBar.bottom-এ tab navigation দেখায়।

6. IconButton
   - AppBar action button তৈরি করে।

7. PopupMenuButton
   - Less-common actions overflow menu-তে রাখে।

8. PreferredSizeWidget
   - Preferred size expose করা widget-এর interface।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic AppBar

Scaffold(
  appBar: AppBar(
    title: const Text('Home'),
  ),
  body: const Center(child: Text('Content')),
);

📌 B. Custom leading

AppBar(
  leading: IconButton(
    icon: const Icon(Icons.menu),
    onPressed: () {
      Scaffold.of(context).openDrawer();
    },
  ),
);

📌 C. Actions

AppBar(
  title: const Text('Home'),
  actions: [
    IconButton(
      icon: const Icon(Icons.search),
      onPressed: () {},
    ),
    IconButton(
      icon: const Icon(Icons.notifications),
      onPressed: () {},
    ),
  ],
);

📌 D. TabBar in bottom

DefaultTabController(
  length: 2,
  child: Scaffold(
    appBar: AppBar(
      title: const Text('Tabs'),
      bottom: const TabBar(
        tabs: [
          Tab(text: 'One'),
          Tab(text: 'Two'),
        ],
      ),
    ),
    body: const TabBarView(
      children: [
        Center(child: Text('One')),
        Center(child: Text('Two')),
      ],
    ),
  ),
);

📌 E. Disable automatic leading

AppBar(
  automaticallyImplyLeading: false,
  title: const Text('No automatic leading'),
);

📌 F. Custom elevation on scroll

AppBar(
  scrolledUnderElevation: 4,
  shadowColor: Colors.black,
  title: const Text('Scrolled under'),
);

📌 G. Theme-wide AppBar style

ThemeData(
  appBarTheme: const AppBarThemeData(
    centerTitle: true,
    elevation: 0,
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- AppBar
- Scaffold
- PreferredSizeWidget
- AppBarTheme
- AppBarThemeData
- SliverAppBar
- TabBar
- TabBarView
- IconButton
- PopupMenuButton
- SystemUiOverlayStyle
- ScrollNotificationPredicate

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create an AppBar with title and leading icon.
2. Add Search and Notification IconButtons in actions.
3. Add a PopupMenuButton for secondary actions.
4. Disable automaticallyImplyLeading.
5. Add a TabBar in bottom.
6. Change centerTitle and titleSpacing.
7. Change backgroundColor and foregroundColor.
8. Compare elevation and scrolledUnderElevation.
9. Configure AppBarThemeData.
10. Compare AppBar with SliverAppBar.

================================================================================
*/
