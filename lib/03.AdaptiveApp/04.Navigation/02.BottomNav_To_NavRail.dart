import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: BottomNavToNavRailExample(),
    );
  }
}

class BottomNavToNavRailExample extends StatefulWidget {
  const BottomNavToNavRailExample({super.key});

  @override
  State<BottomNavToNavRailExample> createState() =>
      _BottomNavToNavRailExampleState();
}

class _BottomNavToNavRailExampleState extends State<BottomNavToNavRailExample> {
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
          appBar: AppBar(title: const Text('BottomNav to NavRail')),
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
                  labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
                  destinations: destinations,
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

এই উদাহরণে screen width অনুযায়ী Bottom Navigation থেকে NavigationRail-এ
পরিবর্তন দেখানো হয়েছে।

Mobile:
  NavigationBar

Tablet/Desktop:
  NavigationRail

একই selectedIndex দিয়ে উভয় navigation control পরিচালিত হয়েছে।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. StatefulWidget

   Navigation selection পরিবর্তন করার জন্য StatefulWidget ব্যবহার করা হয়েছে।

2. selectedIndex

   বর্তমানে নির্বাচিত navigation destination-এর index সংরক্ষণ করে।

3. pages

   Navigation item অনুযায়ী প্রদর্শিত page widget-এর list।

4. destinations

   NavigationBar-এর জন্য NavigationDestination-এর list।

5. railDestinations

   NavigationRail-এর জন্য NavigationRailDestination-এর list।

6. LayoutBuilder

   Parent-এর দেওয়া BoxConstraints অনুযায়ী layout তৈরি করে।

7. constraints.maxWidth

   Available width পরীক্ষা করে responsive layout নির্ধারণ করে।

8. NavigationBar

   Mobile layout-এ bottom navigation দেখায়।

9. NavigationRail

   Wide layout-এ side navigation দেখায়।

10. onDestinationSelected

    Destination নির্বাচন করলে callback চালু হয়।

11. setState()

    selectedIndex পরিবর্তন করে UI rebuild করে।

12. Expanded

    Row-এর অবশিষ্ট horizontal space ব্যবহার করে।

================================================================================
03. LEARNING TOPIC / WIDGET FOCUSED EXPLANATION
================================================================================

Bottom Navigation to NavigationRail কী?

এটি একটি responsive navigation pattern।

Screen ছোট হলে bottom navigation ব্যবহার করা হয়।
Screen বড় হলে একই navigation side rail হিসেবে দেখানো হয়।

NavigationBar:

- Screen-এর নিচে অবস্থান করে।
- সাধারণত mobile application-এ ব্যবহৃত হয়।
- একাধিক destination দেখায়।
- Selected destination highlight করে।

NavigationRail:

- Screen-এর পাশে অবস্থান করে।
- Tablet ও desktop application-এ উপযোগী।
- প্রয়োজন অনুযায়ী label ও icon দেখায়।
- Extended layout-ও তৈরি করা যায়।

Responsive breakpoint:

এই উদাহরণে 600 logical pixels ব্যবহার করা হয়েছে।

maxWidth < 600:
  NavigationBar

maxWidth >= 600:
  NavigationRail

গুরুত্বপূর্ণ:

এখানে navigation component পরিবর্তিত হলেও selectedIndex একই থাকে।
তাই mobile থেকে desktop layout-এ গেলেও selected destination বজায় থাকে।

NavigationBar এবং NavigationRail নিজেরা page routing পরিচালনা করে না।
এখানে parent State-এর মাধ্যমে page পরিবর্তন করা হয়েছে।

================================================================================
04. MAIN API REFERENCE
================================================================================

A. NavigationBar

Material bottom navigation widget।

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

B. NavigationDestination

NavigationBar-এর একটি destination।

গুরুত্বপূর্ণ properties:

- icon
- selectedIcon
- label
- tooltip
- enabled

C. NavigationDestinationLabelBehavior

NavigationBar-এর label প্রদর্শনের ধরন নির্ধারণ করে।

Enum values:

- alwaysShow
- alwaysHide
- onlyShowSelected

D. NavigationRail

Material side navigation widget।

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

E. NavigationRailDestination

NavigationRail-এর একটি destination।

গুরুত্বপূর্ণ properties:

- icon
- selectedIcon
- label
- indicatorShape
- padding

F. NavigationRailLabelType

NavigationRail-এর label প্রদর্শনের ধরন নির্ধারণ করে।

Enum values:

- none
- selected
- all

================================================================================
05. RELATED API REFERENCE
================================================================================

A. LayoutBuilder

Parent constraints অনুযায়ী layout তৈরি করে।

গুরুত্বপূর্ণ property:

- builder

Builder callback:

- context
- constraints

B. BoxConstraints

গুরুত্বপূর্ণ properties:

- minWidth
- maxWidth
- minHeight
- maxHeight

C. Scaffold

Material application-এর basic visual structure।

গুরুত্বপূর্ণ properties:

- appBar
- body
- drawer
- endDrawer
- bottomNavigationBar
- floatingActionButton
- bottomSheet
- backgroundColor

D. Row

Children-কে horizontal direction-এ সাজায়।

E. Expanded

Row বা Column-এর available space ব্যবহার করে।

F. StatefulWidget

State পরিবর্তনযোগ্য widget তৈরি করে।

G. setState()

State পরিবর্তনের পর widget rebuild করে।

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

1. Breakpoint পরিবর্তন করুন।

   600 থেকে 768 logical pixels করে পরীক্ষা করুন।

2. NavigationBar labelBehavior পরিবর্তন করুন।

   alwaysShow
   alwaysHide
   onlyShowSelected

3. NavigationRail labelType পরিবর্তন করুন।

   none
   selected
   all

4. NavigationRail extended mode চালু করুন।

   extended: true

5. NavigationRail-এর leading ও trailing ব্যবহার করুন।

6. NavigationBar-এর indicatorColor পরিবর্তন করুন।

7. Navigation destination-এর সংখ্যা বাড়ান।

8. MediaQuery এবং LayoutBuilder-এর পার্থক্য পরীক্ষা করুন।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

Navigation:
  - NavigationBar
  - NavigationDestination
  - NavigationRail
  - NavigationRailDestination
  - NavigationDestinationLabelBehavior
  - NavigationRailLabelType

Layout:
  - Scaffold
  - LayoutBuilder
  - BoxConstraints
  - Row
  - Expanded
  - MediaQuery

State:
  - StatefulWidget
  - State
  - setState()

================================================================================
08. PRACTICE TASKS
================================================================================

1. তিনটি destination-এর পরিবর্তে পাঁচটি destination তৈরি করুন।

2. Mobile-এ NavigationBar এবং desktop-এ NavigationRail দেখান।

3. Breakpoint 600 থেকে 768 করুন।

4. NavigationBar-এর labelBehavior পরিবর্তন করে দেখুন।

5. NavigationRail-এর labelType পরিবর্তন করে দেখুন।

6. NavigationRail extended mode চালু করুন।

7. প্রতিটি destination-এর জন্য আলাদা page content তৈরি করুন।

8. Navigation selection পরিবর্তন করে page content পরীক্ষা করুন।

================================================================================
*/
