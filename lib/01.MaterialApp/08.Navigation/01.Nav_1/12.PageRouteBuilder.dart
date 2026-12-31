import 'package:material_ui/material_ui.dart';

void main() => runApp(const PageRouteBuilderLessonApp());

class PageRouteBuilderLessonApp extends StatelessWidget {
  const PageRouteBuilderLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        home: const PageRouteBuilderHomePage(),
      );
}

class PageRouteBuilderHomePage extends StatelessWidget {
  const PageRouteBuilderHomePage({super.key});

  Route<void> _createRoute() {
    return PageRouteBuilder<void>(
      pageBuilder: (context, animation, secondaryAnimation) =>
          const PageRouteBuilderDetailsPage(),
      transitionDuration: const Duration(milliseconds: 500),
      reverseTransitionDuration: const Duration(milliseconds: 350),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.12),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('PageRouteBuilder')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.of(context).push(_createRoute()),
            child: const Text('Open animated page'),
          ),
        ),
      );
}

class PageRouteBuilderDetailsPage extends StatelessWidget {
  const PageRouteBuilderDetailsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Custom transition')),
        body: const Center(child: Text('Fade + slide transition')),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
PageRouteBuilder দিয়ে custom fade ও slide transition তৈরি করা হয়েছে। Forward
ও reverse transition-এর duration আলাদা রাখা হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. pageBuilder destination page তৈরি করে।
2. transitionsBuilder animation ও child receive করে।
3. CurvedAnimation transition curve control করে।
4. FadeTransition opacity animate করে।
5. SlideTransition position animate করে।
6. transitionDuration forward transition time।
7. reverseTransitionDuration pop transition time।

================================================================================
🇧🇩 3. LEARNING TOPIC – PAGEROUTEBUILDER
================================================================================
PageRouteBuilder custom Route animation ও page presentation তৈরি করার flexible
উপায়। Built-in MaterialPageRoute transition-এর বদলে custom animation, barrier
behavior ও route lifecycle control করা যায়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
PageRouteBuilder<T>({
  required RoutePageBuilder pageBuilder,
  required RouteTransitionsBuilder transitionsBuilder,
  Duration transitionDuration = Duration.zero,
  Duration reverseTransitionDuration = Duration.zero,
  bool opaque = true,
  bool barrierDismissible = false,
  Color? barrierColor,
  String? barrierLabel,
  bool maintainState = true,
  bool fullscreenDialog = false,
  bool allowSnapshotting = true,
})

- pageBuilder: route content।
- transitionsBuilder: transition widget।
- transitionDuration: push duration।
- reverseTransitionDuration: pop duration।
- opaque: route নিচের content cover করে কি না।
- barrierDismissible/barrierColor: modal barrier behavior।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- PageRoute<T>: page route base।
- FadeTransition: opacity animation।
- SlideTransition: position animation।
- CurvedAnimation: animation curve।
- Tween<T>: begin/end values।
- Navigator.push(): custom route push।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- ScaleTransition যোগ করো।
- reverseCurve আলাদা করে পরীক্ষা করো।
- transitionDuration পরিবর্তন করো।
- secondaryAnimation দিয়ে previous route animate করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- PageRouteBuilder<T>
- RoutePageBuilder
- RouteTransitionsBuilder
- Animation<T>
- CurvedAnimation
- FadeTransition
- SlideTransition

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Fade transition তৈরি করো।
2. Slide transition যোগ করো।
3. Push/pop duration আলাদা করো।
4. ScaleTransition combine করো।
================================================================================
*/