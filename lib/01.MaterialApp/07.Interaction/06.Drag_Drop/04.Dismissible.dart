import 'package:material_ui/material_ui.dart';

void main() => runApp(const DismissibleLessonApp());

class DismissibleLessonApp extends StatelessWidget {
  const DismissibleLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: DismissibleLessonPage(),
      );
}

class DismissibleLessonPage extends StatefulWidget {
  const DismissibleLessonPage({super.key});

  @override
  State<DismissibleLessonPage> createState() => _DismissibleLessonPageState();
}

class _DismissibleLessonPageState extends State<DismissibleLessonPage> {
  final List<String> _items = ['Study notes', 'Job circular', 'Lab resource'];

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Dismissible')),
        body: ListView(
          children: _items.map((item) {
            return Dismissible(
              key: ValueKey(item),
              direction: DismissDirection.horizontal,
              background: Container(
                color: Colors.teal,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.only(left: 20),
                child: const Icon(Icons.archive, color: Colors.white),
              ),
              secondaryBackground: Container(
                color: Colors.teal.shade900,
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              onDismissed: (direction) {
                setState(() => _items.remove(item));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('$item dismissed')),
                );
              },
              child: ListTile(title: Text(item)),
            );
          }).toList(),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই উদাহরণে Dismissible widget-এর মৌলিক ব্যবহার দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- Dismissible একটি child-কে নির্দিষ্ট direction-এ swipe করে dismiss করার interaction দেয়। এটি list item remove করার জন্য ব্যবহৃত হয়; onDismissed callback-এ application state থেকে item সরাতে হয়।
- Example-এর state ও callback পর্যবেক্ষণ করে interaction-এর ফলাফল বুঝুন।

================================================================================
🇧🇩 3. LEARNING TOPIC – DISMISSIBLE
================================================================================
Dismissible একটি child-কে নির্দিষ্ট direction-এ swipe করে dismiss করার interaction দেয়। এটি list item remove করার জন্য ব্যবহৃত হয়; onDismissed callback-এ application state থেকে item সরাতে হয়।

গুরুত্বপূর্ণ:
- Generic type T source ও target-এর payload type সামঞ্জস্য রাখে।
- Dismissible ব্যবহারে প্রতিটি item-এর stable unique Key দিতে হবে।
- DropdownButton-এর selected value items-এর value-এর সঙ্গে মিলতে হবে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
Dismissible({
  required Key key,
  required Widget child,
  Widget? background,
  Widget? secondaryBackground,
  ConfirmDismissCallback? confirmDismiss,
  VoidCallback? onResize,
  DismissUpdateCallback? onUpdate,
  DismissDirectionCallback? onDismissed,
  DismissDirection direction = DismissDirection.horizontal,
  Duration? resizeDuration = const Duration(milliseconds: 300),
  Map<DismissDirection, double> dismissThresholds = const <DismissDirection, double>{},
  Duration movementDuration = const Duration(milliseconds: 200),
  double crossAxisEndOffset = 0.0,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  HitTestBehavior behavior = HitTestBehavior.opaque,
})

প্রধান parameter:
- key: প্রতিটি item-এর stable unique key আবশ্যক।
- child: dismissible content।
- background/secondaryBackground: দুই বিপরীত swipe direction-এর পেছনের UI।
- confirmDismiss: dismiss হওয়ার আগে Future<bool?> দিয়ে অনুমতি/বাতিল।
- onUpdate: drag progress ও direction update।
- onDismissed: dismiss সম্পন্ন হলে callback; এখানে item state থেকে সরান।
- direction: অনুমোদিত swipe direction।
- dismissThresholds: direction অনুযায়ী dismiss threshold।
- resizeDuration: dismiss-এর পর size collapse duration; null হলে resize animation নেই।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- DismissDirection: swipe direction enum।
- DismissUpdateDetails: progress, direction ও reached threshold-এর তথ্য।
- ConfirmDismissCallback: async confirmation callback type।
- ListView: dismissible item list-এর সাধারণ parent।
- ValueKey: stable item identity।

================================================================================
🇧🇩 6. EXTRA LEARNING / ADDITIONAL PRACTICE
================================================================================
1. প্রধান callback-এ পাওয়া value/details print করে দেখুন।
2. edge case: null value, rejected payload বা cancelled gesture পরীক্ষা করুন।
3. state update ও widget rebuild পর্যবেক্ষণ করুন।
4. keyboard ও accessibility interaction-ও পরীক্ষা করুন।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES AND WIDGETS
================================================================================
- Dismissible
- DismissDirection: swipe direction enum।
- DismissUpdateDetails: progress, direction ও reached threshold-এর তথ্য।
- ConfirmDismissCallback: async confirmation callback type।
- ListView: dismissible item list-এর সাধারণ parent।
- ValueKey: stable item identity।
- State / callback API
- Key / generic data type

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. Example-এ আরেকটি option/item যোগ করুন।
2. Callback দিয়ে selected/accepted/dismissed state update করুন।
3. invalid বা cancelled interaction পরীক্ষা করুন।
4. বাস্তব UI-এর একটি ছোট use case তৈরি করুন।
================================================================================
*/
