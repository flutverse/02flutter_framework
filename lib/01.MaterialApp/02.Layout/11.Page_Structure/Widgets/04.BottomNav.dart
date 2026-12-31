import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const BottomNavigationBarPracticeApp());

class BottomNavigationBarPracticeApp extends StatelessWidget {
  const BottomNavigationBarPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: false, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)),
      home: const BottomNavigationBarPracticePage(),
    );
  }
}

class BottomNavigationBarPracticePage extends StatefulWidget {
  const BottomNavigationBarPracticePage({super.key});

  @override
  State<BottomNavigationBarPracticePage> createState() =>
      _BottomNavigationBarPracticePageState();
}

class _BottomNavigationBarPracticePageState
    extends State<BottomNavigationBarPracticePage> {
  int _currentIndex = 0;

  static const List<Widget> _pages = [
    Center(child: Text('Home page')),
    Center(child: Text('Search page')),
    Center(child: Text('Profile page')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BottomNavigationBar Practice')),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_outlined),
            activeIcon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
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

1. BottomNavigationBarPracticePage একটি StatefulWidget।
2. _currentIndex selected navigation item-এর index রাখে।
3. Scaffold.bottomNavigationBar-এ BottomNavigationBar রাখা হয়েছে।
4. items list-এ তিনটি BottomNavigationBarItem রয়েছে।
5. currentIndex current selected item নির্ধারণ করে।
6. onTap callback নতুন index ফেরত দেয়।
7. setState() দিয়ে index update করলে body-এর corresponding page দেখায়।
8. type: fixed সব item একই layout style-এ রাখে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – BOTTOMNAVIGATIONBAR
================================================================================

📌 BottomNavigationBar-এর কাজ:
   - Screen-এর নিচে primary destination navigation দেখায়।
   - সাধারণত 3–5টি top-level destination-এর জন্য ব্যবহার হয়।
   - currentIndex ও onTap দিয়ে selected destination control করা হয়।

📌 Widget type:
   - BottomNavigationBar একটি StatefulWidget।
   - Selected index application state-এ রাখতে হয়; widget নিজে currentIndex update করে না।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. items required।
   2. currentIndex default 0।
   3. currentIndex অবশ্যই items range-এর মধ্যে হতে হবে।
   4. onTap selected item-এর index callback দেয়।
   5. type fixed বা shifting হতে পারে।
   6. selectedItemColor ও unselectedItemColor selected state color নির্ধারণ করে।
   7. fixedColor deprecated; selectedItemColor ব্যবহার করো।
   8. BottomNavigationBar হলো Material 2-style component।
   9. Material 3 design-এর জন্য NavigationBar preferred।
   10. Wide layout-এ NavigationRail বা NavigationDrawer বেশি উপযোগী হতে পারে।

📌 শেখার লক্ষ্য:
   - BottomNavigationBarItem তৈরি করা।
   - currentIndex ও onTap দিয়ে navigation state পরিচালনা করা।
   - Fixed ও shifting type বোঝা।
   - Material 2 BottomNavigationBar ও Material 3 NavigationBar তুলনা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – BOTTOMNAVIGATIONBAR
================================================================================

BottomNavigationBar({
  Key? key,
  required List<BottomNavigationBarItem> items,
  ValueChanged<int>? onTap,
  int currentIndex = 0,
  double? elevation,
  BottomNavigationBarType? type,
  Color? fixedColor,
  Color? backgroundColor,
  double iconSize = 24.0,
  Color? selectedItemColor,
  Color? unselectedItemColor,
  IconThemeData? selectedIconTheme,
  IconThemeData? unselectedIconTheme,
  double selectedFontSize = 14.0,
  double unselectedFontSize = 12.0,
  TextStyle? selectedLabelStyle,
  TextStyle? unselectedLabelStyle,
  bool? showSelectedLabels,
  bool? showUnselectedLabels,
  MouseCursor? mouseCursor,
  bool? enableFeedback,
  BottomNavigationBarLandscapeLayout? landscapeLayout,
  bool useLegacyColorScheme = true,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. items → List<BottomNavigationBarItem>
   - Required।
   - Navigation destination items-এর list।

3. onTap → ValueChanged<int>?
   - Item tap হলে selected index callback।

4. currentIndex → int
   - Default 0।
   - Currently selected item-এর index।

5. elevation → double?
   - Bar-এর Material elevation।

6. type → BottomNavigationBarType?
   - fixed বা shifting layout behavior।

7. fixedColor → Color?
   - Deprecated; selectedItemColor ব্যবহার করো।

8. backgroundColor → Color?
   - Bar-এর background color।
   - Shifting type-এ item backgroundColor-এর behavior বিবেচনা করতে হয়।

9. iconSize → double
   - Default 24.0।
   - Icon size।

10. selectedItemColor → Color?
    - Selected item icon/label color।

11. unselectedItemColor → Color?
    - Unselected item icon/label color।

12. selectedIconTheme → IconThemeData?
    - Selected icon theme।

13. unselectedIconTheme → IconThemeData?
    - Unselected icon theme।

14. selectedFontSize → double
    - Default 14.0।
    - Selected label font size।

15. unselectedFontSize → double
    - Default 12.0।
    - Unselected label font size।

16. selectedLabelStyle → TextStyle?
    - Selected label text style।

17. unselectedLabelStyle → TextStyle?
    - Unselected label text style।

18. showSelectedLabels → bool?
    - Selected labels দেখাবে কি না।
    - null হলে theme value; সেটিও null হলে true default হয়.

19. showUnselectedLabels → bool?
    - Unselected labels দেখাবে কি না।
    - null হলে theme value; সেটিও null হলে fixed type-এ true, shifting type-এ false default হয়.

20. mouseCursor → MouseCursor?
    - Mouse hover/tap cursor।

21. enableFeedback → bool?
    - Acoustic/haptic feedback enable করবে কি না।

22. landscapeLayout → BottomNavigationBarLandscapeLayout?
    - Landscape orientation-এ item arrangement নির্ধারণ করে।

================================================================================
🇧🇩 4.1 BOTTOMNAVIGATIONBARITEM – CONSTRUCTOR
================================================================================

BottomNavigationBarItem({
  required Widget icon,
  String? label,
  Widget? activeIcon,
  Color? backgroundColor,
  String? tooltip,
})

📌 Constructor Parameters:

1. icon → Widget
   - Required।
   - Unselected state-এর icon।

2. label → String?
   - Item-এর label text।

3. activeIcon → Widget?
   - Selected state-এর icon।
   - null হলে icon-ই ব্যবহার হয়।

4. backgroundColor → Color?
   - Shifting type-এ selected item-এর background color।

5. tooltip → String?
   - Accessibility/hover tooltip text।
   - null হলে label ব্যবহার হতে পারে।

================================================================================
🇧🇩 4.2 BOTTOMNAVIGATIONBARTYPE – ENUM VALUES
================================================================================

1. BottomNavigationBarType.fixed
   - সব item একই স্থানে/width-এ থাকে।
   - Selected item-এর width আলাদা করে expand হয় না।

2. BottomNavigationBarType.shifting
   - Selected item বেশি prominence পায়।
   - Selected item-এর backgroundColor bar background হিসেবে ব্যবহার হতে পারে।

📌 type null হলে 2–3টি item-এর জন্য fixed এবং 4 বা তার বেশি item-এর জন্য shifting default হয়।

================================================================================
🇧🇩 4.3 BOTTOMNAVIGATIONBARLANDSCAPELAYOUT – ENUM VALUES
================================================================================

1. BottomNavigationBarLandscapeLayout.spread
   - Items available width জুড়ে spread হয়।

2. BottomNavigationBarLandscapeLayout.centered
   - Items center-এ group হিসেবে থাকে।

3. BottomNavigationBarLandscapeLayout.linear
   - Items linear arrangement-এ থাকে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Scaffold.bottomNavigationBar
   - Screen-এর bottom navigation slot।

2. NavigationBar
   - Material 3 bottom navigation component।

3. NavigationDestination
   - NavigationBar-এর destination item।

4. NavigationRail
   - Side navigation component।

5. NavigationDrawer
   - Material 3 navigation drawer।

6. BottomNavigationBarThemeData
   - BottomNavigationBar-এর common theme configuration।

7. BottomNavigationBarItem
   - Individual navigation item।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Fixed type

BottomNavigationBar(
  type: BottomNavigationBarType.fixed,
  currentIndex: currentIndex,
  onTap: (index) => setState(() => currentIndex = index),
  items: const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
    BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
  ],
);

📌 B. Shifting type

BottomNavigationBar(
  type: BottomNavigationBarType.shifting,
  currentIndex: currentIndex,
  onTap: (index) => setState(() => currentIndex = index),
  items: const [
    BottomNavigationBarItem(
      icon: Icon(Icons.home),
      label: 'Home',
      backgroundColor: Colors.teal,
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.search),
      label: 'Search',
      backgroundColor: Colors.teal,
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.person),
      label: 'Profile',
      backgroundColor: Colors.teal,
    ),
  ],
);

📌 C. Hide unselected labels

BottomNavigationBar(
  showUnselectedLabels: false,
  items: const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
  ],
);

📌 D. Use activeIcon

const BottomNavigationBarItem(
  icon: Icon(Icons.home_outlined),
  activeIcon: Icon(Icons.home),
  label: 'Home',
);

📌 E. Material 3 alternative

NavigationBar(
  selectedIndex: selectedIndex,
  onDestinationSelected: (index) {
    setState(() => selectedIndex = index);
  },
  destinations: const [
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home),
      label: 'Home',
    ),
    NavigationDestination(
      icon: Icon(Icons.search_outlined),
      selectedIcon: Icon(Icons.search),
      label: 'Search',
    ),
  ],
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- BottomNavigationBar
- BottomNavigationBarItem
- BottomNavigationBarType
- BottomNavigationBarLandscapeLayout
- BottomNavigationBarTheme
- BottomNavigationBarThemeData
- NavigationBar
- NavigationDestination
- NavigationRail
- NavigationDrawer
- Scaffold

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a BottomNavigationBar with three items.
2. Change currentIndex and update the body page.
3. Compare fixed and shifting types.
4. Use activeIcon for the selected destination.
5. Change selectedItemColor and unselectedItemColor.
6. Hide unselected labels.
7. Add a tooltip to each item.
8. Test the bar in landscape orientation.
9. Compare BottomNavigationBar with NavigationBar.
10. Build a responsive navigation system using NavigationBar on mobile and
    NavigationRail on wide layouts.

================================================================================
*/
