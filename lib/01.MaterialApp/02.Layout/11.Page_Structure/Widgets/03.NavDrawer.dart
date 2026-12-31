import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const NavigationDrawerPracticeApp());

class NavigationDrawerPracticeApp extends StatelessWidget {
  const NavigationDrawerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)),
      home: const NavigationDrawerPracticePage(),
    );
  }
}

class NavigationDrawerPracticePage extends StatefulWidget {
  const NavigationDrawerPracticePage({super.key});

  @override
  State<NavigationDrawerPracticePage> createState() =>
      _NavigationDrawerPracticePageState();
}

class _NavigationDrawerPracticePageState
    extends State<NavigationDrawerPracticePage> {
  int _selectedIndex = 0;

  static const List<String> _pageTitles = [
    'Overview',
    'Study',
    'Resources',
    'Profile',
  ];

  void _onDestinationSelected(int index) {
    setState(() => _selectedIndex = index);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('NavigationDrawer Practice')),
      drawer: NavigationDrawer(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onDestinationSelected,
        header: const Padding(
          padding: EdgeInsets.fromLTRB(28, 24, 16, 12),
          child: Text(
            'Application Menu',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        children: const [
          NavigationDrawerDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: Text('Overview'),
          ),
          NavigationDrawerDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school),
            label: Text('Study'),
          ),
          NavigationDrawerDestination(
            icon: Icon(Icons.folder_outlined),
            selectedIcon: Icon(Icons.folder),
            label: Text('Resources'),
          ),
          Divider(indent: 28, endIndent: 28),
          Padding(
            padding: EdgeInsets.fromLTRB(28, 12, 16, 8),
            child: Text('Account'),
          ),
          NavigationDrawerDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: Text('Profile'),
          ),
        ],
      ),
      body: Center(
        child: Text(
          'Current page: ${_pageTitles[_selectedIndex]}',
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. NavigationDrawerPracticePage selected destination index State-এ রাখে।
2. Scaffold.drawer-এ NavigationDrawer দেওয়া হয়েছে।
3. header drawer-এর উপরের heading area তৈরি করে।
4. children list-এ NavigationDrawerDestination এবং custom Divider/Padding রাখা হয়েছে।
5. selectedIndex current selected destination নির্ধারণ করে।
6. onDestinationSelected selected destination-এর index ফেরত দেয়।
7. _onDestinationSelected setState() দিয়ে index update করে এবং Navigator.pop()
   দিয়ে drawer বন্ধ করে।
8. AppBar Scaffold.drawer উপস্থিতি দেখে automatically menu button যোগ করে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – NAVIGATIONDRAWER
================================================================================

📌 NavigationDrawer-এর কাজ:
   - Material 3 navigation drawer তৈরি করে।
   - Primary application destinations এবং custom section headings/dividers দেখায়।
   - Drawer-এর মতো Scaffold.drawer-এ ব্যবহার করা যায়।

📌 Widget type:
   - NavigationDrawer একটি StatelessWidget; destination selection parent-এর selectedIndex দিয়ে controlled হয়।
   - selectedIndex parent থেকে controlled হয়।
   - এটি NavigationDrawerDestination widgets-এর selected state নিজে manage করে না;
     parent callback-এর মাধ্যমে index update করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. children required।
   2. children list-এ NavigationDrawerDestination ও custom widgets থাকতে পারে।
   3. selectedIndex default 0।
   4. selectedIndex null হলে কোনো destination selected থাকে না।
   5. onDestinationSelected selected destination-এর group index ফেরত দেয়।
   6. header drawer-এর উপরে এবং footer drawer-এর নিচে থাকে।
   7. indicatorColor ও indicatorShape selected destination indicator configure করে।
   8. tilePadding destination tile-এর horizontal padding নির্ধারণ করে।
   9. Scaffold.drawer-এ থাকলে AppBar automatically menu button দেখাতে পারে।

📌 selectedIndex:
   - এটি children list-এর raw index নয়; NavigationDrawerDestination group-এর index।
   - Custom heading/Divider children selectedIndex গণনায় destination হিসেবে ধরা হয় না।

📌 Drawer বনাম NavigationDrawer:
   - Drawer: একটি child widget নেয়; সাধারণত ListView + DrawerHeader + ListTile।
   - NavigationDrawer: children list নেয়; NavigationDrawerDestination-এর জন্য
     built-in selected indicator ও destination selection behavior দেয়।
   - Material 3 app-এর জন্য NavigationDrawer preferred।

📌 শেখার লক্ষ্য:
   - Material 3 NavigationDrawer তৈরি করা।
   - NavigationDrawerDestination ব্যবহার করা।
   - selectedIndex ও onDestinationSelected পরিচালনা করা।
   - Custom header/footer/section content যোগ করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – NAVIGATIONDRAWER
================================================================================

const NavigationDrawer({
  Key? key,
  required List<Widget> children,
  Widget? header,
  Widget? footer,
  Color? backgroundColor,
  Color? shadowColor,
  Color? surfaceTintColor,
  double? elevation,
  Color? indicatorColor,
  ShapeBorder? indicatorShape,
  ValueChanged<int>? onDestinationSelected,
  int? selectedIndex = 0,
  EdgeInsetsGeometry tilePadding =
      const EdgeInsets.symmetric(horizontal: 12.0),
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. children → List<Widget>
   - Required।
   - NavigationDrawer-এর content list।
   - NavigationDrawerDestination ও custom widgets থাকতে পারে।

3. header → Widget?
   - Drawer-এর উপরের header content।

4. footer → Widget?
   - Drawer-এর নিচের footer content।

5. backgroundColor → Color?
   - Drawer Material background color।

6. shadowColor → Color?
   - Drawer shadow color।

7. surfaceTintColor → Color?
   - Material 3 surface tint color।

8. elevation → double?
   - Drawer Material elevation।

9. indicatorColor → Color?
   - Selected destination indicator color।

10. indicatorShape → ShapeBorder?
    - Selected destination indicator shape।

11. onDestinationSelected → ValueChanged<int>?
    - Destination select হলে destination group-এর index callback।

12. selectedIndex → int?
    - Default 0।
    - Current selected destination index।
    - null হলে কোনো destination selected নয়।

13. tilePadding → EdgeInsetsGeometry
    - Default EdgeInsets.symmetric(horizontal: 12.0)।
    - Destination tile-এর padding।

================================================================================
🇧🇩 4.1 NAVIGATIONDRAWERDESTINATION – CONSTRUCTOR
================================================================================

const NavigationDrawerDestination({
  Key? key,
  Color? backgroundColor,
  required Widget icon,
  Widget? selectedIcon,
  required Widget label,
  bool enabled = true,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. backgroundColor → Color?
   - Destination-এর background color।

3. icon → Widget
   - Required।
   - Unselected state-এর icon।

4. selectedIcon → Widget?
   - Selected state-এর icon।
   - null হলে icon-ই ব্যবহার হয়।

5. label → Widget
   - Required।
   - Destination-এর text label।

6. enabled → bool
   - Default true।
   - Destination select করা যাবে কি না।

================================================================================
🇧🇩 4.2 NAVIGATIONDRAWERTHEMEDATA – IMPORTANT CONFIGURATION
================================================================================

NavigationDrawerThemeData({
  double? tileHeight,
  Color? backgroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  Color? indicatorColor,
  ShapeBorder? indicatorShape,
  Size? indicatorSize,
  WidgetStateProperty<TextStyle?>? labelTextStyle,
  WidgetStateProperty<IconThemeData?>? iconTheme,
})

📌 Important Properties:
   - tileHeight: Destination tile height।
   - backgroundColor: Drawer background।
   - elevation: Drawer elevation।
   - shadowColor: Shadow color।
   - surfaceTintColor: Surface tint।
   - indicatorColor: Selected indicator color।
   - indicatorShape: Selected indicator shape।
   - indicatorSize: Indicator size।
   - labelTextStyle: Selected/unselected label style।
   - iconTheme: Destination icon theme।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Scaffold.drawer
   - NavigationDrawer-কে start-side drawer হিসেবে দেখায়।

2. Drawer
   - Material 2-style navigation panel।

3. NavigationDrawerDestination
   - NavigationDrawer-এর selectable destination item।

4. NavigationDrawerTheme
   - Descendant NavigationDrawer-এর theme দেয়।

5. NavigationDrawerThemeData
   - NavigationDrawer visual configuration ধারণ করে।

6. DrawerHeader
   - Drawer-এর header widget; সাধারণত Drawer-এর সঙ্গে ব্যবহার হয়।

7. ListTile
   - Drawer-এর custom navigation row তৈরি করতে পারে।

8. NavigationRail
   - Medium/large layout-এর জন্য side navigation component।

9. NavigationBar
   - Bottom navigation component।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic NavigationDrawer

NavigationDrawer(
  selectedIndex: selectedIndex,
  onDestinationSelected: (index) {
    setState(() => selectedIndex = index);
  },
  children: const [
    NavigationDrawerDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home),
      label: Text('Home'),
    ),
    NavigationDrawerDestination(
      icon: Icon(Icons.settings_outlined),
      selectedIcon: Icon(Icons.settings),
      label: Text('Settings'),
    ),
  ],
);

📌 B. Add a header and footer

NavigationDrawer(
  header: const Padding(
    padding: EdgeInsets.all(24),
    child: Text('Application'),
  ),
  footer: const Padding(
    padding: EdgeInsets.all(16),
    child: Text('Version 1.0'),
  ),
  children: const [
    NavigationDrawerDestination(
      icon: Icon(Icons.home_outlined),
      label: Text('Home'),
    ),
  ],
);

📌 C. Add a section heading and divider

NavigationDrawer(
  children: const [
    Padding(
      padding: EdgeInsets.all(16),
      child: Text('MAIN MENU'),
    ),
    NavigationDrawerDestination(
      icon: Icon(Icons.home_outlined),
      label: Text('Home'),
    ),
    Divider(),
    Padding(
      padding: EdgeInsets.all(16),
      child: Text('ACCOUNT'),
    ),
    NavigationDrawerDestination(
      icon: Icon(Icons.person_outline),
      label: Text('Profile'),
    ),
  ],
);

📌 D. Disable a destination

const NavigationDrawerDestination(
  icon: Icon(Icons.lock_outline),
  label: Text('Restricted'),
  enabled: false,
);

📌 E. Customize indicator

NavigationDrawer(
  indicatorColor: Colors.teal.shade100,
  indicatorShape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  ),
  children: const [
    NavigationDrawerDestination(
      icon: Icon(Icons.home_outlined),
      label: Text('Home'),
    ),
  ],
);

📌 F. Theme-wide NavigationDrawer style

ThemeData(
  navigationDrawerTheme: const NavigationDrawerThemeData(
    tileHeight: 56,
    indicatorColor: Colors.teal,
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- NavigationDrawer
- NavigationDrawerDestination
- NavigationDrawerTheme
- NavigationDrawerThemeData
- Drawer
- DrawerTheme
- DrawerThemeData
- Scaffold
- ListTile
- NavigationRail
- NavigationBar
- ValueChanged<int>

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a NavigationDrawer with three destinations.
2. Update selectedIndex from onDestinationSelected.
3. Display the selected page in Scaffold.body.
4. Add a header and footer.
5. Add custom section headings and dividers.
6. Compare selectedIcon and icon.
7. Disable a destination using enabled false.
8. Customize indicatorColor and indicatorShape.
9. Configure NavigationDrawerThemeData.
10. Compare NavigationDrawer with the older Drawer widget.

================================================================================
*/
