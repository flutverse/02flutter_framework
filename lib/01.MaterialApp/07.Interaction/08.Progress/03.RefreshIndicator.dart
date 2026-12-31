// File: 03.RefreshIndicator.dart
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
        title: const Text('03.RefreshIndicator Practice'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: RefreshIndicator(
          // 🏷️ onRefresh: async refresh callback
          // 🔹 Default: required
          // 📋 All Options: [Future<void> Function()]
          onRefresh: () async {
            await Future<void>.delayed(const Duration(seconds: 1));
          },
          // 🏷️ displacement: spinner offset
          // 🔹 Default: 40.0
          // 📋 All Options: [double]
          displacement: 48,
          // 🏷️ color: spinner color
          // 🔹 Default: accent
          // 📋 All Options: [Color বা null]
          color: Colors.teal,
          // 🏷️ child: scrollable content
          // 🔹 Default: required
          // 📋 All Options: [Scrollable]
          child: ListView(
            children: const <Widget>[ListTile(title: Text('Pull down'))],
          ),
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই উদাহরণে RefreshIndicator API-এর মৌলিক ব্যবহার দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- RefreshIndicator scrollable child-এর উপরে pull-to-refresh interaction যোগ করে। onRefresh Future সম্পূর্ণ না হওয়া পর্যন্ত refresh indicator দেখায়।
- UI state পরিবর্তন ও scroll/progress callback পর্যবেক্ষণ করুন।

================================================================================
🇧🇩 3. LEARNING TOPIC – REFRESHINDICATOR
================================================================================
RefreshIndicator scrollable child-এর উপরে pull-to-refresh interaction যোগ করে। onRefresh Future সম্পূর্ণ না হওয়া পর্যন্ত refresh indicator দেখায়।

গুরুত্বপূর্ণ:
- Determinate progress-এর value সাধারণত 0.0 থেকে 1.0-এর মধ্যে রাখুন।
- ScrollController ব্যবহার করলে owning State-এর dispose() method-এ dispose করুন।
- NotificationListener notification bubbling থামাতে true return করতে পারে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
RefreshIndicator({
  Key? key,
  required RefreshCallback onRefresh,
  double displacement = 40.0,
  double edgeOffset = 0.0,
  Color? color,
  Color? backgroundColor,
  ScrollNotificationPredicate notificationPredicate = defaultScrollNotificationPredicate,
  String? semanticsLabel,
  String? semanticsValue,
  double strokeWidth = RefreshProgressIndicator.defaultStrokeWidth,
  RefreshIndicatorTriggerMode triggerMode = RefreshIndicatorTriggerMode.onEdge,
  double elevation = 2.0,
  Widget child,
})

প্রধান parameter ও member:
- onRefresh: refresh কাজ সম্পন্ন হলে Future return করে।
- displacement: indicator-এর resting position displacement।
- edgeOffset: scrollable edge থেকে indicator শুরু হওয়ার offset।
- notificationPredicate: কোন ScrollNotification refresh trigger করবে তা filter করে।
- triggerMode: onEdge বা anywhere থেকে trigger হবে কি না।
- child: scrollable widget; short content হলেও refresh চাইলে AlwaysScrollableScrollPhysics ব্যবহার করুন।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- RefreshIndicatorState: show() দিয়ে programmatically refresh trigger করে।
- RefreshIndicatorTriggerMode: trigger mode enum।
- ScrollNotification: scroll event notification।
- AlwaysScrollableScrollPhysics: content ছোট হলেও scroll gesture allow করে।
- RefreshProgressIndicator: refresh indicator rendering widget।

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
- RefreshIndicator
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
