import 'package:material_ui/material_ui.dart';

void main() => runApp(const CanPopLessonApp());

class CanPopLessonApp extends StatelessWidget {
  const CanPopLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: CanPopHomePage(),
      );
}

class CanPopHomePage extends StatelessWidget {
  const CanPopHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Navigator.canPop')),
        body: Builder(
          builder: (context) => Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Can pop: ${Navigator.of(context).canPop()}'),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const CanPopDetailsPage(),
                    ),
                  ),
                  child: const Text('Push details page'),
                ),
              ],
            ),
          ),
        ),
      );
}

class CanPopDetailsPage extends StatelessWidget {
  const CanPopDetailsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Details')),
        body: Builder(
          builder: (context) => Center(
            child: Text('Can pop: ${Navigator.of(context).canPop()}'),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Root page ও details page-এ Navigator.canPop() result দেখানো হয়।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. Navigator.of(context) nearest NavigatorState দেয়।
2. canPop() route stack-এ current route pop করা সম্ভব কি না জানায়।
3. Root route-এ সাধারণত false; pushed details route-এ true।
4. canPop() route pop করে না; শুধু status check করে।

================================================================================
🇧🇩 3. LEARNING TOPIC – NAVIGATOR.CANPOP
================================================================================
Back button দেখানো/enable করা বা conditional navigation-এর আগে canPop ব্যবহার
করা যায়। তবে canPop true মানেই সব platform back behavior বা PopScope policy
অবশ্যই pop করবে—এমন নিশ্চয়তা নয়।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Navigator.canPop(BuildContext context) → bool
NavigatorState.canPop() → bool

- context: target Navigator lookup।
- return: current route stack থেকে pop করা সম্ভব কি না।

Related methods:
- maybePop<T extends Object?>([T? result]) → Future<bool>
- pop<T extends Object?>([T? result]) → void
- popUntil(RoutePredicate predicate) → void

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- NavigatorState: imperative navigation controller।
- Route.isFirst: first route status।
- PopScope: route pop allow/block করে।
- ModalRoute: current route।
- maybePop(): route pop policy সম্মান করে।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- canPop() true হলে Back button enable করো।
- maybePop() ব্যবহার করে safe back attempt করো।
- Root route ও nested Navigator-এর behavior compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- Navigator
- NavigatorState
- Route<T>
- ModalRoute<T>
- PopScope<T>
- BuildContext

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Root page-এ canPop result দেখো।
2. Details page push করে result compare করো।
3. canPop ও maybePop-এর পার্থক্য পরীক্ষা করো।
================================================================================
*/