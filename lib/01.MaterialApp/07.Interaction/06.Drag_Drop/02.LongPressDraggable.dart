import 'package:material_ui/material_ui.dart';

void main() => runApp(const LongPressDraggableLessonApp());

class LongPressDraggableLessonApp extends StatelessWidget {
  const LongPressDraggableLessonApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        theme: ThemeData(colorSchemeSeed: Colors.teal),
        debugShowCheckedModeBanner: false,
        home: LongPressDraggableLessonPage(),
      );
}

class LongPressDraggableLessonPage extends StatelessWidget {
  const LongPressDraggableLessonPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('LongPressDraggable')),
        body: Center(
          child: LongPressDraggable<String>(
            data: 'Long-pressed item',
            delay: const Duration(milliseconds: 300),
            feedback: Material(
              color: Colors.transparent,
              child: Chip(
                backgroundColor: Colors.teal.shade100,
                label: const Text('Dragging'),
              ),
            ),
            childWhenDragging: const Icon(Icons.hourglass_empty, size: 40),
            child: const Chip(label: Text('Long-press and drag me')),
          ),
        ),
      );
}

/*
================================================================================
🇧🇩 1. COMPLETE RUNNABLE EXAMPLE
================================================================================
এই উদাহরণে LongPressDraggable widget-এর মৌলিক ব্যবহার দেখানো হয়েছে।

================================================================================
🇧🇩 2. CODE BREAKDOWN
================================================================================
- LongPressDraggable<T> long-press gesture সম্পন্ন হওয়ার পর drag শুরু করে। এটি Draggable<T>-এর মতোই typed payload, feedback এবং drag lifecycle দেয়; পার্থক্য হলো drag শুরু করার trigger।
- Example-এর state ও callback পর্যবেক্ষণ করে interaction-এর ফলাফল বুঝুন।

================================================================================
🇧🇩 3. LEARNING TOPIC – LONGPRESSDRAGGABLE
================================================================================
LongPressDraggable<T> long-press gesture সম্পন্ন হওয়ার পর drag শুরু করে। এটি Draggable<T>-এর মতোই typed payload, feedback এবং drag lifecycle দেয়; পার্থক্য হলো drag শুরু করার trigger।

গুরুত্বপূর্ণ:
- Generic type T source ও target-এর payload type সামঞ্জস্য রাখে।
- Dismissible ব্যবহারে প্রতিটি item-এর stable unique Key দিতে হবে।
- DropdownButton-এর selected value items-এর value-এর সঙ্গে মিলতে হবে।

================================================================================
🇧🇩 4. MAIN API REFERENCE
================================================================================
LongPressDraggable<T>({
  Key? key,
  required T data,
  required Widget child,
  required Widget feedback,
  Widget? childWhenDragging,
  Axis? axis,
  Offset feedbackOffset = Offset.zero,
  DragAnchorStrategy dragAnchorStrategy = childDragAnchorStrategy,
  int? maxSimultaneousDrags,
  bool ignoringFeedbackSemantics = true,
  bool ignoringFeedbackPointer = true,
  bool rootOverlay = false,
  HitTestBehavior hitTestBehavior = HitTestBehavior.deferToChild,
  DragStartBehavior dragStartBehavior = DragStartBehavior.start,
  Duration delay = kLongPressTimeout,
  VoidCallback? onDragStarted,
  DragUpdateCallback? onDragUpdate,
  DraggableCanceledCallback? onDraggableCanceled,
  VoidCallback? onDragCompleted,
  DragEndCallback? onDragEnd,
})

প্রধান parameter:
- data: DragTarget<T>-এ পাঠানো payload।
- child/feedback/childWhenDragging: স্বাভাবিক, drag চলাকালীন pointer-এর সঙ্গে এবং source স্থানে দেখানো widget।
- delay: long press-এর পর drag recognizer সক্রিয় হওয়ার সময়।
- axis: drag direction সীমাবদ্ধ করে।
- maxSimultaneousDrags: একসঙ্গে অনুমোদিত drag-এর সংখ্যা।
- onDragStarted/onDragUpdate/onDragCompleted/onDraggableCanceled/onDragEnd: drag lifecycle callback।

================================================================================
🇧🇩 5. RELATED API REFERENCE
================================================================================
- Draggable<T>: সাধারণ drag gesture দিয়ে শুরু হয়।
- DragTarget<T>: compatible payload গ্রহণ করে।
- LongPressGestureRecognizer: long-press gesture recognition।
- DragTargetDetails<T>: accepted payload ও drop offset।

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
- LongPressDraggable
- Draggable<T>: সাধারণ drag gesture দিয়ে শুরু হয়।
- DragTarget<T>: compatible payload গ্রহণ করে।
- LongPressGestureRecognizer: long-press gesture recognition।
- DragTargetDetails<T>: accepted payload ও drop offset।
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
