import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final GoRouter _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const TypedRouteHomePage(),
    ),
    GoRoute(
      path: '/profile/:userId',
      builder: (context, state) {
        final route = ProfileRoute(
          userId: state.pathParameters['userId']!,
        );
        return route.build(context, state);
      },
    ),
  ],
);

void main() => runApp(const TypedCodeGenLessonApp());

class TypedCodeGenLessonApp extends StatelessWidget {
  const TypedCodeGenLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        routerConfig: _router,
      );
}

@TypedGoRoute<ProfileRoute>(path: '/profile/:userId')
class ProfileRoute extends GoRouteData {
  const ProfileRoute({required this.userId});

  final String userId;

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ProfilePage(userId: userId);
  }
}

class TypedRouteHomePage extends StatelessWidget {
  const TypedRouteHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Typed Routes')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => context.go('/profile/42'),
            child: const Text('Open profile 42'),
          ),
        ),
      );
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.userId});

  final String userId;

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Profile')),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Typed user ID: $userId'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => context.go('/'),
                child: const Text('Home'),
              ),
            ],
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
ProfileRoute typed data class userId field ধরে রাখে। Runnable example-এ GoRoute
builder ওই class তৈরি করে build() call করে। Code generation-এর annotation-ও
দেখানো হয়েছে; generated helper এখনো এই file-এ ব্যবহার করা হয়নি।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. @TypedGoRoute route class-এর path metadata define করে।
2. ProfileRoute extends GoRouteData।
3. userId required constructor parameter।
4. build() destination page তৈরি করে।
5. GoRouter route table runnable example-এ manual builder ব্যবহার করে।
6. Code generation setup করলে builder generated location/go/push helpers তৈরি করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – TYPED ROUTE CODE GENERATION
================================================================================
go_router_builder typed route class থেকে strongly typed navigation helpers
generate করে। Path/query parameters constructor field-এ define করলে ভুল বা
missing parameter compile-time-এ ধরতে সুবিধা হয়। Generated file source code
হিসেবে part directive দিয়ে যুক্ত হয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
- @TypedGoRoute<T extends GoRouteData>(path: ...)
- GoRouteData.build(BuildContext context, GoRouterState state) → Widget
- GoRouteData.redirect(BuildContext context, GoRouterState state) → String?
- GoRouteData.location → String (generated helper)
- GoRouteData.go(context) (generated helper)
- GoRouteData.push<T>(context) (generated helper)

Code generation setup:
1. source file-এ part directive যোগ করো:
   part '04.Typed_Code_Gen.g.dart';
2. GoRouteData class-এ generated mixin ব্যবহার করো:
   class ProfileRoute extends GoRouteData with $ProfileRoute
3. Generated route list দিয়ে router configure করো:
   GoRouter(routes: $appRoutes)

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- go_router: runtime routing package।
- go_router_builder: typed route generator।
- build_runner: source code generation runner।
- TypedGoRoute: route annotation।
- GoRouteData: typed route data base।
- GoRouterState: current route state।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
Code generation চালানোর command:
   dart run build_runner build

Watch mode:
   dart run build_runner watch

Generated output update:
   dart run build_runner build --delete-conflicting-outputs

Generated .g.dart file manually edit করবে না; source annotation পরিবর্তন করে
builder আবার চালাবে।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- GoRouteData
- TypedGoRoute<T>
- GoRouterState
- GoRouter
- GoRoute
- go_router_builder
- build_runner

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. ProfileRoute-এ required userId parameter যোগ করো।
2. Query parameter হিসেবে tab যোগ করো।
3. part directive ও generated mixin configure করো।
4. build_runner দিয়ে generated navigation helpers তৈরি করো।
5. Generated go() ও push() method ব্যবহার করো।
================================================================================
*/