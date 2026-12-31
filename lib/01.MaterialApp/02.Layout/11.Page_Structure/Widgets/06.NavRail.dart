import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const NavigationRailPracticeApp());

class NavigationRailPracticeApp extends StatelessWidget {
  const NavigationRailPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal)),
      home: const NavigationRailPracticePage(),
    );
  }
}

class NavigationRailPracticePage extends StatefulWidget {
  const NavigationRailPracticePage({super.key});

  @override
  State<NavigationRailPracticePage> createState() =>
      _NavigationRailPracticePageState();
}

class _NavigationRailPracticePageState
    extends State<NavigationRailPracticePage> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = [
    Center(child: Text('Home page')),
    Center(child: Text('Study page')),
    Center(child: Text('Settings page')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('NavigationRail Practice')),
      body: Row(
        children: [
          NavigationRail(
            extended: true,
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() => _selectedIndex = index);
            },
            leading: const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Icon(Icons.apps, size: 28),
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: Text('Home'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.school_outlined),
                selectedIcon: Icon(Icons.school),
                label: Text('Study'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: Text('Settings'),
              ),
            ],
          ),
          const VerticalDivider(width: 1),
          Expanded(child: _pages[_selectedIndex]),
        ],
      ),
    );
  }
}

/*
================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================

1. NavigationRailPracticePage selected destination index State-এ রাখে।
2. Scaffold.body-তে Row ব্যবহার করে NavigationRail ও page content পাশাপাশি রাখা হয়েছে।
3. extended: true হলে rail wider হয় এবং label icon-এর পাশে দেখায়।
4. destinations list-এ তিনটি NavigationRailDestination রয়েছে।
5. selectedIndex current destination নির্ধারণ করে।
6. onDestinationSelected callback index ফেরত দেয়।
7. setState() index update করে এবং Expanded area-তে matching page দেখায়।
8. VerticalDivider rail ও page content-এর মাঝে divider দেখায়।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – NAVIGATIONRAIL
================================================================================

📌 NavigationRail-এর কাজ:
   - Screen-এর left/right side-এ vertical Material navigation component তৈরি করে।
   - Tablet landscape, desktop ও wide web layout-এ primary destinations দেখাতে উপযোগী।
   - সাধারণত Scaffold.body-এর Row-এর প্রথম বা শেষ child হিসেবে রাখা হয়।

📌 Widget type:
   - NavigationRail একটি StatefulWidget।
   - selectedIndex parent থেকে controlled হয়; parent onDestinationSelected callback-এ
     state update করে।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. destinations required।
   2. selectedIndex required; null হলে কোনো destination selected থাকে না।
   3. selectedIndex valid destination index হতে হবে।
   4. extended default false।
   5. extended true হলে labelType null বা NavigationRailLabelType.none হতে হবে।
   6. groupAlignment null হলে NavigationRailThemeData.groupAlignment ব্যবহার হয়;
      সেটিও null হলে default -1.0 (top alignment)।
   7. minWidth default 72।
   8. minExtendedWidth default 256।
   9. useIndicator null হলে theme value; সেটিও null হলে ThemeData.useMaterial3 অনুযায়ী।
   10. leading destinations-এর উপরে এবং trailing destinations-এর নিচে থাকে।
   11. scrollable true হলে vertical space কম থাকলে destination group scroll করতে পারে।
   12. mainAxisAlignment destination group-এর vertical alignment নির্ধারণ করে।

📌 Responsive navigation:
   - Mobile portrait: NavigationBar/BottomNavigationBar।
   - Tablet landscape/desktop: NavigationRail।
   - অনেক destination বা full navigation panel: NavigationDrawer।

📌 শেখার লক্ষ্য:
   - Row-এর মধ্যে NavigationRail layout করা।
   - selectedIndex ও onDestinationSelected পরিচালনা করা।
   - Extended/collapsed rail বোঝা।
   - Responsive navigation component নির্বাচন করা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – NAVIGATIONRAIL
================================================================================

NavigationRail({
  Key? key,
  Color? backgroundColor,
  bool extended = false,
  Widget? leading,
  Widget? trailing,
  required List<NavigationRailDestination> destinations,
  required int? selectedIndex,
  ValueChanged<int>? onDestinationSelected,
  double? elevation,
  double? groupAlignment,
  NavigationRailLabelType? labelType,
  TextStyle? unselectedLabelTextStyle,
  TextStyle? selectedLabelTextStyle,
  IconThemeData? unselectedIconTheme,
  IconThemeData? selectedIconTheme,
  double? minWidth,
  double? minExtendedWidth,
  bool? useIndicator,
  Color? indicatorColor,
  ShapeBorder? indicatorShape,
  bool leadingAtTop = true,
  bool trailingAtBottom = false,
  bool scrollable = false,
  MainAxisAlignment? mainAxisAlignment,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. backgroundColor → Color?
   - Rail-এর background color।

3. extended → bool
   - Default false।
   - true হলে rail wider হয় এবং labels icons-এর পাশে দেখায়।

4. leading → Widget?
   - Destination group-এর উপরে leading content।

5. trailing → Widget?
   - Destination group-এর নিচে trailing content।

6. destinations → List<NavigationRailDestination>
   - Required।
   - Navigation destination items-এর list।

7. selectedIndex → int?
   - Required।
   - Selected destination index; null হলে কোনো destination selected নয়।

8. onDestinationSelected → ValueChanged<int>?
   - Destination select হলে index callback।

9. elevation → double?
   - Rail-এর Material elevation।

10. groupAlignment → double?
    - Destination group-এর vertical alignment।
    - Range -1.0 (top) থেকে 1.0 (bottom); 0.0 center।

11. labelType → NavigationRailLabelType?
    - Unextended rail-এ labels কীভাবে show হবে তা নির্ধারণ করে।

12. unselectedLabelTextStyle → TextStyle?
    - Unselected destination label style।

13. selectedLabelTextStyle → TextStyle?
    - Selected destination label style।

14. unselectedIconTheme → IconThemeData?
    - Unselected destination icon theme।

15. selectedIconTheme → IconThemeData?
    - Selected destination icon theme।

16. minWidth → double?
    - Unextended rail-এর minimum width।
    - Default 72।

17. minExtendedWidth → double?
    - Extended rail-এর minimum width।
    - Default 256।
    - minWidth-এর সমান বা বড় হতে হবে।

18. useIndicator → bool?
    - Selected destination icon-এর পেছনে indicator দেখাবে কি না।
    - null হলে theme/ThemeData.useMaterial3 default ব্যবহার হয়।

19. indicatorColor → Color?
    - Selected indicator color।

20. indicatorShape → ShapeBorder?
    - Selected indicator shape।

21. leadingAtTop → bool
    - Default true।
    - Leading widget top-এ pin করবে কি না।

22. trailingAtBottom → bool
    - Default false।
    - Trailing widget bottom-এ pin করবে কি না।

23. scrollable → bool
    - Default false।
    - Vertical space কম হলে destination group scrollable করবে কি না।

24. mainAxisAlignment → MainAxisAlignment?
    - Destination group-এর vertical arrangement।

================================================================================
🇧🇩 4.1 NAVIGATIONRAILDESTINATION – CONSTRUCTOR
================================================================================

const NavigationRailDestination({
  Key? key,
  required Widget icon,
  Widget? selectedIcon,
  Color? indicatorColor,
  ShapeBorder? indicatorShape,
  required Widget label,
  EdgeInsetsGeometry? padding,
  bool disabled = false,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. icon → Widget
   - Required।
   - Unselected state-এর icon।

3. selectedIcon → Widget?
   - Selected state-এর icon।
   - null হলে icon-ই ব্যবহার হয়।

4. indicatorColor → Color?
   - এই destination-এর selected indicator color override করে।

5. indicatorShape → ShapeBorder?
   - এই destination-এর selected indicator shape override করে।

6. label → Widget
   - Required।
   - Destination label widget।
   - labelType none হলেও semantics-এর জন্য label প্রয়োজন।

7. padding → EdgeInsetsGeometry?
   - Destination tile-এর padding।

8. disabled → bool
   - Default false।
   - true হলে destination inaccessible/disabled হয়।

================================================================================
🇧🇩 4.2 NAVIGATIONRAILLABELTYPE – ENUM VALUES
================================================================================

1. NavigationRailLabelType.none
   - Unextended rail-এ কোনো label visible নয়।
   - Label semantics-এর জন্য থাকে।
   - extended true হলে label icon-এর পাশে দেখা যেতে পারে।

2. NavigationRailLabelType.selected
   - শুধু selected destination-এর label দেখায়।

3. NavigationRailLabelType.all
   - সব destination-এর label দেখায়।

================================================================================
🇧🇩 4.3 NAVIGATIONRAILTHEMEDATA – CONSTRUCTOR
================================================================================

NavigationRailThemeData({
  Color? backgroundColor,
  double? elevation,
  TextStyle? unselectedLabelTextStyle,
  TextStyle? selectedLabelTextStyle,
  IconThemeData? unselectedIconTheme,
  IconThemeData? selectedIconTheme,
  double? groupAlignment,
  NavigationRailLabelType? labelType,
  bool? useIndicator,
  Color? indicatorColor,
  ShapeBorder? indicatorShape,
  double? minWidth,
  double? minExtendedWidth,
})

📌 Important Properties:
   - backgroundColor: Rail background।
   - elevation: Rail elevation।
   - selected/unselectedLabelTextStyle: Label text styles।
   - selected/unselectedIconTheme: Icon themes।
   - groupAlignment: Destination group alignment।
   - labelType: Label visibility behavior।
   - useIndicator: Selected indicator enable/disable।
   - indicatorColor/indicatorShape: Indicator appearance।
   - minWidth/minExtendedWidth: Rail width configuration।

================================================================================
🇧🇩 4.4 NAVIGATIONRAIL – STATIC METHOD
================================================================================

NavigationRail.extendedAnimation(BuildContext context) → Animation<double>

📌 কাজ:
   - Nearest NavigationRail-এর extended animation access করে।
   - Custom leading/trailing content rail extend/collapse হওয়ার সঙ্গে animate করতে ব্যবহার হয়।
   - NavigationRail-এর descendant context দিতে হবে।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Scaffold.body
   - NavigationRail সাধারণত Row-এর মধ্যে এখানে রাখা হয়।

2. NavigationRailDestination
   - Rail-এর selectable destination।

3. NavigationRailTheme
   - Descendant NavigationRail-এর theme দেয়।

4. NavigationRailThemeData
   - NavigationRail visual configuration ধারণ করে।

5. NavigationBar
   - Mobile bottom navigation component।

6. BottomNavigationBar
   - Material 2 bottom navigation component।

7. NavigationDrawer
   - Material 3 navigation drawer।

8. LayoutBuilder
   - Available width অনুযায়ী NavigationRail/NavigationBar নির্বাচন করতে সাহায্য করে।

9. VerticalDivider
   - Rail ও page content আলাদা করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Compact rail

NavigationRail(
  selectedIndex: selectedIndex,
  labelType: NavigationRailLabelType.none,
  minWidth: 56,
  destinations: const [
    NavigationRailDestination(
      icon: Icon(Icons.home_outlined),
      label: Text('Home'),
    ),
    NavigationRailDestination(
      icon: Icon(Icons.settings_outlined),
      label: Text('Settings'),
    ),
  ],
  onDestinationSelected: (index) {
    setState(() => selectedIndex = index);
  },
);

📌 B. Show all labels

NavigationRail(
  selectedIndex: selectedIndex,
  labelType: NavigationRailLabelType.all,
  destinations: const [
    NavigationRailDestination(icon: Icon(Icons.home), label: Text('Home')),
    NavigationRailDestination(icon: Icon(Icons.settings), label: Text('Settings')),
  ],
  onDestinationSelected: (index) {
    setState(() => selectedIndex = index);
  },
);

📌 C. Extended rail

NavigationRail(
  extended: true,
  selectedIndex: selectedIndex,
  destinations: const [
    NavigationRailDestination(icon: Icon(Icons.home), label: Text('Home')),
    NavigationRailDestination(icon: Icon(Icons.settings), label: Text('Settings')),
  ],
  onDestinationSelected: (index) {
    setState(() => selectedIndex = index);
  },
);

📌 D. Leading and trailing widgets

NavigationRail(
  leading: const Icon(Icons.apps),
  trailing: const Icon(Icons.help_outline),
  trailingAtBottom: true,
  selectedIndex: selectedIndex,
  destinations: const [
    NavigationRailDestination(icon: Icon(Icons.home), label: Text('Home')),
    NavigationRailDestination(icon: Icon(Icons.settings), label: Text('Settings')),
  ],
  onDestinationSelected: (index) {
    setState(() => selectedIndex = index);
  },
);

📌 E. Custom indicator

NavigationRail(
  useIndicator: true,
  indicatorColor: Colors.teal.shade100,
  indicatorShape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  ),
  selectedIndex: selectedIndex,
  destinations: const [
    NavigationRailDestination(icon: Icon(Icons.home), label: Text('Home')),
    NavigationRailDestination(icon: Icon(Icons.settings), label: Text('Settings')),
  ],
  onDestinationSelected: (index) {
    setState(() => selectedIndex = index);
  },
);

📌 F. Responsive NavigationRail / NavigationBar

LayoutBuilder(
  builder: (context, constraints) {
    if (constraints.maxWidth >= 800) {
      return Row(
        children: [
          NavigationRail(
            selectedIndex: selectedIndex,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.home),
                label: Text('Home'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.settings),
                label: Text('Settings'),
              ),
            ],
            onDestinationSelected: (index) {
              setState(() => selectedIndex = index);
            },
          ),
          const VerticalDivider(width: 1),
          const Expanded(child: Placeholder()),
        ],
      );
    }

    return const Placeholder(); // Replace with a mobile NavigationBar layout.
  },
);

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- NavigationRail
- NavigationRailDestination
- NavigationRailLabelType
- NavigationRailTheme
- NavigationRailThemeData
- NavigationIndicator
- NavigationBar
- NavigationDestination
- BottomNavigationBar
- NavigationDrawer
- LayoutBuilder
- Row
- Expanded
- VerticalDivider

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Create a NavigationRail inside a Row.
2. Add three destinations and update selectedIndex.
3. Display selected page inside Expanded.
4. Compare labelType none, selected and all.
5. Set extended true and compare width.
6. Add leading and trailing widgets.
7. Enable trailingAtBottom.
8. Change minWidth and minExtendedWidth.
9. Customize selected/unselected icon and label themes.
10. Use LayoutBuilder to switch between NavigationRail and NavigationBar.

================================================================================
*/
