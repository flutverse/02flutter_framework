import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const NavigationBarPracticeApp());

class NavigationBarPracticeApp extends StatelessWidget {
  const NavigationBarPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)),
      home: const NavigationBarPracticePage(),
    );
  }
}

class NavigationBarPracticePage extends StatefulWidget {
  const NavigationBarPracticePage({super.key});

  @override
  State<NavigationBarPracticePage> createState() =>
      _NavigationBarPracticePageState();
}

class _NavigationBarPracticePageState extends State<NavigationBarPracticePage> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = [
    Center(child: Text('Home page')),
    Center(child: Text('Search page')),
    Center(child: Text('Profile page')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('NavigationBar Practice')),
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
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
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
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

1. NavigationBarPracticePage একটি StatefulWidget।
2. _selectedIndex selected destination-এর index রাখে।
3. Scaffold.bottomNavigationBar-এ NavigationBar রাখা হয়েছে।
4. destinations list-এ তিনটি NavigationDestination রয়েছে।
5. NavigationDestination.icon unselected state-এর icon দেখায়।
6. selectedIcon selected state-এর icon দেখায়।
7. onDestinationSelected নতুন index ফেরত দেয়।
8. setState() selected index update করে এবং body-এর corresponding page দেখায়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – NAVIGATIONBAR
================================================================================

📌 NavigationBar-এর কাজ:
   - Material 3 bottom navigation component তৈরি করে।
   - App-এর primary destinations-এর মধ্যে switch করতে ব্যবহার হয়।
   - সাধারণত 3–5টি top-level destination-এর জন্য উপযোগী।

📌 Widget type:
   - NavigationBar একটি StatefulWidget; selectedIndex parent থেকে controlled হয় এবং selection transition internally animate করে।
   - selectedIndex parent state থেকে controlled হয়।
   - এটি নিজে selectedIndex update করে না; onDestinationSelected callback দেয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. destinations required এবং অন্তত দুটি NavigationDestination থাকতে হবে।
   2. selectedIndex default 0 এবং valid destination range-এর মধ্যে হতে হবে।
   3. onDestinationSelected selected destination-এর index callback দেয়।
   4. height null হলে theme default; theme value না থাকলে 80 logical pixels।
   5. animationDuration null হলে default transition duration 500ms।
   6. labelBehavior null হলে theme/default NavigationDestinationLabelBehavior.alwaysShow।
   7. maintainBottomViewPadding default false।
   8. indicatorColor ও indicatorShape selected destination indicator configure করে।
   9. NavigationBar নিজে page state manage করে না; parent body/page update করে।
   10. Material 3 app-এ BottomNavigationBar-এর পরিবর্তে NavigationBar preferred।

📌 শেখার লক্ষ্য:
   - NavigationDestination তৈরি করা।
   - selectedIndex ও onDestinationSelected পরিচালনা করা।
   - Label behavior ও indicator customize করা।
   - NavigationBar ও BottomNavigationBar তুলনা করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – NAVIGATIONBAR
================================================================================

NavigationBar({
  Key? key,
  Duration? animationDuration,
  int selectedIndex = 0,
  required List<Widget> destinations,
  ValueChanged<int>? onDestinationSelected,
  Color? backgroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  Color? indicatorColor,
  ShapeBorder? indicatorShape,
  double? height,
  NavigationDestinationLabelBehavior? labelBehavior,
  WidgetStateProperty<Color?>? overlayColor,
  WidgetStateProperty<TextStyle?>? labelTextStyle,
  EdgeInsetsGeometry? labelPadding,
  bool maintainBottomViewPadding = false,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. animationDuration → Duration?
   - Selected/unselected destination transition duration।
   - null হলে framework default 500ms ব্যবহার করে।

3. selectedIndex → int
   - Default 0।
   - Currently selected destination-এর index।
   - destinations range-এর মধ্যে হতে হবে।

4. destinations → List<Widget>
   - Required।
   - সাধারণত NavigationDestination widgets-এর list।
   - অন্তত দুটি destination থাকতে হবে।

5. onDestinationSelected → ValueChanged<int>?
   - Destination select হলে index callback।

6. backgroundColor → Color?
   - NavigationBar background color।

7. elevation → double?
   - NavigationBar Material elevation।

8. shadowColor → Color?
   - Elevation shadow color।

9. surfaceTintColor → Color?
   - Material 3 surface tint overlay color।

10. indicatorColor → Color?
    - Selected destination indicator color।

11. indicatorShape → ShapeBorder?
    - Selected destination indicator shape।

12. height → double?
    - NavigationBar height।
    - null হলে NavigationBarThemeData.height; সেটিও null হলে default 80।

13. labelBehavior → NavigationDestinationLabelBehavior?
    - Destination label কখন দেখাবে তা নির্ধারণ করে।

14. overlayColor → WidgetStateProperty<Color?>?
    - Focus, hover ও pressed state-এর overlay color।

15. labelTextStyle → WidgetStateProperty<TextStyle?>?
    - Selected/unselected/disabled label text style।

16. labelPadding → EdgeInsetsGeometry?
    - Destination label-এর padding।

17. maintainBottomViewPadding → bool
    - Default false।
    - SafeArea-এর bottom padding-এর বদলে bottom viewPadding maintain করবে কি না।

================================================================================
🇧🇩 4.1 NAVIGATIONDESTINATION – CONSTRUCTOR
================================================================================

const NavigationDestination({
  Key? key,
  required Widget icon,
  Widget? selectedIcon,
  required String label,
  String? tooltip,
  bool enabled = true,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. icon → Widget
   - Required।
   - Unselected state-এর icon।

3. selectedIcon → Widget?
   - Selected state-এর optional icon।
   - null হলে icon-ই ব্যবহার হয়।

4. label → String
   - Required।
   - Destination-এর text label।

5. tooltip → String?
   - Long press-এ tooltip text।
   - null হলে label ব্যবহার হয়।

6. enabled → bool
   - Default true।
   - Destination selectable হবে কি না।

================================================================================
🇧🇩 4.2 NAVIGATIONDESTINATIONLABELBEHAVIOR – ENUM VALUES
================================================================================

1. NavigationDestinationLabelBehavior.alwaysShow
   - Selected ও unselected—সব destination label দেখায়।
   - Default behavior।

2. NavigationDestinationLabelBehavior.alwaysHide
   - কোনো destination label দেখায় না।

3. NavigationDestinationLabelBehavior.onlyShowSelected
   - শুধু selected destination-এর label দেখায়।

================================================================================
🇧🇩 4.3 NAVIGATIONBARTHEMEDATA – CONSTRUCTOR
================================================================================

NavigationBarThemeData({
  double? height,
  Color? backgroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  Color? indicatorColor,
  ShapeBorder? indicatorShape,
  WidgetStateProperty<TextStyle?>? labelTextStyle,
  WidgetStateProperty<IconThemeData?>? iconTheme,
  NavigationDestinationLabelBehavior? labelBehavior,
  WidgetStateProperty<Color?>? overlayColor,
  EdgeInsetsGeometry? labelPadding,
})

📌 Important Properties:
   - height: NavigationBar height।
   - backgroundColor: Bar background।
   - elevation: Material elevation।
   - shadowColor: Shadow color।
   - surfaceTintColor: Surface tint।
   - indicatorColor: Selected indicator color।
   - indicatorShape: Selected indicator shape।
   - labelTextStyle: Destination label text style।
   - iconTheme: Selected/unselected icon theme।
   - labelBehavior: Label visibility behavior।
   - overlayColor: Focus/hover/pressed overlay।
   - labelPadding: Label padding।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Scaffold.bottomNavigationBar
   - NavigationBar-এর standard Scaffold slot।

2. NavigationDestination
   - NavigationBar-এর individual destination।

3. NavigationBarTheme
   - Descendant NavigationBar-এর theme দেয়।

4. NavigationBarThemeData
   - NavigationBar visual configuration ধারণ করে।

5. BottomNavigationBar
   - Material 2-style bottom navigation component।

6. NavigationRail
   - Wide layout-এর side navigation component।

7. NavigationDrawer
   - Material 3 navigation drawer।

8. SafeArea
   - System safe-area inset handle করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Show only selected label

NavigationBar(
  labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
  selectedIndex: selectedIndex,
  onDestinationSelected: (index) {
    setState(() => selectedIndex = index);
  },
  destinations: const [
    NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
    NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
  ],
);

📌 B. Hide all labels

NavigationBar(
  labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
  destinations: const [
    NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
    NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
  ],
);

📌 C. Custom indicator

NavigationBar(
  indicatorColor: Colors.teal.shade100,
  indicatorShape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  ),
  destinations: const [
    NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
    NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
  ],
);

📌 D. Disable destination

const NavigationDestination(
  icon: Icon(Icons.lock_outline),
  label: 'Restricted',
  enabled: false,
);

📌 E. Custom height and animation

NavigationBar(
  height: 88,
  animationDuration: const Duration(milliseconds: 300),
  destinations: const [
    NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
    NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
  ],
);

📌 F. Theme-wide NavigationBar style

ThemeData(
  navigationBarTheme: NavigationBarThemeData(
    height: 80,
    indicatorColor: Colors.teal.shade100,
    labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
  ),
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- NavigationBar
- NavigationDestination
- NavigationDestinationLabelBehavior
- NavigationBarTheme
- NavigationBarThemeData
- NavigationIndicator
- BottomNavigationBar
- NavigationRail
- NavigationDrawer
- Scaffold
- SafeArea

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a NavigationBar with three destinations.
2. Update selectedIndex using onDestinationSelected.
3. Display the selected page in Scaffold.body.
4. Compare all NavigationDestinationLabelBehavior values.
5. Use selectedIcon for selected destinations.
6. Disable one destination.
7. Change indicatorColor and indicatorShape.
8. Change height and animationDuration.
9. Configure NavigationBarThemeData.
10. Compare NavigationBar with BottomNavigationBar and NavigationRail.

================================================================================
*/
