import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(theme: ThemeData(colorSchemeSeed: Colors.teal), home: AdaptiveScaffoldExample());
  }
}

class AdaptiveScaffoldExample extends StatefulWidget {
  const AdaptiveScaffoldExample({super.key});

  @override
  State<AdaptiveScaffoldExample> createState() =>
      _AdaptiveScaffoldExampleState();
}

class _AdaptiveScaffoldExampleState extends State<AdaptiveScaffoldExample> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    Center(child: Text('Home Page', style: TextStyle(fontSize: 24))),
    Center(child: Text('Search Page', style: TextStyle(fontSize: 24))),
    Center(child: Text('Profile Page', style: TextStyle(fontSize: 24))),
  ];

  final List<NavigationDestination> destinations = const [
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home),
      label: 'Home',
    ),
    NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
    NavigationDestination(
      icon: Icon(Icons.person_outline),
      selectedIcon: Icon(Icons.person),
      label: 'Profile',
    ),
  ];

  final List<NavigationRailDestination> railDestinations = const [
    NavigationRailDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home),
      label: Text('Home'),
    ),
    NavigationRailDestination(icon: Icon(Icons.search), label: Text('Search')),
    NavigationRailDestination(
      icon: Icon(Icons.person_outline),
      selectedIcon: Icon(Icons.person),
      label: Text('Profile'),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isWideScreen = constraints.maxWidth >= 600;

        return Scaffold(
          appBar: AppBar(title: const Text('Adaptive Scaffold')),
          body: Row(
            children: [
              if (isWideScreen)
                NavigationRail(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: (index) {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  labelType: NavigationRailLabelType.all,
                  destinations: railDestinations,
                ),
              Expanded(child: pages[selectedIndex]),
            ],
          ),
          bottomNavigationBar: isWideScreen
              ? null
              : NavigationBar(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: (index) {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  destinations: destinations,
                ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Floating Action Button pressed')),
              );
            },
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }
}

/*
================================================================================
01. COMPLETE RUNNABLE EXAMPLE
================================================================================

এই উদাহরণে screen width অনুযায়ী navigation layout পরিবর্তন করা হয়েছে।

Mobile:
  - NavigationBar
  - Bottom navigation

Tablet/Desktop:
  - NavigationRail
  - Side navigation

LayoutBuilder ব্যবহার করে available width পরীক্ষা করা হয়েছে।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. StatefulWidget

   Navigation selection পরিবর্তন হওয়ার কারণে StatefulWidget ব্যবহার করা হয়েছে।

2. selectedIndex

   বর্তমানে কোন navigation item selected আছে তা সংরক্ষণ করে।

3. pages

   প্রতিটি navigation item-এর সংশ্লিষ্ট page widget-এর list।

4. destinations

   NavigationBar-এর জন্য NavigationDestination-এর list।

5. railDestinations

   NavigationRail-এর জন্য NavigationRailDestination-এর list।

6. LayoutBuilder

   Parent থেকে পাওয়া constraints ব্যবহার করে responsive layout তৈরি করে।

7. constraints.maxWidth

   Available width পরীক্ষা করে।

8. NavigationRail

   Wide screen-এ side navigation দেখায়।

9. NavigationBar

   Narrow screen-এ bottom navigation দেখায়।

10. onDestinationSelected

    User navigation item নির্বাচন করলে selectedIndex পরিবর্তন করে।

11. setState()

    State পরিবর্তনের পর UI rebuild করে।

12. Expanded

    Row-এর অবশিষ্ট horizontal space ব্যবহার করে।

13. FloatingActionButton

    একটি floating action button প্রদর্শন করে।

================================================================================
03. LEARNING TOPIC / WIDGET FOCUSED EXPLANATION
================================================================================

Adaptive Scaffold কী?

Adaptive Scaffold হলো এমন একটি application layout pattern,
যেখানে screen size বা platform অনুযায়ী application-এর
navigation এবং layout পরিবর্তন করা হয়।

গুরুত্বপূর্ণ বিষয়:

Flutter Material library-তে AdaptiveScaffold নামে
কোনো built-in widget নেই।

নিজস্ব adaptive scaffold তৈরি করতে সাধারণত ব্যবহার করা হয়:

- Scaffold
- LayoutBuilder
- NavigationBar
- NavigationRail
- Drawer
- MediaQuery

Responsive Navigation:

1. Mobile

   ছোট screen-এ bottom navigation ব্যবহার করা সুবিধাজনক।

2. Tablet

   বেশি জায়গা থাকলে NavigationRail ব্যবহার করা যায়।

3. Desktop

   NavigationRail অথবা permanent NavigationDrawer ব্যবহার করা যায়।

Breakpoint:

এই উদাহরণে 600 logical pixels breakpoint হিসেবে ব্যবহার করা হয়েছে।

constraints.maxWidth < 600:
  NavigationBar

constraints.maxWidth >= 600:
  NavigationRail

এটি একটি উদাহরণভিত্তিক breakpoint; সব application-এর জন্য
একই breakpoint ব্যবহার করা বাধ্যতামূলক নয়।

Adaptive বনাম Responsive:

Responsive:
  Available screen space অনুযায়ী layout-এর size ও arrangement পরিবর্তন করে।

Adaptive:
  Screen size, platform ও interaction pattern অনুযায়ী
  উপযুক্ত UI component নির্বাচন করে।

================================================================================
04. MAIN API REFERENCE
================================================================================

A. Scaffold

Material application-এর basic visual layout structure।

গুরুত্বপূর্ণ properties:

- appBar
- body
- floatingActionButton
- floatingActionButtonLocation
- floatingActionButtonAnimator
- persistentFooterButtons
- drawer
- endDrawer
- bottomNavigationBar
- bottomSheet
- backgroundColor
- resizeToAvoidBottomInset
- primary
- extendBody
- extendBodyBehindAppBar
- drawerScrimColor
- drawerEdgeDragWidth
- drawerEnableOpenDragGesture
- endDrawerEnableOpenDragGesture

B. LayoutBuilder

Parent constraints অনুযায়ী widget build করে।

গুরুত্বপূর্ণ properties:

- builder

Builder callback-এর গুরুত্বপূর্ণ values:

- context
- constraints

BoxConstraints-এর গুরুত্বপূর্ণ properties:

- maxWidth
- maxHeight
- minWidth
- minHeight

C. NavigationBar

Material bottom navigation component।

গুরুত্বপূর্ণ properties:

- selectedIndex
- destinations
- onDestinationSelected
- backgroundColor
- elevation
- height
- indicatorColor
- indicatorShape
- labelBehavior
- animationDuration
- surfaceTintColor

D. NavigationDestination

NavigationBar-এর destination widget।

গুরুত্বপূর্ণ properties:

- icon
- selectedIcon
- label
- tooltip
- enabled

E. NavigationRail

Material side navigation component।

গুরুত্বপূর্ণ properties:

- selectedIndex
- destinations
- onDestinationSelected
- labelType
- leading
- trailing
- backgroundColor
- elevation
- groupAlignment
- extended
- minWidth
- minExtendedWidth
- indicatorColor
- indicatorShape
- useIndicator
- selectedIconTheme
- unselectedIconTheme
- selectedLabelTextStyle
- unselectedLabelTextStyle

F. NavigationRailDestination

NavigationRail-এর destination widget।

গুরুত্বপূর্ণ properties:

- icon
- selectedIcon
- label
- indicatorShape
- padding

================================================================================
05. RELATED API REFERENCE
================================================================================

A. NavigationDrawer

Material navigation drawer widget।

B. NavigationDrawerDestination

NavigationDrawer-এর destination widget।

C. MediaQuery

Screen size এবং device-related information পাওয়া যায়।

গুরুত্বপূর্ণ properties:

- size
- devicePixelRatio
- padding
- viewInsets
- orientation

D. Expanded

Row বা Column-এর available space ব্যবহার করে।

গুরুত্বপূর্ণ properties:

- flex
- child

E. State Management

StatefulWidget-এর গুরুত্বপূর্ণ methods:

- createState()
- setState()
- build()

F. ScaffoldMessenger

SnackBar এবং Material banner প্রদর্শনের জন্য ব্যবহৃত হয়।

G. FloatingActionButton

Primary floating action প্রদর্শন করে।

গুরুত্বপূর্ণ properties:

- onPressed
- child
- tooltip
- backgroundColor
- foregroundColor
- elevation
- shape
- mini

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

1. Breakpoint পরিবর্তন করুন।

   600 থেকে 800 logical pixels করে পরীক্ষা করুন।

2. NavigationRail extended করুন।

   extended: true ব্যবহার করে label এবং icon পাশাপাশি দেখুন।

3. NavigationRail labelType পরিবর্তন করুন।

   NavigationRailLabelType.none
   NavigationRailLabelType.selected
   NavigationRailLabelType.all

4. NavigationBar labelBehavior পরিবর্তন করুন।

5. NavigationDrawer ব্যবহার করে desktop navigation তৈরি করুন।

6. MediaQuery দিয়ে screen orientation পরীক্ষা করুন।

7. Navigation item বাড়িয়ে নতুন page যুক্ত করুন।

8. Navigation selection-এর জন্য আলাদা controller তৈরি করে পরীক্ষা করুন।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

Layout:
  - Scaffold
  - LayoutBuilder
  - Row
  - Column
  - Expanded
  - SizedBox
  - MediaQuery

Navigation:
  - NavigationBar
  - NavigationDestination
  - NavigationRail
  - NavigationRailDestination
  - NavigationDrawer
  - NavigationDrawerDestination

Action:
  - FloatingActionButton
  - ScaffoldMessenger
  - SnackBar

State:
  - StatefulWidget
  - State
  - setState()

Configuration:
  - BoxConstraints
  - NavigationRailLabelType
  - NavigationDestinationLabelBehavior

================================================================================
08. PRACTICE TASKS
================================================================================

1. তিনটি navigation item-এর পরিবর্তে পাঁচটি item তৈরি করুন।

2. Mobile-এ NavigationBar এবং desktop-এ NavigationRail দেখান।

3. Breakpoint 600 থেকে 768 করুন।

4. NavigationRail-এ extended mode চালু করুন।

5. NavigationBar-এর indicatorColor পরিবর্তন করুন।

6. NavigationDrawer দিয়ে একটি নতুন desktop layout তৈরি করুন।

7. প্রতিটি navigation item-এর জন্য আলাদা page তৈরি করুন।

8. FloatingActionButton চাপলে SnackBar দেখান।

================================================================================
*/
