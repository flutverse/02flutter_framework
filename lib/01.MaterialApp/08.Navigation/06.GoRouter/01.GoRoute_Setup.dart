import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const GoRouterHomePage(),
    ),
    GoRoute(
      path: '/details',
      name: 'details',
      builder: (context, state) => const GoRouterDetailsPage(),
    ),
  ],
);

void main() => runApp(const GoRouterSetupLessonApp());

class GoRouterSetupLessonApp extends StatelessWidget {
  const GoRouterSetupLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        routerConfig: _router,
      );
}

class GoRouterHomePage extends StatelessWidget {
  const GoRouterHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('GoRoute Setup')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => context.go('/details'),
            child: const Text('Go to details'),
          ),
        ),
      );
}

class GoRouterDetailsPage extends StatelessWidget {
  const GoRouterDetailsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Details')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => context.goNamed('home'),
            child: const Text('Return home'),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
GoRouter route table-এ '/' ও '/details' define করা হয়েছে। context.go() দিয়ে
এক route থেকে অন্য route-এ navigation হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. GoRouter routes list route configuration define করে।
2. GoRoute.path URL path pattern।
3. name optional route identifier।
4. builder matched route-এর page widget তৈরি করে।
5. MaterialApp.router routerConfig receive করে।
6. context.go() current location replace করে target location-এ যায়।
7. context.goNamed() route name দিয়ে navigation করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – GOROUTER / GOROUTE
================================================================================
go_router Flutter Router API-এর উপর declarative URL-based routing দেয়। GoRoute
একটি path pattern ও page builder define করে। এটি nested routes, path/query
parameters, redirects, deep links ও multiple Navigator support করে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
GoRouter({
  required List<RouteBase> routes,
  String? initialLocation,
  GoRouterRedirect? redirect,
  Listenable? refreshListenable,
  ...
})

GoRoute({
  required String path,
  String? name,
  required GoRouterWidgetBuilder builder,
  List<RouteBase> routes = const [],
  GoRouterRedirect? redirect,
  ...
})

- path: route URL pattern।
- name: named route identifier।
- builder: matched route widget।
- routes: child routes।
- redirect: conditional route redirect।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- GoRouter: central router configuration।
- GoRoute: URL route definition।
- GoRouterState: matched route data।
- GoRouter.of(context): router access।
- context.go(location): declarative navigation।
- context.push(location): stack-এ page push।
- context.goNamed(name): named navigation।
- MaterialApp.router: router-based app root।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- context.push('/details') ও context.go('/details') compare করো।
- GoRoute.name দিয়ে named route তৈরি করো।
- nested GoRoute যোগ করো।
- errorBuilder দিয়ে not-found page দেখাও।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- GoRouter
- GoRoute
- GoRouterState
- RouteBase
- ShellRoute
- StatefulShellRoute
- GoRouterRedirect

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. '/profile' route যোগ করো।
2. context.go() ও context.push() compare করো।
3. named route দিয়ে navigation করো।
4. nested route তৈরি করো।
================================================================================
*/