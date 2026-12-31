// File: 01.ScrollNotification.dart
import 'package:material_ui/material_ui.dart';

void main() => runApp(const RootApp());

class RootApp extends StatelessWidget {
  const RootApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: Colors.teal),
    home: Scaffold(
      appBar: AppBar(
        title: const Text('01.ScrollNotification Practice'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            debugPrint('Scroll notification: ${notification.runtimeType}');
            return false;
          },
          child: ListView(children: const [ListTile(title: Text('Scroll'))]),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই উদাহরণে ScrollNotification API-এর মৌলিক ব্যবহার দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- ScrollNotification হলো scrollable widget থেকে notification tree-তে পাঠানো event-এর base class। NotificationListener<ScrollNotification> দিয়ে scroll lifecycle observe করা যায়; এটি ScrollController-এর বিকল্প নয়।
- UI state পরিবর্তন ও scroll/progress callback পর্যবেক্ষণ করুন।

================================================================================
🇧🇩 3. LEARNING TOPIC – SCROLLNOTIFICATION
================================================================================
ScrollNotification হলো scrollable widget থেকে notification tree-তে পাঠানো event-এর base class। NotificationListener<ScrollNotification> দিয়ে scroll lifecycle observe করা যায়; এটি ScrollController-এর বিকল্প নয়।

গুরুত্বপূর্ণ:
- Determinate progress-এর value সাধারণত 0.0 থেকে 1.0-এর মধ্যে রাখুন।
- ScrollController ব্যবহার করলে owning State-এর dispose() method-এ dispose করুন।
- NotificationListener notification bubbling থামাতে true return করতে পারে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
NotificationListener<ScrollNotification>({
  Key? key,
  required Widget child,
  bool Function(ScrollNotification)? onNotification,
})

প্রধান parameter ও member:
- onNotification: notification পেলে callback; true return করলে notification bubbling থামে, false হলে ancestor listener-এ যেতে পারে।
- depth: notification কত nested viewport অতিক্রম করেছে।
- metrics: ScrollMetrics; pixels, maxScrollExtent, viewportDimension ইত্যাদি।
- ScrollStartNotification/ScrollUpdateNotification/ScrollEndNotification: scroll lifecycle event।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- ScrollMetrics: scroll position ও extent তথ্য।
- ScrollUpdateNotification: scroll position update।
- UserScrollNotification: user scroll direction change।
- OverscrollNotification: scroll boundary-এর বাইরে চেষ্টা।
- ScrollController: imperative scroll control ও position access।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
1. Null ও নির্দিষ্ট value দিয়ে indeterminate/determinate behavior তুলনা করুন।
2. ছোট ও বড় content-এ scroll/refresh behavior পরীক্ষা করুন।
3. Accessibility semantics label/value যোগ করুন।
4. Controller/listener lifecycle সঠিকভাবে manage করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- ScrollNotification
- Scrollable
- ScrollMetrics
- NotificationListener
- ScrollController
- ProgressIndicator

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Example-এ progress/scroll state দৃশ্যমান করুন।
2. boundary value ও empty-content case পরীক্ষা করুন।
3. প্রয়োজনীয় callback বা controller যুক্ত করুন।
4. একটি বাস্তব loading/refresh/scroll use case তৈরি করুন।
================================================================================
*/
