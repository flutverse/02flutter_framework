// File: 02.LinearIndicator.dart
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
        title: const Text('02.LinearIndicator Practice'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: LinearProgressIndicator(
          // 🏷️ value: progress ratio
          // 🔹 Default: null indeterminate
          // 📋 All Options: [null বা 0..1 double]
          value: 0.65,
          // 🏷️ backgroundColor: track color
          // 🔹 Default: null
          // 📋 All Options: [Color বা null]
          backgroundColor: Colors.teal.shade100,
          // 🏷️ color: progress color
          // 🔹 Default: null
          // 📋 All Options: [Color বা null]
          color: Colors.teal,
          // 🏷️ minHeight: bar height
          // 🔹 Default: 4.0
          // 📋 All Options: [double বা null]
          minHeight: 10,
        ),
      ),
    ),
  );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই উদাহরণে LinearProgressIndicator API-এর মৌলিক ব্যবহার দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- LinearProgressIndicator horizontal progress bar দেখায়। value null হলে indeterminate animation চলে; নির্দিষ্ট 0.0–1.0 value দিলে determinate progress দেখায়।
- UI state পরিবর্তন ও scroll/progress callback পর্যবেক্ষণ করুন।

================================================================================
🇧🇩 3. LEARNING TOPIC – LINEARPROGRESSINDICATOR
================================================================================
LinearProgressIndicator horizontal progress bar দেখায়। value null হলে indeterminate animation চলে; নির্দিষ্ট 0.0–1.0 value দিলে determinate progress দেখায়।

গুরুত্বপূর্ণ:
- Determinate progress-এর value সাধারণত 0.0 থেকে 1.0-এর মধ্যে রাখুন।
- ScrollController ব্যবহার করলে owning State-এর dispose() method-এ dispose করুন।
- NotificationListener notification bubbling থামাতে true return করতে পারে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
LinearProgressIndicator({
  Key? key,
  double? value,
  Color? backgroundColor,
  Color? color,
  Animation<Color?>? valueColor,
  double minHeight = 4.0,
  String? semanticsLabel,
  String? semanticsValue,
  BorderRadiusGeometry? borderRadius,
})

প্রধান parameter ও member:
- value: null হলে indeterminate; 0.0–1.0 হলে determinate progress।
- minHeight: bar-এর ন্যূনতম উচ্চতা।
- color/valueColor: progress color।
- backgroundColor: track color।
- borderRadius: progress bar-এর rounded corner।
- semanticsLabel/semanticsValue: accessibility তথ্য।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- CircularProgressIndicator: circular progress।
- ProgressIndicator: base class।
- RefreshIndicator: refresh operation progress।
- TweenAnimationBuilder: custom animated progress value।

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
- LinearProgressIndicator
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
