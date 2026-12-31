import 'package:flutter/material.dart';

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
List item swipe করলে Dismissible animation শেষে item list থেকে remove হয়।
Unique ValueKey প্রতিটি item identify করে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
1. key প্রতিটি Dismissible-এর stable identity।
2. direction কোন দিকে swipe allow হবে।
3. background start-to-end swipe background।
4. secondaryBackground end-to-start background।
5. onDismissed animation শেষ হলে call হয়।
6. Parent list থেকে dismissed item remove করা জরুরি।

================================================================================
🇧🇩 3. LEARNING WIDGET FOCUSED EXPLANATION – DISMISSIBLE
================================================================================
Dismissible swipe gesture দিয়ে child widget dismiss করে। এটি list item delete,
archive বা remove action-এ ব্যবহার হয়। Dismiss animation শেষে parent data source
থেকে item remove না করলে একই key-এর widget পুনরায় build হয়ে error হতে পারে।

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
  DismissDirectionCallback? onDismissed,
  DismissDirection direction = DismissDirection.horizontal,
  Duration resizeDuration = const Duration(milliseconds: 300),
  Duration movementDuration = const Duration(milliseconds: 200),
  double crossAxisEndOffset = 0.0,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  HitTestBehavior behavior = HitTestBehavior.opaque,
})

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- DismissDirection: swipe direction enum।
- ConfirmDismissCallback: dismiss allow/veto callback।
- DismissUpdateDetails: drag progress details।
- ListView: dismissible list layout।
- ValueKey: stable item identity।

================================================================================
🇧🇩 6. EXTRA LEARNING
================================================================================
- confirmDismiss দিয়ে confirmation dialog দেখাও।
- DismissDirection.endToStart দিয়ে single direction allow করো।
- resizeDuration null করে resize animation compare করো।
- Undo action দিয়ে item restore করো।

================================================================================
🇧🇩 7. IMPORTANT RELATED CLASSES
================================================================================
- Dismissible
- DismissDirection
- DismissUpdateDetails
- ConfirmDismissCallback
- ListView
- ValueKey

================================================================================
🇧🇩 8. PRACTICE TASKS
================================================================================
1. List item swipe করে remove করো।
2. confirmDismiss dialog যোগ করো।
3. Archive ও Delete direction আলাদা করো।
4. Undo SnackBar action যোগ করো।
================================================================================
*/