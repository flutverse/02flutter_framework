import 'package:material_ui/material_ui.dart';

void main() => runApp(const PushAndRemoveUntilLessonApp());

class PushAndRemoveUntilLessonApp extends StatelessWidget {
  const PushAndRemoveUntilLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: PushAndRemoveUntilHomePage(),
      );
}

class PushAndRemoveUntilHomePage extends StatelessWidget {
  const PushAndRemoveUntilHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Navigator.pushAndRemoveUntil')),
        body: Center(
          child: ElevatedButton(
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil<void>(
                MaterialPageRoute<void>(
                  builder: (_) =>  Scaffold(
                    appBar: AppBar(title: Text('New root flow page')),
                    body: Center(
                      child: Text('Previous routes above the first route were removed.'),
                    ),
                  ),
                ),
                (route) => route.isFirst,
              );
            },
            child: const Text('Push and remove routes'),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
pushAndRemoveUntil নতুন route push করে এবং predicate false হওয়া আগের routes
stack থেকে remove করে। এখানে first route রেখে বাকি routes remove করা হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. নতুন MaterialPageRoute তৈরি হয়।
2. pushAndRemoveUntil নতুন route push করে।
3. দ্বিতীয় argument RoutePredicate।
4. route.isFirst true হলে first route রাখা হয়।
5. Predicate false হলে route remove হয়।

================================================================================
🇧🇩 3. LEARNING TOPIC – NAVIGATOR.PUSHANDREMOVEUNTIL
================================================================================
Authentication success-এর পরে login ও intermediate onboarding pages সরিয়ে
dashboard দেখানোর জন্য এটি উপযোগী। Predicate ভুল হলে প্রয়োজনীয় route-ও remove
হতে পারে; route stack carefully design করো।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Navigator.pushAndRemoveUntil<T extends Object?>(
  Route<T> newRoute,
  RoutePredicate predicate,
) → Future<T?>

- newRoute: নতুন route।
- predicate: route stack থেকে কোন route রাখা হবে তা নির্ধারণ করে।
- RoutePredicate: bool Function(Route<dynamic> route)।

Related:
- NavigatorState.pushAndRemoveUntil()
- NavigatorState.pushNamedAndRemoveUntil()

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Route.isFirst: route stack-এর প্রথম route কি না।
- Route.isCurrent: route current কি না।
- ModalRoute: modal route information।
- MaterialPageRoute: Material page transition।
- Navigator.popUntil(): predicate পর্যন্ত pop করে।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- (route) => route.isFirst দিয়ে root route preserve করো।
- (route) => route.settings.name == '/home' দিয়ে named route preserve করো।
- pushNamedAndRemoveUntil() এর সঙ্গে তুলনা করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- Navigator
- NavigatorState
- Route<T>
- RoutePredicate
- MaterialPageRoute<T>
- RouteSettings

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Login success-এর পরে সব login routes remove করো।
2. নির্দিষ্ট named route পর্যন্ত stack preserve করো।
3. pushReplacement ও pushAndRemoveUntil compare করো।
================================================================================
*/