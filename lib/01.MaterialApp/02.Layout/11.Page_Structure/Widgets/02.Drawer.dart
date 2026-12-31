import 'package:material_ui/material_ui.dart';

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
*/

void main() => runApp(const DrawerPracticeApp());

class DrawerPracticeApp extends StatelessWidget {
  const DrawerPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      debugShowCheckedModeBanner: false,
      home: DrawerPracticePage(),
    );
  }
}

class DrawerPracticePage extends StatefulWidget {
  const DrawerPracticePage({super.key});

  @override
  State<DrawerPracticePage> createState() => _DrawerPracticePageState();
}

class _DrawerPracticePageState extends State<DrawerPracticePage> {
  String _selectedPage = 'Home';

  void _selectPage(String page) {
    setState(() => _selectedPage = page);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drawer Practice')),
      drawer: Drawer(
        width: 300,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.teal),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Application Menu',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              selected: _selectedPage == 'Home',
              onTap: () => _selectPage('Home'),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Profile'),
              selected: _selectedPage == 'Profile',
              onTap: () => _selectPage('Profile'),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              selected: _selectedPage == 'Settings',
              onTap: () => _selectPage('Settings'),
            ),
          ],
        ),
      ),
      body: Center(
        child: Text(
          'Selected page: $_selectedPage',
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

1. DrawerPracticePage একটি StatefulWidget; selected page name state-এ রাখে।
2. Scaffold.drawer property-তে Drawer দেওয়া হয়েছে।
3. AppBar drawer উপস্থিতি দেখে automatically menu IconButton যোগ করে।
4. Drawer-এর child হিসেবে ListView দেওয়া হয়েছে।
5. DrawerHeader menu-এর heading area তৈরি করে।
6. ListTile navigation item হিসেবে কাজ করে।
7. _selectPage() selected page update করে এবং Navigator.pop(context) drawer বন্ধ করে।
8. Drawer width 300 logical pixels নির্ধারণ করা হয়েছে।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – DRAWER
================================================================================

📌 Drawer-এর কাজ:
   - Scaffold-এর edge থেকে slide করে আসা Material navigation panel তৈরি করে।
   - Application-এর primary navigation links ও account/menu items দেখাতে ব্যবহার হয়।

📌 Widget type:
   - Drawer একটি StatelessWidget।
   - এটি সাধারণত Scaffold.drawer অথবা Scaffold.endDrawer property-তে ব্যবহার হয়।
   - Drawer-এর child হিসেবে সাধারণত ListView দেওয়া হয়।

📌 গুরুত্বপূর্ণ বৈশিষ্ট্য:
   1. child optional।
   2. width null হলে DrawerThemeData.width; সেটিও null হলে Material spec default 304।
   3. elevation null হলে theme/framework default ব্যবহার হয়।
   4. backgroundColor ও surfaceTintColor Material surface appearance নিয়ন্ত্রণ করে।
   5. shape drawer-এর outer shape নির্ধারণ করে।
   6. semanticLabel accessibility announcement-এর label দেয়।
   7. clipBehavior null হলে shape থাকলে Clip.hardEdge, অন্যথায় Clip.none default হতে পারে।
   8. Scaffold Drawer-এর open/close animation ও edge-swipe interaction পরিচালনা করে।
   9. AppBar automatically drawer open button দেখাতে পারে।
   10. Drawer item tap করলে সাধারণত Navigator.pop(context) দিয়ে Drawer বন্ধ করা হয়।

📌 Drawer vs NavigationDrawer:
   - Drawer: Material 2-style navigation panel।
   - NavigationDrawer: Material 3 navigation drawer; Material 3 app-এর জন্য preferred।
   - NavigationDrawer destinations-এর list সরাসরি গ্রহণ করে; Drawer-এর মতো single child নয়।

📌 শেখার লক্ষ্য:
   - Scaffold.drawer-এ Drawer ব্যবহার করা।
   - DrawerHeader ও ListTile দিয়ে menu তৈরি করা।
   - Drawer open/close lifecycle বোঝা।
   - Drawer ও NavigationDrawer-এর পার্থক্য বোঝা।

================================================================================
🇧🇩 4. MAIN API REFERENCE – DRAWER
================================================================================

const Drawer({
  Key? key,
  Color? backgroundColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  ShapeBorder? shape,
  double? width,
  Widget? child,
  String? semanticLabel,
  Clip? clipBehavior,
})

📌 Constructor Parameters:

1. key → Key?
   - Widget identity নির্ধারণ করে।

2. backgroundColor → Color?
   - Drawer-এর Material background color।

3. elevation → double?
   - Drawer-এর Material elevation।
   - Non-negative value হতে হবে।

4. shadowColor → Color?
   - Drawer-এর নিচের shadow color।

5. surfaceTintColor → Color?
   - Material 3 surface tint overlay color।

6. shape → ShapeBorder?
   - Drawer-এর outer shape।

7. width → double?
   - Drawer width।
   - null হলে DrawerThemeData.width; সেটিও null হলে default 304 logical pixels।

8. child → Widget?
   - Drawer-এর content widget।
   - সাধারণত ListView।

9. semanticLabel → String?
   - Drawer open/close transition-এর accessibility label।
   - null হলে MaterialLocalizations.drawerLabel ব্যবহার হয়।

10. clipBehavior → Clip?
    - Drawer shape অনুযায়ী child clipping behavior।
    - shape থাকলে default Clip.hardEdge; shape না থাকলে Clip.none।

================================================================================
🇧🇩 4.1 DRAWERHEADER – CONSTRUCTOR
================================================================================

DrawerHeader({
  Key? key,
  Decoration? decoration,
  EdgeInsetsGeometry? margin = const EdgeInsets.only(bottom: 8.0),
  EdgeInsetsGeometry padding =
      const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
  Duration duration = const Duration(milliseconds: 250),
  Curve curve = Curves.fastOutSlowIn,
  required Widget? child,
})

📌 Important Parameters:

1. decoration → Decoration?
   - Header background decoration।

2. margin → EdgeInsetsGeometry
   - Default bottom 8 logical pixels।

3. padding → EdgeInsetsGeometry
   - Header content-এর inner padding।

4. duration → Duration
   - Decoration animation duration।

5. curve → Curve
   - Decoration animation curve।

6. child → Widget
   - Required header content।

================================================================================
🇧🇩 4.2 DRAWERTHEMEDATA – IMPORTANT CONFIGURATION
================================================================================

DrawerThemeData({
  Color? backgroundColor,
  Color? scrimColor,
  double? elevation,
  Color? shadowColor,
  Color? surfaceTintColor,
  ShapeBorder? shape,
  ShapeBorder? endShape,
  double? width,
  Clip? clipBehavior,
})

📌 Important Properties:
   - backgroundColor: Drawer surface color।
   - scrimColor: Drawer open হলে background scrim color।
   - elevation: Drawer elevation।
   - shadowColor: Shadow color।
   - surfaceTintColor: Surface tint।
   - shape: Start-side Drawer shape।
   - endShape: End-side Drawer shape।
   - width: Default drawer width।
   - clipBehavior: Drawer content clipping।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================

1. Scaffold.drawer
   - Start-side Drawer নির্ধারণ করে।

2. Scaffold.endDrawer
   - End-side Drawer নির্ধারণ করে।

3. ScaffoldState.openDrawer()
   - Start-side Drawer open করে।

4. ScaffoldState.openEndDrawer()
   - End-side Drawer open করে।

5. DrawerHeader
   - Drawer-এর header section তৈরি করে।

6. UserAccountsDrawerHeader
   - User account name/email/avatar header তৈরি করে।

7. DrawerTheme
   - Descendant Drawer-এর common theme দেয়।

8. DrawerThemeData
   - Drawer theme configuration ধারণ করে।

9. DrawerController
   - Drawer interaction/animation control করে; সাধারণত Scaffold internally ব্যবহার করে।

10. NavigationDrawer
    - Material 3 navigation drawer।

11. ListTile
    - Drawer navigation row তৈরি করে।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================

📌 A. Basic Drawer

Scaffold(
  appBar: AppBar(title: const Text('Home')),
  drawer: Drawer(
    child: ListView(
      padding: EdgeInsets.zero,
      children: const [
        DrawerHeader(child: Text('Menu')),
        ListTile(title: Text('Home')),
        ListTile(title: Text('Settings')),
      ],
    ),
  ),
);

📌 B. End Drawer

Scaffold(
  appBar: AppBar(title: const Text('Home')),
  endDrawer: Drawer(
    child: ListView(
      children: const [
        DrawerHeader(child: Text('More options')),
        ListTile(title: Text('Help')),
      ],
    ),
  ),
);

📌 C. Close drawer after selection

ListTile(
  title: const Text('Profile'),
  onTap: () {
    Navigator.pop(context);
  },
);

📌 D. Open drawer programmatically

Scaffold.of(context).openDrawer();

📌 E. UserAccountsDrawerHeader

UserAccountsDrawerHeader(
  accountName: const Text('User name'),
  accountEmail: const Text('user@example.com'),
  currentAccountPicture: const CircleAvatar(
    child: Icon(Icons.person),
  ),
);

📌 F. App-wide Drawer theme

ThemeData(
  drawerTheme: const DrawerThemeData(
    width: 300,
    elevation: 12,
  ),
);

📌 G. Material 3 alternative

NavigationDrawer(
  selectedIndex: selectedIndex,
  onDestinationSelected: (index) {},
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

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================

- Drawer
- DrawerHeader
- UserAccountsDrawerHeader
- DrawerTheme
- DrawerThemeData
- DrawerController
- Scaffold
- ScaffoldState
- ListView
- ListTile
- NavigationDrawer
- NavigationDrawerDestination
- Navigator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================

1. Add a Drawer to Scaffold.drawer.
2. Add DrawerHeader with a background decoration.
3. Add Home, Profile and Settings ListTiles.
4. Close the Drawer after selecting a menu item.
5. Add a UserAccountsDrawerHeader.
6. Change width, elevation and shape.
7. Create an endDrawer.
8. Open the Drawer programmatically with ScaffoldState.
9. Configure DrawerThemeData.
10. Compare Drawer with Material 3 NavigationDrawer.

================================================================================
*/
