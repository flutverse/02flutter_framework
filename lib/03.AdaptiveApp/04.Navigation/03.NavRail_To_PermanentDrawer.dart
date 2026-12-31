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
      home: NavRailToPermanentDrawerExample(),
    );
  }
}

class NavRailToPermanentDrawerExample extends StatefulWidget {
  const NavRailToPermanentDrawerExample({super.key});

  @override
  State<NavRailToPermanentDrawerExample> createState() =>
      _NavRailToPermanentDrawerExampleState();
}

class _NavRailToPermanentDrawerExampleState
    extends State<NavRailToPermanentDrawerExample> {
  int selectedIndex = 0;

  final List<String> titles = const ['Home', 'Favorites', 'Settings'];

  final List<IconData> icons = const [
    Icons.home_outlined,
    Icons.star_outline,
    Icons.settings_outlined,
  ];

  final List<Widget> pages = const [
    Center(child: Text('Home Page', style: TextStyle(fontSize: 24))),
    Center(child: Text('Favorites Page', style: TextStyle(fontSize: 24))),
    Center(child: Text('Settings Page', style: TextStyle(fontSize: 24))),
  ];

  void selectPage(int index) {
    setState(() {
      selectedIndex = index;
    });

    Navigator.of(context).maybePop();
  }

  Widget buildNavigationDrawer() {
    return NavigationDrawer(
      selectedIndex: selectedIndex,
      onDestinationSelected: selectPage,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(28, 24, 16, 12),
          child: Text('Application Menu', style: TextStyle(fontSize: 18)),
        ),
        for (int i = 0; i < titles.length; i++)
          NavigationDrawerDestination(
            icon: Icon(icons[i]),
            label: Text(titles[i]),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isWideScreen = constraints.maxWidth >= 800;

        return Scaffold(
          appBar: AppBar(title: const Text('NavRail to Permanent Drawer')),
          drawer: isWideScreen ? null : buildNavigationDrawer(),
          body: Row(
            children: [
              if (isWideScreen)
                SizedBox(width: 280, child: buildNavigationDrawer()),
              Expanded(child: pages[selectedIndex]),
            ],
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

এই উদাহরণে screen width অনুযায়ী NavigationDrawer-এর অবস্থান পরিবর্তন করা হয়েছে।

Mobile:
  - Scaffold.drawer
  - NavigationDrawer
  - Modal navigation drawer

Tablet/Desktop:
  - Row
  - SizedBox
  - NavigationDrawer
  - Permanent side navigation

উভয় layout একই selectedIndex state ব্যবহার করে।

================================================================================
02. CODE BREAKDOWN
================================================================================

1. StatefulWidget

   Navigation selection পরিবর্তনের জন্য StatefulWidget ব্যবহার করা হয়েছে।

2. selectedIndex

   বর্তমানে নির্বাচিত navigation destination-এর index সংরক্ষণ করে।

3. titles

   Navigation item-এর title সংরক্ষণ করে।

4. icons

   Navigation item-এর icon সংরক্ষণ করে।

5. pages

   প্রতিটি navigation item-এর সংশ্লিষ্ট page widget-এর list।

6. selectPage()

   Navigation destination নির্বাচন করলে selectedIndex পরিবর্তন করে।

7. NavigationDrawer

   Navigation drawer তৈরি করে।

8. selectedIndex

   কোন destination নির্বাচিত তা নির্ধারণ করে।

9. onDestinationSelected

   Destination নির্বাচন করলে callback চালু হয়।

10. LayoutBuilder

    Available width অনুযায়ী layout পরিবর্তন করে।

11. Scaffold.drawer

    Mobile layout-এ modal drawer প্রদর্শন করে।

12. SizedBox

    Desktop layout-এ drawer-এর width নির্ধারণ করে।

13. Row

    Permanent drawer এবং page content পাশাপাশি রাখে।

14. Expanded

    Main content-এর জন্য অবশিষ্ট space ব্যবহার করে।

================================================================================
03. LEARNING TOPIC / WIDGET FOCUSED EXPLANATION
================================================================================

NavigationRail to Permanent Drawer কী?

এটি responsive navigation pattern, যেখানে screen size অনুযায়ী
navigation component ও layout পরিবর্তন করা হয়।

Mobile Layout:

  Scaffold
    ├── AppBar
    ├── Drawer
    │    └── NavigationDrawer
    └── Body

Mobile-এ drawer সাধারণত প্রয়োজন অনুযায়ী খোলা হয়।
এটি content-এর উপর overlay হিসেবে প্রদর্শিত হয়।

Desktop Layout:

  Scaffold
    ├── AppBar
    └── Body
         └── Row
              ├── Permanent NavigationDrawer
              └── Main Content

Desktop-এ navigation drawer সবসময় দৃশ্যমান থাকে।
এটি main content-এর পাশে অবস্থান করে।

Permanent Drawer:

Flutter-এ PermanentDrawer নামে আলাদা কোনো built-in widget নেই।

একটি NavigationDrawer-কে Row বা অন্য suitable layout-এর মধ্যে
রেখে স্থায়ীভাবে প্রদর্শন করা যায়।

NavigationDrawer বনাম Drawer:

Drawer:
  Scaffold-এর drawer property-তে ব্যবহৃত হয়।
  সাধারণত modal navigation panel।

NavigationDrawer:
  Material navigation destination প্রদর্শনের widget।
  Modal অথবা permanent উভয় layout-এ ব্যবহার করা যায়।

NavigationRail:
  Compact side navigation component।
  সাধারণত icon ও label দিয়ে navigation দেখায়।

================================================================================
04. MAIN API REFERENCE
================================================================================

A. NavigationDrawer

Material navigation drawer widget।

গুরুত্বপূর্ণ properties:

- selectedIndex
- onDestinationSelected
- children
- backgroundColor
- elevation
- shadowColor
- surfaceTintColor
- indicatorColor
- indicatorShape
- tilePadding

B. NavigationDrawerDestination

NavigationDrawer-এর destination widget।

গুরুত্বপূর্ণ properties:

- icon
- selectedIcon
- label
- enabled

C. Drawer

Scaffold-এর modal drawer widget।

গুরুত্বপূর্ণ properties:

- child
- backgroundColor
- elevation
- shadowColor
- surfaceTintColor
- shape
- width
- semanticLabel
- clipBehavior
- alignment

D. DrawerHeader

Drawer-এর header section তৈরি করে।

গুরুত্বপূর্ণ properties:

- child
- decoration
- margin
- padding
- duration
- curve

E. NavigationRail

Side navigation widget।

গুরুত্বপূর্ণ properties:

- selectedIndex
- destinations
- onDestinationSelected
- labelType
- leading
- trailing
- extended
- minWidth
- minExtendedWidth
- indicatorColor
- useIndicator

================================================================================
05. RELATED API REFERENCE
================================================================================

A. Scaffold

Application-এর basic Material layout structure।

গুরুত্বপূর্ণ properties:

- appBar
- body
- drawer
- endDrawer
- drawerScrimColor
- drawerEdgeDragWidth
- drawerEnableOpenDragGesture
- bottomNavigationBar

B. LayoutBuilder

Parent constraints অনুযায়ী responsive layout তৈরি করে।

গুরুত্বপূর্ণ callback values:

- context
- constraints

C. BoxConstraints

গুরুত্বপূর্ণ properties:

- minWidth
- maxWidth
- minHeight
- maxHeight

D. Row

Children-কে horizontal direction-এ সাজায়।

E. Expanded

Row বা Column-এর অবশিষ্ট space ব্যবহার করে।

F. SizedBox

Width ও height নির্ধারণ করে।

G. Navigator

Navigation route পরিচালনা করে।

গুরুত্বপূর্ণ methods:

- pop()
- maybePop()
- push()
- pushReplacement()

H. StatefulWidget

State পরিবর্তনযোগ্য widget তৈরি করে।

================================================================================
06. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

1. Permanent drawer-এর width 280 থেকে 320 করুন।

2. Mobile drawer-এর backgroundColor পরিবর্তন করুন।

3. NavigationDrawer-এর indicatorColor পরিবর্তন করুন।

4. NavigationDrawer-এর মধ্যে DrawerHeader যোগ করুন।

5. NavigationDrawer-এর মধ্যে Divider যোগ করুন।

6. Navigation destination-এর সংখ্যা বাড়ান।

7. Desktop layout-এ NavigationRail ব্যবহার করে তুলনা করুন।

8. Breakpoint 800 থেকে 1000 করে পরীক্ষা করুন।

9. End drawer ব্যবহার করে পরীক্ষা করুন।

10. Modal ও permanent navigation-এর পার্থক্য পর্যবেক্ষণ করুন।

================================================================================
07. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

Navigation:
  - NavigationDrawer
  - NavigationDrawerDestination
  - NavigationRail
  - NavigationRailDestination

Drawer:
  - Drawer
  - DrawerHeader
  - UserAccountsDrawerHeader

Layout:
  - Scaffold
  - LayoutBuilder
  - Row
  - Expanded
  - SizedBox
  - Padding

State:
  - StatefulWidget
  - State
  - setState()

Navigation:
  - Navigator
  - BuildContext

================================================================================
08. PRACTICE TASKS
================================================================================

1. Mobile-এ modal NavigationDrawer তৈরি করুন।

2. Desktop-এ permanent NavigationDrawer তৈরি করুন।

3. Breakpoint 800 থেকে 1000 করুন।

4. NavigationDrawer-এ পাঁচটি destination যোগ করুন।

5. প্রতিটি destination-এর জন্য আলাদা page content তৈরি করুন।

6. Selected destination-এর indicatorColor পরিবর্তন করুন।

7. DrawerHeader যোগ করে profile section তৈরি করুন।

8. NavigationDrawer এবং NavigationRail-এর পার্থক্য লিখুন।

================================================================================
*/
