import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

final ValueNotifier<bool> _signedIn = ValueNotifier<bool>(false);

final GoRouter _router = GoRouter(
  initialLocation: '/home',
  refreshListenable: _signedIn,
  redirect: (context, state) {
    final isLoggingIn = state.matchedLocation == '/login';
    if (!_signedIn.value && !isLoggingIn) return '/login';
    if (_signedIn.value && isLoggingIn) return '/home';
    return null;
  },
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) => AppShell(
        navigationShell: navigationShell,
      ),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const ShellHomePage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/settings',
              builder: (context, state) => const ShellSettingsPage(),
            ),
          ],
        ),
      ],
    ),
  ],
);

void main() => runApp(const ShellRedirectLessonApp());

class ShellRedirectLessonApp extends StatelessWidget {
  const ShellRedirectLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        routerConfig: _router,
      );
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Sign in')),
        body: Center(
          child: ElevatedButton(
            onPressed: () {
              _signedIn.value = true;
              context.go('/home');
            },
            child: const Text('Sign in'),
          ),
        ),
      );
}

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: navigationShell,
        bottomNavigationBar: NavigationBar(
          selectedIndex: navigationShell.currentIndex,
          onDestinationSelected: (index) => navigationShell.goBranch(index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              label: 'Settings',
            ),
          ],
        ),
      );
}

class ShellHomePage extends StatelessWidget {
  const ShellHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Shell Home')),
        body: Center(
          child: ElevatedButton(
            onPressed: () {
              _signedIn.value = false;
              context.go('/login');
            },
            child: const Text('Sign out'),
          ),
        ),
      );
}

class ShellSettingsPage extends StatelessWidget {
  const ShellSettingsPage({super.key});

  @override
  Widget build(BuildContext context) =>  Scaffold(
        appBar: AppBar(title: Text('Shell Settings')),
        body: Center(child: Text('This tab keeps its own navigation branch.')),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
StatefulShellRoute.indexedStack persistent tab shell তৈরি করে। ValueNotifier
authentication state বদলালে redirect login ও home route control করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. StatefulShellRoute.indexedStack tab branches-এর navigation state preserve করে।
2. StatefulShellBranch প্রতিটি tab-এর independent route tree।
3. StatefulNavigationShell currentIndex ও goBranch() দেয়।
4. refreshListenable auth state change হলে router refresh করে।
5. redirect signed-in state অনুযায়ী login/home route select করে।
6. NavigationBar branch change করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – SHELL, REDIRECT & STATE
================================================================================
Shell route shared UI—যেমন bottom navigation—child routes-এর চারপাশে ধরে রাখে।
StatefulShellRoute প্রতিটি branch-এর আলাদা Navigator/state রাখে। Redirect
authentication বা permission state অনুযায়ী user-কে অন্য route-এ পাঠায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
StatefulShellRoute.indexedStack({
  required List<StatefulShellBranch> branches,
  required StatefulShellRouteBuilder builder,
  ...
})

StatefulShellBranch({required List<RouteBase> routes, ...})

GoRouter:
- redirect: GoRouterRedirect?
- refreshListenable: Listenable?
- refreshListenable change হলে route redirect পুনরায় evaluate হয়।

StatefulNavigationShell:
- currentIndex → int
- goBranch(int index, {bool initialLocation = false}) → void

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- ShellRoute: single shell Navigator।
- StatefulShellRoute: parallel branch Navigators।
- StatefulShellBranch: branch route configuration।
- GoRouterState: matched route state।
- GoRouterRedirect: redirect callback type।
- ValueNotifier: observable state holder।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- Login page-এ returnTo query parameter যোগ করো।
- Role-based redirect implement করো।
- StatefulShellRoute ও ShellRoute compare করো।
- Tab-এর ভিতরে nested details route যোগ করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- GoRouter
- StatefulShellRoute
- StatefulShellBranch
- StatefulNavigationShell
- ShellRoute
- GoRouterState
- ValueNotifier

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Login state false হলে protected route block করো।
2. Sign in করলে home route open করো।
3. দুইটি tab-এর navigation state preserve করো।
4. Role-based redirect যোগ করো।
================================================================================
*/