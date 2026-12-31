import 'package:material_ui/material_ui.dart';

void main() => runApp(const ShellNavigationLessonApp());

class ShellNavigationLessonApp extends StatelessWidget {
  const ShellNavigationLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: ShellNavigationPage(),
      );
}

class ShellNavigationPage extends StatefulWidget {
  const ShellNavigationPage({super.key});

  @override
  State<ShellNavigationPage> createState() => _ShellNavigationPageState();
}

class _ShellNavigationPageState extends State<ShellNavigationPage> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();
  int _selectedIndex = 0;

  Route<void> _buildRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/settings':
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ShellSettingsPage(),
        );
      case '/home':
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ShellHomePage(),
        );
    }
  }

  void _selectTab(int index) {
    final routeName = index == 0 ? '/home' : '/settings';
    setState(() => _selectedIndex = index);
    _navigatorKey.currentState?.pushNamedAndRemoveUntil(
      routeName,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Persistent Shell Navigation')),
        body: Navigator(
          key: _navigatorKey,
          initialRoute: '/home',
          onGenerateRoute: _buildRoute,
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: _selectTab,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
      );
}

class ShellHomePage extends StatelessWidget {
  const ShellHomePage({super.key});

  @override
  Widget build(BuildContext context) => const Center(
        child: Text('Home content inside the nested Navigator'),
      );
}

class ShellSettingsPage extends StatelessWidget {
  const ShellSettingsPage({super.key});

  @override
  Widget build(BuildContext context) => const Center(
        child: Text('Settings content inside the nested Navigator'),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Scaffold-এর AppBar ও NavigationBar shell হিসেবে স্থায়ী থাকে। মাঝের nested
Navigator tab অনুযায়ী Home বা Settings route দেখায়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. ShellNavigationPage outer shell UI ধরে রাখে।
2. nested Navigator শুধু shell body-এর content পরিবর্তন করে।
3. NavigationBar selectedIndex active tab দেখায়।
4. _selectTab nested Navigator-এ target route push করে।
5. pushNamedAndRemoveUntil আগের nested routes clear করে।
6. Root Navigator-এর route stack অপরিবর্তিত থাকে।

================================================================================
🇧🇩 3. LEARNING TOPIC – SHELL NAVIGATION
================================================================================
Shell navigation-এ shared layout—যেমন AppBar, NavigationRail বা BottomNavigationBar—
এক জায়গায় থাকে এবং child content route অনুযায়ী বদলায়। এই example tab বদলালে
nested stack reset করে। প্রতিটি tab-এর independent history রাখতে আলাদা Navigator
বা StatefulShellRoute ব্যবহার করো।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- Navigator: nested route stack।
- initialRoute: nested stack-এর first route।
- onGenerateRoute: named route builder।
- pushNamedAndRemoveUntil(name, predicate): route push করে পুরোনো route remove।
- NavigationBar.selectedIndex: current destination।
- NavigationBar.onDestinationSelected: tab selection callback।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Scaffold: persistent shell layout।
- NavigationBar: Material 3 bottom navigation।
- NavigationRail: wider layout navigation।
- NavigatorState: nested stack controller।
- StatefulShellRoute: multiple branch stacks preserve করে।
- IndexedStack: child state preserve করার layout।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- NavigationBar-এর বদলে NavigationRail ব্যবহার করো।
- selectedIndex route state থেকে derive করো।
- independent tab history-এর জন্য পৃথক Navigator key ব্যবহার করো।
- ShellRoute ও StatefulShellRoute compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- Scaffold
- Navigator
- NavigatorState
- NavigationBar
- NavigationDestination
- ShellRoute
- StatefulShellRoute

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Home ও Settings shell route তৈরি করো।
2. Tab switch করলে nested route update করো।
3. Shell AppBar persistent রাখো।
4. Tab history preserve করার জন্য আলাদা Navigator যোগ করো।
================================================================================
*/