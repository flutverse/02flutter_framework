import 'package:material_ui/material_ui.dart';

void main() => runApp(const NavigatorPopLessonApp());

class NavigatorPopLessonApp extends StatelessWidget {
  const NavigatorPopLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: NavigatorPopHomePage(),
      );
}

class NavigatorPopHomePage extends StatelessWidget {
  const NavigatorPopHomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Navigator.pop')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const NavigatorPopDetailsPage(),
              ),
            ),
            child: const Text('Open details route'),
          ),
        ),
      );
}

class NavigatorPopDetailsPage extends StatelessWidget {
  const NavigatorPopDetailsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Details route')),
        body: Center(
          child: ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Pop this route'),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
Home থেকে Details route push হয়। Details page-এর button Navigator.pop() দিয়ে
current route সরিয়ে Home-এ ফেরে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. Navigator.of(context) nearest NavigatorState দেয়।
2. push() নতুন route stack-এ যোগ করে।
3. pop() top/current route সরিয়ে আগের route দেখায়।
4. pop() optional result গ্রহণ করতে পারে।

================================================================================
🇧🇩 3. LEARNING TOPIC – NAVIGATOR.POP
================================================================================
Navigator.pop() current route বন্ধ করে। Dialog, bottom sheet ও page route—সব
ক্ষেত্রেই সংশ্লিষ্ট Navigator-এর stack থেকে top route pop করা যায়। Root route
থেকে pop করার আগে canPop()/maybePop() বিবেচনা করো।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Navigator.pop<T extends Object?>(BuildContext context, [T? result]) → void
NavigatorState.pop<T extends Object?>([T? result]) → void

- context: target Navigator lookup।
- result: popped route-এর result।
- canPop(): pop সম্ভব কি না।
- maybePop(): route policy সম্মান করে pop attempt।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Navigator.push(): নতুন route push।
- Navigator.canPop(): stack status।
- Navigator.maybePop(): safe pop attempt।
- Route<T>: route result type।
- PopScope<T>: pop behavior control।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- Navigator.pop(context, 'done') দিয়ে result পাঠাও।
- previous page-এ await Navigator.push() result receive করো।
- maybePop() ও pop() compare করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- Navigator
- NavigatorState
- Route<T>
- MaterialPageRoute<T>
- PopScope<T>
- BuildContext

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Details route push করো।
2. Pop button দিয়ে Home-এ ফেরো।
3. Pop result পাঠিয়ে previous page-এ receive করো।
4. canPop() ও maybePop() ব্যবহার করো।
================================================================================
*/